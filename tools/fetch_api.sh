#!/bin/sh
# Get the GDExtension API of one Godot release into api/<tag>/: download the Linux editor for the tag, check it
# against the release's SHA512-SUMS.txt, and dump the interface and API JSON (with the class reference) from it.
#
#   tools/fetch_api.sh 4.9-stable                     # download the release
#   tools/fetch_api.sh 4.9-stable --godot /usr/bin/godot   # use a local binary of that release instead
set -eu

usage() {
    echo "usage: $0 <tag, like 4.8-stable> [--godot <binary>]" >&2
    exit 2
}

[ $# -ge 1 ] || usage
tag=$1
shift
godot=
case "${1-}" in
    --godot) [ $# -eq 2 ] || usage; godot=$2 ;;
    "") ;;
    *) usage ;;
esac
case "$tag" in
    *[!A-Za-z0-9._-]*|"") echo "$0: bad tag '$tag'" >&2; exit 2 ;;
esac

root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

if [ -z "$godot" ]; then
    archive="Godot_v${tag}_linux.x86_64.zip"
    base="https://github.com/godotengine/godot/releases/download/$tag"
    echo "fetch: downloading $archive"
    curl --fail --location --silent --show-error --output "$work/$archive" "$base/$archive"
    curl --fail --location --silent --show-error --output "$work/SHA512-SUMS.txt" "$base/SHA512-SUMS.txt"
    # A missing line must fail, not pass: grep exits non-zero, and sha512sum --check rejects an empty list.
    grep " $archive\$" "$work/SHA512-SUMS.txt" > "$work/sum.txt"
    (cd "$work" && sha512sum --check --status sum.txt)
    echo "fetch: checksum matches"
    mkdir "$work/bin"
    (cd "$work/bin" && unzip -q "../$archive")
    godot="$work/bin/Godot_v${tag}_linux.x86_64"
fi

version=$("$godot" --version)
case "$version" in
    "$(echo "$tag" | sed 's/-/./')".*) ;;
    *) echo "$0: $godot is version $version, not $tag" >&2; exit 1 ;;
esac

mkdir "$work/dump"
(cd "$work/dump" &&
    "$godot" --headless --dump-gdextension-interface-json --dump-gdextension-interface --dump-extension-api-with-docs \
        > dump.log 2>&1) || { cat "$work/dump/dump.log" >&2; exit 1; }

target="$root/api/$tag"
mkdir -p "$target"
for file in gdextension_interface.json gdextension_interface.h extension_api.json; do
    [ -s "$work/dump/$file" ] || { echo "$0: Godot did not write $file" >&2; exit 1; }
    cp "$work/dump/$file" "$target/$file"
done
echo "fetch: wrote $target ($version)"
