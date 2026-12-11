# Branches and merges

## Rules

- `upstream` follows WineHQ's `master` and has no other commits.
- `main` is the default branch. Upstream files change on `main` only through merges and through
  commits that a person would also send upstream or that a feature of this fork needs.
- Phorus Group's own files are `.github/` and `AGENTS.md`.
- A merge of an upstream release is one pull request from `merge/<upstream tag>` to `main`, made with
  `git merge <upstream tag>`. Its commit message lists each conflict and how it was fixed.
- A merge is done when the build passes and the Windows Steam client installs and shows its sign-in
  window on a Mac.
- Commits copied from another repository keep their author, author date and message.
- Code from a repository without a licence, or with a licence that is not open source, is not
  copied. `dlls/lsteamclient` of `dappermint/winecx` is left out for this reason.
- A release is made with "Draft Release" from `main` and published by a person. Its name is the
  upstream version of the source followed by the CalVer, and "Release Build" uploads its files.
