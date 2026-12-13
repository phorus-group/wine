#!/bin/bash
# Builds Wine for macOS and installs it into $DESTDIR.
#   ARCH       x86_64 for the i386 and x86_64 Wine, arm64 for the arm64ec, aarch64 and i386 Wine
#   TOOLCHAIN  the unpacked pieces of a phorus-group/wine-macos-toolchain release, whose install.sh ran
#   WINE_SRC   the Wine source, by default the checkout this script is in
#   BUILD_DIR  the build tree, by default build/wine-$ARCH under the current folder
#   DESTDIR    the install tree
# WINE_CONFIGURE_EXTRA adds configure options. When ccache is on PATH, every compiler runs through it.
set -euo pipefail

ARCH="${ARCH:-x86_64}"
TOOLCHAIN="${TOOLCHAIN:?TOOLCHAIN is the unpacked toolchain release}"
WINE_SRC="${WINE_SRC:-$(cd "$(dirname "$0")/../.." && pwd)}"
BUILD_DIR="${BUILD_DIR:-$PWD/build/wine-$ARCH}"
DESTDIR="${DESTDIR:?DESTDIR is the install tree}"
scripts="$(cd "$(dirname "$0")" && pwd)"

case "$ARCH" in
  x86_64)
    options=(--build=x86_64-apple-darwin "--enable-archs=i386,x86_64")
    ;;
  arm64)
    options=("--enable-archs=arm64ec,aarch64,i386" "--with-mingw=$TOOLCHAIN/llvm-mingw/bin/clang"
      CODESIGN_IDENTITY=- PROVISIONING_PROFILE=
      ac_cv_lib_soname_EGL=libEGL.1.dylib)
    ;;
  *)
    echo "error: ARCH is $ARCH, use x86_64 or arm64" >&2
    exit 1
    ;;
esac
options+=(--without-x --without-wayland --without-ffmpeg --with-gstreamer --disable-tests --with-vulkan)
read -r -a extra <<< "${WINE_CONFIGURE_EXTRA:-}"

hostlibs="$TOOLCHAIN/hostlibs"
export PKG_CONFIG_PATH="$hostlibs/lib/pkgconfig"
export CPPFLAGS="-I$hostlibs/include -I$TOOLCHAIN/moltenvk/include ${CPPFLAGS:-}"
export LDFLAGS="-L$hostlibs/lib -Wl,-rpath,$hostlibs/lib -L$TOOLCHAIN/moltenvk/lib ${LDFLAGS:-}"
export CFLAGS="${CFLAGS:--g -O2} -ffile-prefix-map=$HOME=/home"
export CROSSCFLAGS="${CROSSCFLAGS:--g -O2} -ffile-prefix-map=$HOME=/home"
bison_dir="$(brew --prefix bison)/bin"
export PATH="$bison_dir:$PATH"

if [ "$ARCH" = arm64 ]; then
  export LDFLAGS="-L$TOOLCHAIN/vulkan-loader/lib $LDFLAGS"
  export CPPFLAGS="-DWINE_HIGH_USER_SHARED_DATA $CPPFLAGS"
  export CROSSCFLAGS="-O2 -DWINE_HIGH_USER_SHARED_DATA -ffile-prefix-map=$HOME=/home"
fi

if command -v ccache > /dev/null; then
  wrap="$BUILD_DIR-ccache-bin"
  mkdir -p "$wrap"
  for compiler in clang clang++ x86_64-w64-mingw32-clang i686-w64-mingw32-clang x86_64-w64-mingw32-gcc \
    i686-w64-mingw32-gcc; do
    if command -v "$compiler" > /dev/null; then
      ln -sf "$(command -v ccache)" "$wrap/$compiler"
    fi
  done
  export PATH="$wrap:$PATH"
fi

mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"
if [ ! -f Makefile ]; then
  CC="clang -arch $ARCH" CXX="clang++ -arch $ARCH" "$WINE_SRC/configure" --prefix=/ \
    "${options[@]}" ${extra[@]+"${extra[@]}"}
fi
make -j"$(sysctl -n hw.ncpu)"
rm -rf "$DESTDIR"
make install DESTDIR="$DESTDIR"
{ grep -rl "$BUILD_DIR/\|$WINE_SRC/" "$DESTDIR/include" 2> /dev/null || true; } | while read -r file; do
  sed -i '' "s|$WINE_SRC/||g; s|$BUILD_DIR/||g" "$file"
done
find "$DESTDIR/bin" "$DESTDIR/lib" -type f ! -path "*-windows/*" | while read -r file; do
  if grep -q "path $hostlibs/lib " < <(otool -l "$file" 2> /dev/null); then
    install_name_tool -delete_rpath "$hostlibs/lib" "$file" 2> /dev/null
    if [ "$ARCH" = arm64 ]; then
      codesign -f -s - "$file"
    fi
  fi
done
if [ "$ARCH" = arm64 ]; then
  codesign -f -s - --entitlements "$scripts/arm64-entitlements.plist" "$DESTDIR/lib/wine/aarch64-unix/wine.app"
fi
