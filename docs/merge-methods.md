# Merge methods

The merge commit described in [How it works](how-it-works.md) is one of three ways a PR can land,
and which one is used is decided by the button pressed at merge time, after this action has run. So
the only way to be right in every case is to say what each one would do:

| method | what reaches the base branch | does the PR title matter |
|---|---|---|
| merge commit | the PR's commits plus a merge commit | yes, it is the merge commit's body (this action assumes the repository's default) |
| squash and merge | one commit | with GitHub's default message, only for a PR with more than one commit; a one-commit PR keeps that commit's own message |
| rebase and merge | each PR commit, copied onto the base | no |

The `merge-methods` input says which to predict for, preferred first:

```yaml
      - uses: non7top/release-please-forecast@v1
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
          merge-methods: squash,merge
```

- The first entry is the default. It decides the outputs (`version`, `would-release`, `bump-type`,
  `pr-contributes`, `merge-method`), the label, and the headline of the preview comment.
- With more than one entry, the comment opens with a table of what each method would release, then
  the default's full changelog, and the others folded below it.
- With one entry, only that method is predicted and the comment reads as it always has.
- With the input empty, the repository's own settings decide: the allowed methods, in the order
  squash, merge, rebase, when the token can read them (that needs `contents: write`, see
  [Permissions](reference.md#permissions)). When it cannot, only the merge commit is predicted, which
  is what earlier versions always did, and the job log says why. Entries the repository does not
  allow are dropped when the settings are readable.

The squash commit is built from GitHub's default message: the commit's own message for a one-commit
PR, and the PR title above a list of the commits otherwise, with the PR number after the title. When
the settings are readable, the repository's own squash title and message settings are used instead.
A rebase copies each PR commit onto the base without looking at the PR title, and its changelog links
point back at the original commits, since the copies exist only inside the runner.
