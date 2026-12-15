# release-please-forecast

A GitHub Action that tells you, on a pull request and before it is merged, which version
[release-please](https://github.com/googleapis/release-please) would release. It builds the commits
GitHub would create for the merge (merge commit, squash or rebase), dry-runs release-please against
them, and posts the result as a PR comment and a label.

```yaml
      - uses: actions/checkout@v7
        with:
          fetch-depth: 0
      - uses: non7top/release-please-forecast@v1
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
```

The workflow around it needs the `pull_request` types `opened`, `synchronize`, `reopened` and
`edited`, and a per-PR `concurrency` group. See [Usage](docs/usage.md) for the full workflow.

The comment it posts, here for a repository that allows all three merge methods:

![The release-please PREVIEW comment on a pull request: a table of what each merge method would release, then the changelog for the default method](docs/images/preview-comment.png)

## Docs

- [Usage](docs/usage.md): the full workflow, requirements, triggers and concurrency
- [How it works](docs/how-it-works.md): why the merge commit matters, and the preview comment
- [Merge methods](docs/merge-methods.md): predicting for merge commit, squash and rebase
- [Special pull requests](docs/special-prs.md): release-please's own release PR, and the PR that adopts it
- [Multi-package repositories](docs/multi-package.md)
- [Preflight checks](docs/preflight.md)
- [Inputs, outputs and permissions](docs/reference.md)
- [Versioning and releases](docs/releasing.md)

## License

MIT
