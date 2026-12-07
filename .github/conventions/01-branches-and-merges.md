# Branches and merges

## Rules

- `upstream` follows WineHQ's `master` and has no other commits.
- `main` is the default branch. Upstream files change on `main` only through merges and through
  commits that a person would also send upstream or that the tannin product needs.
- phorus group's own files are `.github/` and `AGENTS.md`. They are left out of the patch queue that
  `engine-build` exports.
- A merge of an upstream release is one pull request from `merge/<upstream tag>` to `main`, made with
  `git merge <upstream tag>`. Its commit message lists each conflict and how it was fixed.
- A merge is done when the build passes and the Windows Steam client installs and shows its sign-in
  window on the reference Mac.
- Commits copied from another repository keep their author, author date and message.
- Code from a repository without a licence, or with a licence that is not open source, is not
  copied. `dlls/lsteamclient` of `dappermint/winecx` is left out for this reason.
