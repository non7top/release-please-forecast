# Documentation

New here: read [Usage](usage.md) to set the action up, then [Merge methods](merge-methods.md) to tell
it how your repository merges. The rest is for when you need it.

## Set up

- [Usage](usage.md): the full workflow
  - [Requirements](usage.md#requirements)
  - [Which `pull_request` types to trigger on](usage.md#which-pull_request-types-to-trigger-on)
  - [Why the concurrency group matters](usage.md#why-the-concurrency-group-matters)
  - [Computing the prediction without touching the PR](usage.md#computing-the-prediction-without-touching-the-pr)
  - [The working tree afterwards](usage.md#the-working-tree-afterwards)
- [Merge methods](merge-methods.md): predicting for merge commit, squash and rebase, and the `merge-methods` input
- [Multi-package repositories](multi-package.md): the `package-name` input

## Understand it

- [How it works](how-it-works.md): why the merge commit matters
  - [Why one change shows up twice](how-it-works.md#why-one-change-shows-up-twice)
  - [The comment and the label](how-it-works.md#the-comment-and-the-label)
- [Special pull requests](special-prs.md)
  - [release-please's own release PR](special-prs.md#release-pleases-own-release-pr)
  - [The PR that adopts release-please](special-prs.md#the-pr-that-adopts-release-please)
- [Preflight checks](preflight.md): what the action warns about, and why it only warns

## Look something up

- [Reference](reference.md)
  - [Inputs](reference.md#inputs)
  - [Outputs](reference.md#outputs)
  - [Permissions](reference.md#permissions)
- [Versioning and releases](releasing.md)
  - [It previews its own release PRs](releasing.md#it-previews-its-own-release-prs)
