# wine

[![GitHub license](https://img.shields.io/badge/license-LGPL%202.1%20or%20later-blue.svg?style=flat)](../COPYING.LIB)

Fork of upstream Wine with the CodeWeavers changes and Mac changes of its own.

---

## Table of contents

- [What this fork is](#what-this-fork-is)
- [What the fork changes](#what-the-fork-changes)
- [Branches](#branches)
- [Building](#building)
- [Releases](#releases)
- [Sending a change upstream](#sending-a-change-upstream)
- [Building and contributing](#building-and-contributing)

---

## What this fork is

Upstream Wine from https://gitlab.winehq.org/wine/wine with its whole history, the changes of
CodeWeavers' public CrossOver source archive, the commits of branch `wine1123` of
`dappermint/winecx` with their authors, and Phorus Group's own commits. The root of the repository
is Wine's tree. Phorus Group's files are this folder and `AGENTS.md`.

The `dlls/lsteamclient` folder of `wine1123` is left out, because its `LICENSE` is Valve's
Steamworks SDK licence.

## What the fork changes

Everything outside this list is upstream Wine. Each change is a commit with its author and date in
`git log upstream..main`.

| Change | Source | Why |
|---|---|---|
| The Mac changes of CrossOver | CodeWeavers' public source archive, branch `codeweavers/<version>` | The base that the winecx commits below are made on |
| Merges of Wine releases into the CrossOver tree, msync fixes in `ntdll` and `server`, D3DMetal surface fixes in `winemac.drv`, a Dock name and icon per executable, and `FlsGetValue2` in `kernelbase` for Unity games | Branch `wine1123` of `dappermint/winecx` | A newer Wine than the CrossOver archive, and games that need these fixes |
| Wine runs from any folder as one bundle, and a `cxcompatdb.so` next to `ntdll.so` can set the DLL path, the load order, the DPI awareness and the large address awareness of each process | Mach9, branch `arm64-patched` of `athei/wine`, adapted to this tree | Settings for each program, given by the process that starts Wine |
| The Dock icon of a Windows program is drawn over the image that `WINE_ICON_UNDERLAY` names and under the one `WINE_ICON_OVERLAY` names, inset on each side by the fraction of its size in `WINE_ICON_INSET` | Phorus Group | A frame or badge that tells a Windows program from a Mac app in the Dock and the app switcher |
| The Dock entry has the name of the Windows program, its `FileDescription`, or the file name when that is empty, as Windows names a taskbar button | Phorus Group | The Dock and the app switcher show the name Windows shows |
| Processes started through the same loader link share one Dock entry | Phorus Group | A program and the helper processes it starts show one Dock entry, and macOS quits a process that gives its entry up later |
| Swapchain views of child windows are stacked in the Win32 order of the windows and hidden with them | Phorus Group | A program that renders into two overlapping child windows shows them in its own order, where stacking by the last present can put one over the other |
| With `WINE_LOGICAL_MODE=1`, a DPI-unaware process sees the current display mode at its own DPI, the size it sees for the screen, first in the mode list, and a change to that size keeps the real mode | Phorus Group | A game that DXMT upscales with MetalFX starts at the screen's logical size and fills the screen, while other programs keep Retina pixels |

The `arm64` branch has the same fork files on Mach9's arm64 Wine, and two Phorus Group commits
that start Wine on 16K pages when `KUSER_SHARED_DATA` is above 4GB.

## Branches

| Branch | What it has |
|---|---|
| `upstream` | WineHQ's `master` |
| `codeweavers/<version>` | `sources/wine` of CodeWeavers' archive of that version, one commit on the upstream release its `VERSION` names |
| `main` | `upstream`, merged with the CodeWeavers changes, then the copied and own commits. The default branch. |
| `merge/<upstream tag>` | One merge of an upstream release into `main`, merged by pull request |

## Building

The x86_64 engine, with i386 code for 32-bit programs, from the WineHQ wiki page
[MacOS-Building](https://gitlab.winehq.org/wine/wine/-/wikis/MacOS-Building), with mingw-w64 gcc for
the Windows half:

```bash
brew install bison pkg-config mingw-w64 molten-vk gnutls freetype sdl2
mkdir build && cd build
../configure --build=x86_64-apple-darwin --enable-archs=i386,x86_64 --without-x --without-wayland
make -j$(sysctl -n hw.ncpu)
```

On Apple silicon the build runs in an x86_64 shell, opened with `arch -x86_64 zsh`, with x86_64
Homebrew packages.

## Releases

A release is named by the Wine version in `VERSION` and the CalVer of the day, such as
`11.23-2026.12.1-<short sha>`. "Draft Release" in the Actions tab makes the draft on `main`, and
publishing it runs "Release Build". That workflow builds Wine for each architecture that
`.github/build-inputs.json` names, x86_64 on an Intel runner and arm64 on Apple silicon, with
`.github/scripts/build-macos.sh`, against the release of
[phorus-group/wine-macos-toolchain](https://github.com/phorus-group/wine-macos-toolchain) whose
manifest `toolchain-<arch>.json` is named there by URL and SHA-256. `.github/scripts/fetch-input.sh`
downloads each piece the manifest lists and unpacks them into one folder. x86_64 is built from the
release's commit and arm64 from the `arm64` branch commit in `commit` of its entry, so a newer
`arm64` commit goes into a release through a commit on `main` that changes it. The workflow uploads
`wine-<tag>-<arch>.tar.xz` for each architecture, `release.json` with the commit of each file, and
`SHA256SUMS`. Each file has Wine's install tree in `stage`, the licence files of the source in `src`
and the version, architecture and commit in `release.json`. Run by hand with a tag, "Release Build"
builds a draft from the commit the draft targets and a published release from its tag, and builds
only the files the release does not have yet.

The same build on a Mac, with the toolchain pieces unpacked into `toolchain`, as
`ARCH=<arch> .github/scripts/fetch-input.sh toolchain toolchain` does, and its `install.sh` run once,
and for arm64 `WINE_SRC` set to a checkout of the `arm64` commit:

```bash
ARCH=<arch> TOOLCHAIN=$PWD/toolchain DESTDIR=$PWD/stage .github/scripts/build-macos.sh
```

## Sending a change upstream

A fix that upstream Wine can use goes to WineHQ as a merge request, and stays in `main` whatever
the reply. [conventions/04-sending-fixes-upstream.md](conventions/04-sending-fixes-upstream.md)
has the steps.

## Building and contributing

See [Contributing guidelines](CONTRIBUTING.md).

## Authors and acknowledgment

Wine is written by the authors in [AUTHORS](../AUTHORS). The fork is maintained by the
[Phorus Group](https://phorus.group) team.
