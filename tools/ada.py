"""Helpers shared by the generators: Ada names, comments and file writing."""

import pathlib
import re
import textwrap

LINE_LENGTH = 120

RESERVED = set("""
abort abs abstract accept access aliased all and array at begin body case constant declare delay delta digits do
else elsif end entry exception exit for function generic goto if in interface is limited loop mod new not null of
or others out overriding package parallel pragma private procedure protected raise range record rem renames requeue
return reverse select separate some subtype synchronized tagged task terminate then type until use when while with
xor
""".split())


class GeneratorError(Exception):
    """The JSON holds something the generator does not know how to map. Stop rather than guess."""


def header(source):
    return [
        f"--  GENERATED from {source} by tools/generate.py. DO NOT EDIT.",
        "--  Regenerate with: make generate",
        "",
    ]


def comment(lines, indent):
    """Turn a description (list of lines) into wrapped Ada comment lines. A line starting with two spaces is code: it
    keeps its layout, broken only where it would pass the line length."""
    prefix = " " * indent + "--  "
    width = LINE_LENGTH - len(prefix)
    out = []
    for line in lines or []:
        if not line.strip():
            out.append(prefix.rstrip())
        elif line.startswith("  "):
            out.extend(prefix + line[i:i + width] for i in range(0, len(line), width))
        else:
            out.extend(textwrap.wrap(line, width, initial_indent=prefix, subsequent_indent=prefix,
                                     break_long_words=True, break_on_hyphens=False) or [prefix.rstrip()])
    return out


def safe(name):
    """A C identifier as a legal Ada identifier."""
    if name.lower() in RESERVED:
        return "C_" + name
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9]*(_[A-Za-z0-9]+)*", name):
        raise GeneratorError(f"not a legal Ada identifier: {name!r}")
    return name


def mixed_case(name):
    """snake_case or CamelCase to Ada Mixed_Case: get_node -> Get_Node, CharacterBody2D -> Character_Body_2D."""
    words = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", name)
    words = re.sub(r"([A-Z]+)([A-Z][a-z])", r"\1_\2", words)
    words = re.sub(r"([A-Za-z])([0-9])", r"\1_\2", words)
    parts = [p for p in words.split("_") if p]
    result = "_".join(p[0].upper() + p[1:] for p in parts)
    if result.lower() in RESERVED:
        result += "_Value"
    return result


#  Where a long line without a `, ` breaks, best first: the new line starts with the keyword (after `:=`).
BREAKS = (" := ", " with ", " is new ", " return ", " do", " is", " (")


def split_long(line):
    """Break a line longer than LINE_LENGTH: a comment between words, a statement after `, ` (outside string
    literals) or else at a keyword from BREAKS, indenting continuations."""
    if len(line) <= LINE_LENGTH:
        return [line]
    stripped = line.lstrip()
    if stripped.startswith("--"):
        prefix = line[: len(line) - len(stripped)] + "--  "
        return [prefix + piece for piece in textwrap.wrap(stripped[2:].strip(), LINE_LENGTH - len(prefix),
                                                          break_long_words=False, break_on_hyphens=False)]
    indent = len(line) - len(stripped) + 2
    pieces = []
    while len(line) > LINE_LENGTH:
        cut, quoted = -1, False
        for index, character in enumerate(line[:LINE_LENGTH - 1]):
            if character == '"':
                quoted = not quoted
            elif not quoted and line.startswith(", ", index) and index > indent:
                cut = index
        if cut >= 0:
            pieces.append(line[: cut + 1])
            line = " " * indent + line[cut + 2:]
            continue
        for keyword in BREAKS:
            at = line.rfind(keyword, indent, LINE_LENGTH)
            if at > indent:
                break
        else:
            #  Past the limit: after a declaration's colon, else before the first keyword.
            colon = line.find(" : ", indent, LINE_LENGTH)
            if colon > indent:
                pieces.append(line[: colon + 2])
                line = " " * (indent + 2) + line[colon + 3:]
                continue
            found = [(line.find(keyword, indent), keyword) for keyword in BREAKS if line.find(keyword, indent) > indent]
            if not found:
                break  # Nothing to break at: leave the line long.
            at, keyword = min(found)
        if keyword == " := ":
            pieces.append(line[: at + 3])
            line = " " * indent + line[at + 4:]
        else:
            pieces.append(line[:at])
            line = " " * indent + line[at + 1:]
    return pieces + [line]


def write(path, lines):
    path = pathlib.Path(path)
    lines = [piece for line in lines for part in line.split("\n") for piece in split_long(part)]
    path.parent.mkdir(parents=True, exist_ok=True)
    text = "\n".join(lines).rstrip("\n") + "\n"
    if not path.exists() or path.read_text() != text:
        path.write_text(text)
