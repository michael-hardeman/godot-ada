#!/bin/sh
# Cross-build the smoke test and the examples for Windows (x86_64-w64-mingw32 GNAT) and run each in the official
# Windows release of Godot under wine; fail unless every run passes.
#
#   tools/windows_check.sh 4.8-stable
#
# Builds in build/windows; downloads Godot into build/windows/godot (checked against the release's SHA512-SUMS.txt)
# and uses a wine prefix of its own there, leaving ~/.wine alone.
set -eu

[ $# -eq 1 ] || { echo "usage: $0 <tag, like 4.8-stable>" >&2; exit 2; }
tag=$1
case "$tag" in
    *[!A-Za-z0-9._-]*|"") echo "$0: bad tag '$tag'" >&2; exit 2 ;;
esac
for tool in x86_64-w64-mingw32-gnat gprbuild wine curl unzip sha512sum; do
    command -v "$tool" > /dev/null || { echo "$0: needs $tool" >&2; exit 1; }
done

root=$(cd "$(dirname "$0")/.." && pwd)
build="$root/build/windows"
timeout=${GODOT_TIMEOUT:-600}
mkdir -p "$build/godot"

# The plain executable, not the _console one: under wine that wrapper can wait forever for a pipe a wine helper
# process inherited, long after Godot has exited.
godot="$build/godot/Godot_v${tag}_win64.exe"
if [ ! -f "$godot" ]; then
    archive="Godot_v${tag}_win64.exe.zip"
    base="https://github.com/godotengine/godot/releases/download/$tag"
    echo "windows: downloading $archive"
    curl --fail --location --silent --show-error --output "$build/godot/$archive" "$base/$archive"
    curl --fail --location --silent --show-error --output "$build/godot/SHA512-SUMS.txt" "$base/SHA512-SUMS.txt"
    grep " $archive\$" "$build/godot/SHA512-SUMS.txt" > "$build/godot/sum.txt"
    (cd "$build/godot" && sha512sum --check --status sum.txt && unzip -q -o "$archive")
    echo "windows: checksum matches"
fi

export WINEPREFIX="$build/wine" WINEDEBUG=-all

# run <project dir, from the root> <library name> <marker> [arguments after --]
run() {
    project=$1 name=$2 marker=$3
    shift 3
    gprbuild -j0 -q --target=x86_64-w64-mingw32 -XGODOT_ADA_OS=windows --relocate-build-tree="$build" \
        --root-dir="$root" -P "$root/$project/$name.gpr"
    target="$build/run/$name"
    rm -rf "$target"
    mkdir -p "$target"
    (cd "$root/$project" && tar --exclude=./lib --exclude=./obj --exclude=./.godot --exclude='*.log' -cf - .) |
        (cd "$target" && tar -xf -)
    mkdir -p "$target/lib" "$target/.godot"
    cp "$build/$project/lib/lib$name.dll" "$target/lib/"
    echo "res://$name.gdextension" > "$target/.godot/extension_list.cfg"
    # Import the assets first, as the Makefile does: models need it.
    (cd "$target" && timeout "$timeout" wine "$godot" --headless --import --path "Z:$target" > import.log 2>&1) || true
    status=0
    (cd "$target" && timeout "$timeout" wine "$godot" --headless --path "Z:$target" "$@" > run.log 2>&1) || status=$?
    if tr -d "\r" < "$target/run.log" | grep -qx "$marker" && [ $status -eq 0 ]; then  # Windows ends lines with CR LF
        echo "windows: $project: $marker"
    else
        cat "$target/run.log"
        echo "WINDOWS FAIL: $project (exit $status), log in $target/run.log"
        exit 1
    fi
}

run tests/smoke smoke "SMOKE PASS"
for example in falling_sand swarm_defense delve colony switchback; do
    run "examples/$example" "$example" "EXAMPLE PASS" -- --selftest
done
echo "WINDOWS PASS"
