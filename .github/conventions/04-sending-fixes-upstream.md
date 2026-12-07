# Sending fixes upstream

## Rules

- A fix that is not glue for the tannin product is sent to WineHQ as a merge request on
  https://gitlab.winehq.org/wine/wine, following WineHQ's own rules for patches.
- The fix stays in `main` whatever the reply. It leaves `main` only when upstream has the same change
  and a merge from upstream brings it.
- The pull request in this repository links the merge request.
