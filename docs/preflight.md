# Preflight checks

Every requirement in [Usage](usage.md#requirements) is one you can get silently wrong: nothing fails,
the prediction is just quietly computed from a false premise and then reported with exactly the
confidence of a correct one. So the action checks its own preconditions first and reports anything
missing:

| check | warns when |
|---|---|
| full history | the checkout is shallow (`git rev-parse --is-shallow-repository`), so release-please may not see back to the last release |
| `merge-methods` entries | the input has an entry other than `squash`, `merge` or `rebase`, which would otherwise be dropped silently |
| `edited` trigger | the running workflow file never mentions `edited`, so retitling a PR won't re-run it |
| `concurrency` group | the running workflow file never mentions `concurrency`, so two runs racing can leave the older one's prediction on the PR |
| release-please config | `release-please-config.json` or `.release-please-manifest.json` is absent from the checkout |

Anything found is reported twice: as a job annotation, and as a warning block at the top of the
preview comment (when `post-comment` is `true`), above the version and changelog it qualifies. The
comment is the copy that matters - an annotation is only seen by someone who opens the run summary,
whereas these warnings all amount to "the version below may be wrong", which needs to reach whoever
is about to click merge.

These **only ever warn** - preflight never fails the run - and they **stay quiet whenever they can't
tell for certain**. A workflow file that isn't in the checkout, a reusable workflow defined in
another repository: both pass silently rather than being guessed at. The asymmetry is deliberate. A
warning that fires wrongly on a shared action teaches people to ignore all of its warnings, so missing
a real misconfiguration is the cheaper mistake.

The `edited` check reads only the workflow that is currently running, which needs no YAML parsing:
this action does nothing except on `pull_request` events, so that file necessarily has the trigger
already, and the only remaining question is whether `edited` appears in it. A mention anywhere in the
file - a comment included - counts as configured. Scanning just that one file also avoids having to
work out which workflows reference this action, which isn't reliably answerable once a repository has
been renamed or the action is pinned by SHA.

Set `preflight: 'false'` to switch all of it off.
