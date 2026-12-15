# How it works

release-please decides the next version by reading conventional-commit messages back to the last
release tag. But if your repository merges pull requests via **"Create a merge commit"**, the
commit that actually lands on your base branch is the *merge commit* - subject
`Merge pull request #N from owner/branch`, body: the PR's title - not the PR branch's own commits.
GitHub bakes the PR title into that merge commit's body, and release-please reads it as its own
conventional commit. That means a plain dry run against just the PR branch's commits can
under-predict the real bump whenever the PR title has drifted from what those commits actually say.

This action closes that gap: it builds the *exact* merge commit GitHub would create for the PR,
dry-runs release-please's CLI against that synthetic history, and reports what would happen - with
no side effects on the real repository unless you opt into them. Repositories that squash or rebase
get the same treatment for those methods, see [Merge methods](merge-methods.md).

## Why one change shows up twice

A consequence of that premise, and the first thing people take for a bug: the previewed changelog
lists the same change twice - once for the commit on the branch, once for the merge commit carrying
the PR title. Both are real. release-please reads both, and the published changelog has both
entries too; it just isn't obvious when the PR title matches the commit subject word for word, since
the two entries then read identically.

What is *not* real is that merge commit's SHA. It exists only inside the runner, so its link
resolves to nothing and GitHub will create a different commit on merge. The preview therefore names
that entry instead of citing it:

```markdown
* **ci:** extract apt-repo publish/sign into reusable composite actions (the merge commit GitHub would create for this PR)
* **ci:** extract apt-repo publish/sign into reusable composite actions ([380196e](...))
```

There is no good lever for removing the doubling: it follows from merging via merge commits at all,
which is the premise this action exists to model. Squash-merging avoids it and takes the prediction
with it. Giving the PR a title distinct from the commit subject at least makes the two entries say
different things, which is how this repository's own changelog reads.

A different, unwanted doubling can show up on a repository using a `linked-versions` plugin group
with `merge: true` (see [Multi-package repositories](multi-package.md)): the changelog
release-please's own dry run produces there appears to repeat the identical
`<details><summary>version</summary>...</details>` block once per linked package, before it ever gets
to printing one combined update count. This action drops immediately-repeated identical blocks
defensively, so that repetition doesn't reach the preview comment - regardless of whether it turns
out to be release-please's own behavior or an artifact of the dry run specifically.

## The comment and the label

Optionally (default on), the action also posts/updates a PR comment previewing the release-please
output, and adds/removes a label on the PR to flag whether merging it would trigger a release.

That comment ends by naming the three inputs it was computed from - the head SHA, the base branch
and the commit it was at, and the PR title as the run was handed it. All three move, and the base
moves without anything re-running this action, since another PR merging is not an event on this one.
The footer is what lets a reader tell a current prediction from one that describes a state the
repository has since left.
