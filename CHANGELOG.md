# Changelog

## [1.10.2](https://github.com/non7top/release-please-forecast/compare/v1.10.1...v1.10.2) (2026-12-31)


### Bug Fixes

* keep the prerelease suffix when comparing versions ([5ed88f5](https://github.com/non7top/release-please-forecast/commit/5ed88f5739d7b0fe6cefef7891f4ffcbceb62126))
* keep the prerelease suffix when comparing versions ([19f3053](https://github.com/non7top/release-please-forecast/commit/19f30539ea1f22d10c62a16e992bcdf6d6378763))

## [1.10.1](https://github.com/non7top/release-please-forecast/compare/v1.10.0...v1.10.1) (2026-12-15)


### Bug Fixes

* **action:** shorten the description to fit the Marketplace limit ([ffa526b](https://github.com/non7top/release-please-forecast/commit/ffa526b1c058f268591a84cd30418545d5d2059e))
* **action:** shorten the description to fit the Marketplace limit ([80aa1cd](https://github.com/non7top/release-please-forecast/commit/80aa1cdc516daa5c66b948aada016a06c4991c73))

## [1.10.0](https://github.com/non7top/release-please-forecast/compare/v1.9.0...v1.10.0) (2026-12-15)


### Features

* predict for each merge method the repository can use ([8146f40](https://github.com/non7top/release-please-forecast/commit/8146f40c02770ba018e0bfdb5c0d6a9e3605b49d))
* predict for each merge method the repository can use ([02e9fc1](https://github.com/non7top/release-please-forecast/commit/02e9fc137d2e1351624f7a1d01534b12a7f0df22))

## [1.9.0](https://github.com/non7top/release-please-forecast/compare/v1.8.0...v1.9.0) (2026-12-14)


### Features

* **preflight:** add a merge-methods input and log when merge settings are unreadable ([0fc1165](https://github.com/non7top/release-please-forecast/commit/0fc1165850be51356311ef516f3fe3ac8ad6bd2b))
* **preflight:** add a merge-methods input to declare the merge methods in use ([c192729](https://github.com/non7top/release-please-forecast/commit/c19272995d7ebc328fe2bcb1e50c1ec0cb3efa41))


### Bug Fixes

* **preflight:** say in the log when the merge method settings cannot be read ([d7526ea](https://github.com/non7top/release-please-forecast/commit/d7526ea3f645d343500f9315275fd9eacb7071a9))

## [1.8.0](https://github.com/non7top/release-please-forecast/compare/v1.7.1...v1.8.0) (2026-12-01)


### Features

* add author and branding metadata to action.yml ([757c82d](https://github.com/non7top/release-please-forecast/commit/757c82d7b5233afd27a9cd4e170eef0a5ea1d8e6))
* add comment-on-no-release option to control preview on empty releases ([a5d1c2c](https://github.com/non7top/release-please-forecast/commit/a5d1c2c0880935b31c1791c3c5ac345cd025bcb2))


### Bug Fixes

* fail when the release-please dry run does not complete and harden fetch, fork and paging ([da4f397](https://github.com/non7top/release-please-forecast/commit/da4f39769998fef46b86683f8b4e752aa30d8000))
* fail when the release-please dry run does not complete and harden fetch, fork and paging ([90da054](https://github.com/non7top/release-please-forecast/commit/90da054cfd4b5fef7f316fbd62d6de1dba636790))
* fetch PR head commit via refs/pull/&lt;pr&gt;/head instead of raw head SHA ([31f484e](https://github.com/non7top/release-please-forecast/commit/31f484e0d5e74e971a087af797e0247d405f44aa))
* fetch PR head commit via refs/pull/&lt;pr&gt;/head instead of raw head SHA ([f21b4ee](https://github.com/non7top/release-please-forecast/commit/f21b4ee7f23baae8df9f1aa989f8767e3b89c530))
* handle read-only token permissions gracefully on fork pull requests ([0550f1b](https://github.com/non7top/release-please-forecast/commit/0550f1bef228ec5f561765d98cdfb13c60948f40))
* handle read-only token permissions gracefully on fork pull requests ([d9bad81](https://github.com/non7top/release-please-forecast/commit/d9bad819e6116f945d63d1928783ada04f33d93c))
* only tolerate write failures on fork PRs and predict from the fetched head SHA ([2a109c0](https://github.com/non7top/release-please-forecast/commit/2a109c0feb3d627a7fd491098e7b8387039da0dc))
* only tolerate write failures on fork PRs and predict from the fetched head SHA ([b1240ec](https://github.com/non7top/release-please-forecast/commit/b1240ec6deea66889abf1d0fac737d9b542216aa))
* pin release-please CLI to major version 17 in npx dry run ([b910978](https://github.com/non7top/release-please-forecast/commit/b9109784dc6af6096f1e0b5d6168c09f47121697))

## [1.7.1](https://github.com/non7top/release-please-forecast/compare/v1.7.0...v1.7.1) (2026-10-08)


### Bug Fixes

* say no releasable changes, not already pending, when nothing would release ([e3d2721](https://github.com/non7top/release-please-forecast/commit/e3d27212bc5e2ae4af451e6d7fbb6dd4899ac764))
* say no releasable changes, not already pending, when nothing would release ([faa1d61](https://github.com/non7top/release-please-forecast/commit/faa1d61396a11692e863b65ea475b6acdd4a77e7))

## [1.7.0](https://github.com/non7top/release-please-forecast/compare/v1.6.0...v1.7.0) (2026-10-08)


### Features

* mark already-pending entries when a PR also adds to the pending release ([e7d576f](https://github.com/non7top/release-please-forecast/commit/e7d576fa47a79e5a216f25df684325635c72ca2a))
* mark already-pending entries when a PR also adds to the pending release ([9cf1b69](https://github.com/non7top/release-please-forecast/commit/9cf1b692ac57f0c48343db7e5bb09369116e4b11))
* warn when a PR changes the bump of an already-pending release ([f161202](https://github.com/non7top/release-please-forecast/commit/f161202016d4c62db8bb70727179840a0d77485f))


### Bug Fixes

* read the version from release-please headings without a compare link ([8bd7547](https://github.com/non7top/release-please-forecast/commit/8bd7547188a92684590f76741b7d196c65f849c5))
* read the version from release-please headings without a compare link ([288f408](https://github.com/non7top/release-please-forecast/commit/288f40857abff9240704cd6b361e287e9636f1b9))

## [1.6.0](https://github.com/non7top/release-please-forecast/compare/v1.5.1...v1.6.0) (2026-10-07)


### Features

* flag PRs that only join an already-pending release ([7d24d8c](https://github.com/non7top/release-please-forecast/commit/7d24d8c006625e4e7b2df2f29cb81a43d6671d7b))
* flag PRs that only join an already-pending release ([f8e1cab](https://github.com/non7top/release-please-forecast/commit/f8e1cab801c5d370ae53d9543c4e6ee214af8f7e))
* keep the pending release visible, in a fold, with its own label ([77bab33](https://github.com/non7top/release-please-forecast/commit/77bab338f8de4c049521014301e91165c8704e06))

## [1.5.1](https://github.com/non7top/release-please-forecast/compare/v1.5.0...v1.5.1) (2026-09-26)


### Bug Fixes

* name the simulated merge commit in the previewed changelog ([1709a26](https://github.com/non7top/release-please-forecast/commit/1709a263f147f9cfddfe0522aa99672d42ff14b4))
* name the simulated merge commit in the previewed changelog ([5a41269](https://github.com/non7top/release-please-forecast/commit/5a412691d9eb5c1ce3dba5140bdb4d10e090905e))
* stop hardcoding manifest's "." key; dedupe linked-versions changelog repeats ([cd4b1b0](https://github.com/non7top/release-please-forecast/commit/cd4b1b05fbbc3c1b2ff98625ccfb647dbdaff52d))
* stop hardcoding the manifest's "." key, dedupe linked-versions changelog repeats ([f305bc0](https://github.com/non7top/release-please-forecast/commit/f305bc0f717d8a30b5fdd72dd9d26427becf32af))

## [1.5.0](https://github.com/non7top/release-please-forecast/compare/v1.4.1...v1.5.0) (2026-09-06)


### Features

* warn when the caller has no concurrency group, and name what was probed ([55add29](https://github.com/non7top/release-please-forecast/commit/55add29eff1a968ea385a3871df475d917997af4))
* warn when the caller has no concurrency group, and name what was probed ([fbd6a5c](https://github.com/non7top/release-please-forecast/commit/fbd6a5cff64277fd4704a242aaed3fd402f7a935))

## [1.4.1](https://github.com/non7top/release-please-forecast/compare/v1.4.0...v1.4.1) (2026-09-06)


### Bug Fixes

* predict the release on the PR that adopts release-please ([da002ea](https://github.com/non7top/release-please-forecast/commit/da002ead9099b3691608c3dcc8f9888f9a3100ca))
* predict the release on the PR that adopts release-please ([4fea643](https://github.com/non7top/release-please-forecast/commit/4fea6431d42052c94619893f3730888b64d6023f))

## [1.4.0](https://github.com/non7top/release-please-forecast/compare/v1.3.0...v1.4.0) (2026-09-04)


### Features

* put preflight warnings in the preview comment ([c506a0a](https://github.com/non7top/release-please-forecast/commit/c506a0aaff052169c14c69a1a5f52fe240b8f0a7))
* surface preflight warnings in the preview comment, and fix its heading levels ([dc8f3a0](https://github.com/non7top/release-please-forecast/commit/dc8f3a0f0e75c5f92611e4ecc125cb049c27d246))


### Bug Fixes

* head the preview comment with `# release-please PREVIEW` ([3116a53](https://github.com/non7top/release-please-forecast/commit/3116a534beb201bffffb5f2540e523bba86b5459))
