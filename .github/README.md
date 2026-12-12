# wine

[![GitHub license](https://img.shields.io/badge/license-LGPL%202.1%20or%20later-blue.svg?style=flat)](../COPYING.LIB)

Fork of [Wine](https://gitlab.winehq.org/wine/wine) for macOS, with the CrossOver changes of
CodeWeavers. Used by the engines of [Tannin](https://github.com/phorus-group/tannin).

---

## Table of contents

- [Getting started](#getting-started)
- [Building](#building)
- [Building and contributing](#building-and-contributing)
- [Authors and acknowledgment](#authors-and-acknowledgment)

---

## Getting started

Download the latest build from the [releases](https://github.com/phorus-group/wine/releases).

| Branch | Architecture |
|---|---|
| `main` | Intel, and Apple silicon through Rosetta |
| `arm64` | Apple silicon |

## Building

```bash
brew install bison pkg-config mingw-w64 molten-vk gnutls freetype sdl2
mkdir build && cd build
../configure --build=x86_64-apple-darwin --enable-archs=i386,x86_64 --without-x --without-wayland
make -j$(sysctl -n hw.ncpu)
```

On Apple silicon, run it in an x86_64 shell (`arch -x86_64 zsh`) with x86_64 Homebrew packages. See
[MacOS-Building](https://gitlab.winehq.org/wine/wine/-/wikis/MacOS-Building) in the Wine wiki for
more options.

## Building and contributing

See [Contributing guidelines](CONTRIBUTING.md).

## Authors and acknowledgment

Wine is developed by its [authors](../AUTHORS), with changes from CodeWeavers,
[winecx](https://github.com/dappermint/winecx) and [Mach9](https://github.com/athei/wine). The fork
is maintained by the [Phorus Group](https://phorus.group) team.
