# Contributing guidelines

There are two main ways to contribute to the fork: submitting issues and submitting
fixes/changes/improvements via pull requests.

## Submitting issues

Submit issues [here](https://github.com/phorus-group/wine/issues). A bug of Wine that also happens
with upstream Wine belongs in [WineHQ's bug tracker](https://bugs.winehq.org).

* Search for existing issues to avoid reporting duplicates.
* Test it against the most recent commit of `main`. It might have been already fixed.
* Include the Wine log of the program and the commit of this fork it ran with.

## Submitting PRs

Submit PRs [here](https://github.com/phorus-group/wine/pulls).

* All development is performed in the `main` branch. Base PRs against `main`.
* A merge of an upstream release is one PR from `merge/<upstream tag>` to `main`. Its commit message
  lists each conflict and how it was fixed.
* Each changed file keeps Wine's LGPL notice and gets a dated notice of the change.
* A fix that upstream Wine can use is also sent to WineHQ as a merge request, and stays in `main`
  whatever the reply.
* If you fix a bug, add the Wine test that reproduces it, in the `tests` folder of the DLL, when one
  can be written.
* Follow the conventions in [conventions/](conventions/), read in full as [AGENTS.md](../AGENTS.md)
  says.

## Building

See [Building](README.md#building).

## Contacting maintainers

* If something cannot be done, is not convenient, or does not work: submit an [issue](#submitting-issues).
