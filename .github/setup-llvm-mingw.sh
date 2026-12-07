#!/bin/bash
set -euo pipefail

version=20260908
sha256=d1dc5d1ecf3a3ced5ed5544c72f1acd0c8e84eb3024d520ecc6b143eec62a149
name="llvm-mingw-$version-ucrt-macos-universal"
archive="$RUNNER_TEMP/$name.tar.xz"
curl -fsSL --retry 3 -o "$archive" "https://github.com/mstorsjo/llvm-mingw/releases/download/$version/$name.tar.xz"
echo "$sha256  $archive" | shasum -a 256 -c -
sudo mkdir -p /opt/llvm-mingw
sudo tar -xJf "$archive" -C /opt/llvm-mingw --strip-components 1
