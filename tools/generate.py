#!/usr/bin/env python3
"""Generate the Ada bindings from a Godot API dump.

    tools/generate.py api/4.8-stable [--out src/generated] [--minimum 4.8]

The dump directory holds gdextension_interface.json and extension_api.json, as written by tools/fetch_api.sh.
"""

import argparse
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from ada import GeneratorError, write  # noqa: E402
from api import Generator, file_name  # noqa: E402
from thin import Thin  # noqa: E402


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("dump", type=pathlib.Path, help="directory with the JSON dumps")
    parser.add_argument("--out", type=pathlib.Path, default=pathlib.Path("src/generated"))
    parser.add_argument("--minimum", help="oldest Godot version to support, e.g. 4.8 (default: the dump's version)")
    parser.add_argument("--classes", help="comma-separated engine classes to generate, with everything they need "
                        "(default: all)")
    parser.add_argument("--build-configuration", default="float_64",
                        help="float_32, float_64, double_32 or double_64 (default: float_64)")
    arguments = parser.parse_args()

    interface = json.loads((arguments.dump / "gdextension_interface.json").read_text())
    api = json.loads((arguments.dump / "extension_api.json").read_text())
    version = api["header"]
    godot_version = f"{version['version_major']}.{version['version_minor']}.{version['version_patch']}"
    minimum = arguments.minimum or f"{version['version_major']}.{version['version_minor']}"

    try:
        thin = Thin(interface, godot_version, minimum)
        write(arguments.out / "godot-thin.ads", thin.spec())
        write(arguments.out / "godot-thin.adb", thin.body())
        classes = arguments.classes.split(",") if arguments.classes else None
        api_generator = Generator(api, interface, arguments.build_configuration, classes)
        spec, body = api_generator.root()
        write(arguments.out / "godot.ads", spec)
        write(arguments.out / "godot.adb", body)
        spec, body = api_generator.packed_arrays_package()
        write(arguments.out / "godot-packed_arrays.ads", spec)
        write(arguments.out / "godot-packed_arrays.adb", body)
        spec, body = api_generator.engine_math_package()
        write(arguments.out / "godot-engine_math.ads", spec)
        write(arguments.out / "godot-engine_math.adb", body)
        spec, body = api_generator.global_scope()
        write(arguments.out / "godot-global_scope.ads", spec)
        write(arguments.out / "godot-global_scope.adb", body)
        write(arguments.out / "godot-engine_hashes.ads", api_generator.engine_hashes())
        expected = {"godot-thin.ads", "godot-thin.adb", "godot.ads", "godot.adb", "godot-engine_math.ads",
                    "godot-engine_math.adb", "godot-packed_arrays.ads", "godot-packed_arrays.adb", "godot-global_scope.ads",
                    "godot-global_scope.adb", "godot-engine_hashes.ads"}
        for package, spec, body in api_generator.virtuals_packages():
            write(arguments.out / (file_name(package) + ".ads"), spec)
            expected.add(file_name(package) + ".ads")
            if body:
                write(arguments.out / (file_name(package) + ".adb"), body)
                expected.add(file_name(package) + ".adb")
        for godot_class in sorted(api_generator.selected):
            package, spec, body = api_generator.engine_class(godot_class)
            write(arguments.out / (file_name(package) + ".ads"), spec)
            write(arguments.out / (file_name(package) + ".adb"), body)
            expected |= {file_name(package) + ".ads", file_name(package) + ".adb"}
        for stale in arguments.out.glob("*.ad[sb]"):
            if stale.name not in expected:
                stale.unlink()
    except GeneratorError as error:
        sys.exit(f"generate: {error}")


if __name__ == "__main__":
    main()
