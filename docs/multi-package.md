# Multi-package repositories

`current_version`/`candidate`/`bump-type` can only ever compare two scalar versions, so this action
only ever speaks to *one* package's history at a time. The common layout - a single package keyed by
`"."` in `.release-please-manifest.json` - needs nothing from you, and is read the same way as
before.

A repository split into per-directory packages (release-please's `cargo-workspace`/`linked-versions`
plugins, say) has no `"."` entry at all - the manifest is keyed by package path instead (e.g. `core`,
`app`, `tools/pack-cities`). Without telling this action which key stands in for the repo's version,
it falls back to the manifest's **first key**. That fallback is only correct when every package in
the manifest is kept at the same version by a `linked-versions` group with `merge: true` - the case
that shape of manifest usually comes from - since then any one key's version is every package's
version. Preflight warns about this fallback whenever it's in effect (see
[Preflight checks](preflight.md)), because it can't tell from the manifest alone whether your
packages are actually linked that way.

If your packages release independently (no `linked-versions` group, or one without `merge: true`),
the first-key fallback is guessing at the wrong thing - set the `package-name` input to the one
package whose version this prediction should follow:

```yaml
      - uses: non7top/release-please-forecast@v1
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
          package-name: core
```

This action still predicts one version for the whole PR, not one per package - that limitation isn't
new here, it's just no longer silently pointed at nothing.
