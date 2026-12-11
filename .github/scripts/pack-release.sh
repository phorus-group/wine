#!/bin/bash
# Packs an install tree of build-macos.sh into wine-<version>-<arch>.tar.xz: the tree in stage/,
# the licence files of the source in src/ and the version, architecture and commit in release.json.
#   pack-release.sh <version> <install tree> <output folder>
set -euo pipefail

version="$1" stage="$2" dist="$3"
ARCH="${ARCH:-x86_64}"
WINE_SRC="${WINE_SRC:-$(cd "$(dirname "$0")/../.." && pwd)}"
out="$(mktemp -d "$dist/.pack.XXXXXX")"
mkdir -p "$out/src"
cp -R "$stage" "$out/stage"
cp "$WINE_SRC/COPYING.LIB" "$WINE_SRC/LICENSE" "$out/src/"
for dir in "$WINE_SRC/libs"/*/; do
  lib="$(basename "$dir")"
  mkdir -p "$out/src/libs/$lib"
  find "$dir" -maxdepth 1 -type f \( -name 'LICENSE*' -o -name 'COPYING*' -o -name 'COPYRIGHT*' \) -exec cp {} "$out/src/libs/$lib/" \;
done
jq -n --arg version "$version" --arg arch "$ARCH" --arg commit "$(git -C "$WINE_SRC" rev-parse HEAD)" \
  '{version: $version, arch: $arch, commit: $commit}' > "$out/release.json"
file="$dist/wine-$version-$ARCH.tar.xz"
rm -f "$file"
tar -cf - -C "$out" . | xz -T0 > "$file"
rm -rf "$out"
echo "$file"
