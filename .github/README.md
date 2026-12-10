# wine

[![GitHub license](https://img.shields.io/badge/license-LGPL%202.1%20or%20later-blue.svg?style=flat)](../COPYING.LIB)

Fork of upstream Wine with the CodeWeavers changes, for the engine of
[Tannin](https://github.com/phorus-group/tannin).

---

## Table of contents

- [What this fork is](#what-this-fork-is)
- [What the fork changes](#what-the-fork-changes)
- [Branches](#branches)
- [Building](#building)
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

| Change | Source | Why the Tannin engine needs it |
|---|---|---|
| The Mac changes of CrossOver | CodeWeavers' public source archive, branch `codeweavers/<version>` | The base that the winecx commits below are made on |
| Merges of Wine releases into the CrossOver tree, msync fixes in `ntdll` and `server`, D3DMetal surface fixes in `winemac.drv`, a Dock name and icon per executable, and `FlsGetValue2` in `kernelbase` for Unity games | Branch `wine1123` of `dappermint/winecx` | A newer Wine than the CrossOver archive, and games that need these fixes |
| The engine runs from any folder as one bundle, and `compatdb.so` can set the DLL path, the load order, the DPI awareness and the large address awareness of each process | Mach9, branch `arm64-patched` of `athei/wine`, adapted to this tree | The per-game settings of `compatdb` in the tannin monorepo |
| When `TANNIN_ICON_FRAME` is `1`, the Dock icon of a Windows program gets a frame in the colours of the Tannin icon | Phorus Group | The icon frame setting of the Tannin app, to tell a Windows program from a Mac app in the Dock and the app switcher |
| The Dock entry has the name of the Windows program, its `FileDescription`, or the file name when that is empty, as Windows names a taskbar button | Phorus Group | The Dock and the app switcher show the name Windows shows |
| Processes started through the same loader link share one Dock entry | Phorus Group | Steam shows one Dock entry for steam.exe and its web helper, and macOS quits a process that gives its entry up later |
| Swapchain views of child windows are stacked in the Win32 order of the windows and hidden with them | Phorus Group | Steam renders its frame and its store into two child windows, and stacking by the last present put the frame over the store |
| With `WINE_LOGICAL_MODE=1`, a DPI-unaware process sees the current display mode at its own DPI, the size it sees for the screen, first in the mode list, and a change to that size keeps the real mode | Phorus Group | A game with MetalFX upscaling in Tannin starts at the screen's logical size and fills the screen while other programs keep Retina pixels, and DXMT upscales it to the screen |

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
Homebrew packages. The options of the Tannin engine are in `engine-build` of the tannin monorepo.

## Sending a change upstream

A fix that is not glue for the Tannin product goes to WineHQ as a merge request, and stays in
`main` whatever the reply. [conventions/04-sending-fixes-upstream.md](conventions/04-sending-fixes-upstream.md)
has the steps.

## Building and contributing

See [Contributing guidelines](CONTRIBUTING.md).

## Authors and acknowledgment

Wine is written by the authors in [AUTHORS](../AUTHORS). The fork is maintained by the
[Phorus Group](https://phorus.group) team.
