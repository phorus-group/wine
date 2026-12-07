# wine

[![GitHub license](https://img.shields.io/badge/license-LGPL%202.1%20or%20later-blue.svg?style=flat)](../COPYING.LIB)

Fork of upstream Wine with the CodeWeavers changes, for the engine of
[tannin](https://github.com/tannin-app/tannin).

---

## Table of contents

- [What this fork is](#what-this-fork-is)
- [Branches](#branches)
- [Building](#building)
- [Sending a change upstream](#sending-a-change-upstream)
- [Building and contributing](#building-and-contributing)

---

## What this fork is

Upstream Wine from https://gitlab.winehq.org/wine/wine with its whole history, the changes of
CodeWeavers' public CrossOver source archive, the commits of branch `wine1123` of
`dappermint/winecx` with their authors, and phorus group's own commits. The root of the repository
is Wine's tree. phorus group's files are this folder and `AGENTS.md`.

The `dlls/lsteamclient` folder of `wine1123` is left out, because its `LICENSE` is Valve's
Steamworks SDK licence.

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
Homebrew packages. The options of the tannin engine are in `engine-build` of the tannin monorepo.

## Sending a change upstream

A fix that is not glue for the tannin product goes to WineHQ as a merge request, and stays in
`main` whatever the reply. [conventions/04-sending-fixes-upstream.md](conventions/04-sending-fixes-upstream.md)
has the steps.

## Building and contributing

See [Contributing guidelines](CONTRIBUTING.md).

## Authors and acknowledgment

Wine is written by the authors in [AUTHORS](../AUTHORS). The fork is maintained by the
[Phorus Group](https://phorus.group) team.
