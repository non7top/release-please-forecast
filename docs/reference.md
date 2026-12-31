# Reference

## Inputs

| Name            | Required | Default   | Description                                                                                                                                                     |
|-----------------|----------|-----------|-------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `github-token`  | yes      | -         | Token for release-please's own API calls and (if `post-comment` is `true`) for commenting/labeling the PR. Composite actions can't read the secrets context directly, so this must be passed in explicitly (e.g. `secrets.GITHUB_TOKEN`). |
| `post-comment`  | no       | `'true'`  | Whether to also post/update a preview PR comment and set/remove the release label as a side effect. |
| `comment-on-no-release` | no | `'true'` | Whether to post/update the preview PR comment when no releasable changes are detected. Ignored when `post-comment` is `false`. |
| `release-label` | no       | `'RELEASE'` | Name of the label to create (if missing) and add/remove/recolor on the PR when `post-comment` is `true`, to flag whether merging it would trigger a release and (via color) what kind of bump it would be. |
| `pending-label` | no       | `'RELEASE PENDING'` | Name of the label to create (if missing) and add/remove on the PR when `post-comment` is `true` and a release is already pending on the base branch but this PR adds nothing to it. Used instead of `release-label` in that case. |
| `preflight`     | no       | `'true'`  | Whether to check the calling workflow and repository for the setup this action depends on and report anything missing, as job annotations and at the top of the preview comment. Warnings only - never fails the run, and stays quiet when it can't tell. See [Preflight checks](preflight.md). |
| `merge-methods` | no       | `''`      | Merge methods to predict for, comma-separated and in order of preference, from `squash`, `merge` and `rebase` (for example `squash,merge`). The first is the default and drives the outputs, the label and the comment headline. With several, the comment opens with what each would release. Empty means the repository's allowed methods when its settings are readable, otherwise only the merge commit. See [Merge methods](merge-methods.md). |
| `package-name`  | no       | `''`      | Key into `.release-please-manifest.json` this action reads the current version from and classifies the predicted bump against. Leave empty for the common single-package layout keyed by `"."`. See [Multi-package repositories](multi-package.md). |

## Outputs

| Name            | Description                                                                 |
|-----------------|------------------------------------------------------------------------------|
| `version`       | Predicted next version (e.g. `1.2.0`) if this PR were merged right now. Empty when there are no releasable changes, and also when a release would happen but the version couldn't be predicted with confidence - check `would-release` to tell the two apart. |
| `would-release` | Whether merging this PR would trigger a release (`"true"`/`"false"`).       |
| `pr-contributes` | Whether this PR itself adds releasable changes (`"true"`/`"false"`). `"false"` with `would-release` `"true"` means a release is already pending on the base branch and this PR would merely be part of it. |
| `bump-type`     | Predicted bump type (`"major"`/`"minor"`/`"patch"`) if this PR were merged right now. Empty in exactly the cases `version` is empty. |
| `merge-method`  | The merge method the other outputs were predicted for (`"squash"`, `"merge"` or `"rebase"`): the first of `merge-methods`, or the first allowed method when that is empty. |

`X.Y.Z` and `X.Y.Z-pre` versions are recognized (a later prerelease of the same `X.Y.Z` counts as
`patch`); any other shape comes back empty rather than guessed at. If the release-please dry run itself fails (auth, network,
npm), the action fails with the tail of its output instead of reporting that no release is planned.

When `post-comment` is `true`, the release label is also recolored by `bump-type`: red (`D93F0B`) for
major, yellow (`FBCA04`) for minor, green (`0E8A16`) for patch, and grey (`6E7781`) when a release
would happen but the bump couldn't be determined (the preview comment says why). If your workflow
also colors this same label elsewhere (e.g. from release-please's own generated release PR, once
merged), keep both color schemes in sync so the label means the same thing everywhere it shows up.

## Permissions

The calling job needs:

```yaml
permissions:
  contents: read
  pull-requests: write # only needed when post-comment is true
```

GitHub only returns a repository's merge method settings (`allow_merge_commit` and the other
`allow_*` fields) to a token with `contents: write`; with `contents: read` they come back as `null`.
The action does not ask for `contents: write` for this, so under the permissions above it cannot see
which methods the repository allows. With `merge-methods` empty it then predicts for the merge commit
only, as earlier versions did, and says so in the job log on every run. Say which methods your
repository uses with the [`merge-methods`](merge-methods.md) input instead (for example
`merge-methods: squash,merge`), which is used as given. Granting `contents: write` also works, and
additionally drops entries the repository does not allow, but is a lot of permission for one lookup.

On pull requests opened from forks in public repositories, GitHub provides a read-only `GITHUB_TOKEN`. The action still computes the prediction and sets step outputs, but logs a warning and skips commenting or labeling when the write is refused on a fork PR. The same failure on a PR from the same repository still fails the step.
