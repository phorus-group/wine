# CodeWeavers archives

CodeWeavers publishes the source of each CrossOver release at
https://media.codeweavers.com/pub/crossover/source/.

## Rules

- Each archive gets a branch `codeweavers/<version>`, made from the upstream tag that
  `sources/wine/VERSION` of the archive names, with the tree of `sources/wine` as one commit.
- That commit message has the archive URL, its date and its SHA-256.
- The branch is merged into `main` through a `merge/codeweavers-<version>` pull request, with the
  conflicts listed as for an upstream merge.
- Only `sources/wine` is imported. The other folders of the archive are separate projects with
  their own licences.

`codeweavers/26.3.0` is made from `wine-11.0` with `crossover-sources-26.3.0.tar.gz`, SHA-256
`ac99c8ca4b3848f3e81784135f023df266b61c2345726ea55a50b3e030dd6872`.
