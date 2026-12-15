# Usage

```yaml
on:
  pull_request:
    # `edited` matters here, and isn't in GitHub's defaults - see below.
    types: [opened, synchronize, reopened, edited]
    branches: [master]

# Also not optional - see "Why the concurrency group matters" below.
concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number }}
  cancel-in-progress: true

jobs:
  preview:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      pull-requests: write
    steps:
      - uses: actions/checkout@v7
        with:
          # Full history and tags: this action needs to walk back to the
          # last release tag, and it builds its own merge commit on top of
          # this clone.
          fetch-depth: 0

      - uses: non7top/release-please-forecast@v1
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
```

## Requirements

- The repository must already be configured for release-please (a `release-please-config.json`
  and `.release-please-manifest.json` at minimum) - this action only *previews* what release-please
  would do, it doesn't replace configuring it.
- The checkout step before this action must use `fetch-depth: 0` (full history and tags).
- Say how your pull requests are merged, with [`merge-methods`](merge-methods.md), when it is not the
  merge commit. The prediction is only as good as that: it describes the methods it was told about
  or could read, and a PR merged some other way lands different commits.
- The calling workflow should declare a `concurrency` group keyed per PR, or two runs racing can
  leave the older one's prediction on the PR - see
  [Why the concurrency group matters](#why-the-concurrency-group-matters).
- The runner environment must have `git`, `bash`, `node`/`npm`/`npx`, `gh` CLI, and `jq` installed and available in `PATH` (all preinstalled on GitHub-hosted `ubuntu-latest` runners).

## Which `pull_request` types to trigger on

Add **`edited`** to the defaults. GitHub runs a `pull_request` workflow on
[`opened`, `synchronize`, and `reopened` only](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows)
unless you say otherwise, and that set is not enough for this action:

- **`edited`** - fires when [a PR's title or body is edited](https://docs.github.com/en/webhooks/webhook-events-and-payloads?actionType=edited#pull_request).
  The title is not cosmetic here. This action bakes it into the merge commit body exactly as GitHub
  would, and release-please parses it as a conventional commit - so retitling a PR from
  `fix: ...` to `feat!: ...` changes the predicted bump. Without `edited`, that retitle produces no
  run: the preview comment, the release label and the `version` output all keep asserting the old
  prediction, with nothing to indicate they're stale. This is precisely the drift the action exists
  to catch, so leaving `edited` out undermines the point of running it.
- **`synchronize`** - covers new commits, including a rebase or force-push, on its own.
- **`opened`**, **`reopened`** - the obvious ones.

The cost of `edited` is some redundant runs, since it also fires on body edits, which never affect the
prediction. A run is a few seconds (and skips the dry run entirely on release-please's own release
PR), so this is normally a fair trade for never showing a stale number.

Retargeting a PR onto a different base branch is also reported to fire `edited`, which would matter
for a workflow using a `branches:` filter. GitHub's published description of `edited` mentions only
the title and body, so that isn't confirmed here - treat it as a bonus rather than something to rely
on.

## Why the concurrency group matters

Adding `edited` creates a second problem that the concurrency group solves, so the two belong
together. Force-push a branch and rename its PR at the same time and GitHub delivers two events a
second apart - `synchronize`, carrying the *old* title, then `edited`, carrying the new one. Two
runs start, against the same head SHA but different titles, and therefore different predictions.
Both then delete and repost this PR's comment and set its label, with nothing ordering them. Last to
finish wins, and which run that is has nothing to do with which one held the newer title.

This is not hypothetical. Seen in the wild on a PR renamed from `fix:` to `chore(ci):` while being
force-pushed: the `edited` run finished first, correctly reported no release and removed the label;
the `synchronize` run finished three seconds later, deleted that comment, and left a `0.4.1` patch
prediction and a `RELEASE` label on a PR that would release nothing.

```yaml
concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number }}
  cancel-in-progress: true
```

Keyed per PR, so concurrent PRs still preview in parallel. `cancel-in-progress: true` also stops
paying for a run whose answer is already superseded; a group without it serialises rather than
cancels, which fixes the ordering too and is why preflight only checks that a `concurrency` group
exists at all.

Cancelling is the only fix here that covers the label as well as the comment. Everything else this
action does to keep a stale answer off a PR works by putting information *in* the comment, and a
label has no body to carry it.

## Computing the prediction without touching the PR

To only compute the prediction (e.g. to name build artifacts) without touching the PR at all:

```yaml
      - name: Predict next version
        id: predict
        if: github.event_name == 'pull_request'
        uses: non7top/release-please-forecast@v1
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
          post-comment: 'false'

      - run: echo "Would release ${{ steps.predict.outputs.version }}"
        if: steps.predict.outputs.version != ''
```

## The working tree afterwards

This action leaves the working tree checked out on its own synthetic branch for the default
merge method (`preview-merge`, `preview-squash` or `preview-rebase`; or, if simulating it failed, on
the PR's own unmerged head commit) so it can compute the prediction. If a later step in your job
needs the PR's real head commit checked out again (e.g. to build it), restore it explicitly, since
this action already fetched it locally:

```yaml
      - run: git checkout ${{ github.event.pull_request.head.sha }}
```

This action only runs anything meaningful on `pull_request` events - it reads
`github.event.pull_request.*` context that isn't populated on other event types.
