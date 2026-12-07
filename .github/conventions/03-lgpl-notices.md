# LGPL notices

Wine is under the LGPL 2.1 or later, in `COPYING.LIB` and `LICENSE`.

## Rules

- `COPYING.LIB`, `LICENSE` and the notices at the top of each file stay unchanged.
- Each file phorus group changes gets a line under its copyright notice with the year and
  "Phorus Group", and the change is dated by its commit.
- Each tannin engine release has the exact source of this fork at the commit built, and the list of
  changed files with dates, which `engine-build` writes from `git format-patch upstream..main`.
