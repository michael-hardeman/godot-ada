#!/usr/bin/env python3
"""Tests of the generator: python3 tools/test_gen.py, or GODOT=4.9-stable python3 tools/test_gen.py

Regenerates the bindings from the vendored dump and compares them with src/generated, so a change to the generator
must come with its regenerated output. Also checks the line splitter and that unknown input stops generation.
"""

import copy
import filecmp
import json
import os
import pathlib
import re
import subprocess
import sys
import tempfile
import unittest

TOOLS = pathlib.Path(__file__).resolve().parent
ROOT = TOOLS.parent
DUMP = ROOT / "api" / os.environ.get("GODOT", "4.8-stable")
sys.path.insert(0, str(TOOLS))

from ada import LINE_LENGTH, GeneratorError, split_long  # noqa: E402
from api import Generator  # noqa: E402
from thin import Thin  # noqa: E402
import ada  # noqa: E402
import api  # noqa: E402


def tokens(text):
    return re.sub(r"\s+", "", text)


class SplitLong(unittest.TestCase):

    LINES = [
        "      procedure Get_Accessibility_Configuration_Warnings_Thunk is new Virtuals.Node_Get_Accessibility_"
        "Configuration_Warnings (Extended, Get_Accessibility_Configuration_Warnings);",
        "           Interaction_Profile_Metadata : Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfile"
        "Metadata'Class) := On_Register_Metadata;",
        "       return Result : Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapability"
        "ConfigurationBaseHeader do",
        "   type EditorExportPlatformVisionOS is new Godot.EditorExportPlatformAppleEmbedded.EditorExportPlatform"
        "AppleEmbedded with private;",
        '      Runtime.Call (Bind, "Material", "inspect_native_shader_code", 3218959716, Godot.Handle (Self), '
        'Runtime.NO_ARGUMENTS, System.Null_Address, "a long, string, with commas");',
    ]

    def test_statements_fit_and_keep_their_tokens(self):
        for line in self.LINES:
            with self.subTest(line=line[:60]):
                pieces = split_long(line)
                self.assertGreater(len(pieces), 1)
                self.assertTrue(all(len(piece) <= LINE_LENGTH for piece in pieces), pieces)
                self.assertEqual(tokens(line), tokens("".join(pieces)))

    def test_string_literal_commas_are_not_breaks(self):
        pieces = split_long(self.LINES[-1])
        self.assertTrue(any('"a long, string, with commas"' in piece for piece in pieces), pieces)

    def test_comments_wrap_between_words(self):
        line = "   --  " + " ".join(["word"] * 40)
        pieces = split_long(line)
        self.assertTrue(all(piece.startswith("   --  ") and len(piece) <= LINE_LENGTH for piece in pieces))
        self.assertGreater(len(pieces), 1)
        self.assertEqual([word for piece in pieces for word in piece.split()[1:]], line.split()[1:])

    def test_short_lines_are_untouched(self):
        self.assertEqual(split_long("   X : Integer := 1;"), ["   X : Integer := 1;"])


class ClassReference(unittest.TestCase):
    """Godot's BBCode descriptions become plain ASCII comment text."""

    def test_references_take_ada_names(self):
        self.assertEqual(api.doc("Call [method Node.add_child] with [param new_node]; see [member position], "
                                 "[Vector2] and [code]a[i][/code]."),
                         ["Call Node.Add_Child with New_Node; see position, Vector2 and a[i]."])

    def test_code_blocks_keep_gdscript_only_and_their_layout(self):
        text = ("Before.\n[codeblocks]\n[gdscript]\nfunc f():\n\treturn [lb]1[rb]\n[/gdscript]\n"
                "[csharp]\nint F() => 1;\n[/csharp]\n[/codeblocks]\nAfter [b]bold[/b].")
        self.assertEqual(api.doc(text), ["Before.", "", "  func f():", "      return [1]", "", "After bold."])

    def test_output_is_ascii_and_fits(self):
        lines = ada.comment(api.doc("2\u00d73 \u2192 \u00e9t\u00e9 " + "x" * 300), 3)
        self.assertTrue(all(line.isascii() and len(line) <= ada.LINE_LENGTH for line in lines), lines)
        self.assertTrue(lines[0].startswith("   --  2x3 -> ete x"), lines)


class Generation(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.interface = json.loads((DUMP / "gdextension_interface.json").read_text())
        cls.api = json.loads((DUMP / "extension_api.json").read_text())

    def test_committed_output_is_what_the_generator_writes(self):
        with tempfile.TemporaryDirectory() as out:
            subprocess.run([sys.executable, TOOLS / "generate.py", DUMP, "--out", out], check=True)
            comparison = filecmp.dircmp(out, ROOT / "src" / "generated")
            different = comparison.left_only + comparison.right_only
            # dircmp compares only size and time; read the files.
            common = [name for name in comparison.common_files
                      if not filecmp.cmp(pathlib.Path(out) / name, ROOT / "src" / "generated" / name, shallow=False)]
            self.assertEqual(different + common, [], "src/generated is stale: run tools/generate.py " + str(DUMP))
            long_lines = [f"{path.name}:{number}" for path in pathlib.Path(out).iterdir()
                          for number, line in enumerate(path.read_text().splitlines(), 1) if len(line) > LINE_LENGTH]
            self.assertEqual(long_lines, [])

    def test_unknown_type_stops_generation(self):
        api = copy.deepcopy(self.api)
        node = next(item for item in api["classes"] if item["name"] == "Node")
        method = next(item for item in node["methods"] if item.get("arguments"))
        method["arguments"][0]["type"] = "NoSuchType"
        generator = Generator(api, self.interface, "float_64", ["Node"])
        with self.assertRaisesRegex(GeneratorError, "NoSuchType"):
            generator.engine_class("Node")

    def test_unknown_interface_format_stops_generation(self):
        interface = dict(self.interface, format_version=2)
        with self.assertRaisesRegex(GeneratorError, "format_version"):
            Thin(interface, "4.8.0", "4.8")


if __name__ == "__main__":
    unittest.main()
