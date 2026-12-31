#!/usr/bin/env bash
# Tests the version parsing and comparison as written in action.yml.
set -u
action="$(cd "$(dirname "$0")/.." && pwd)/action.yml"

eval "$(sed -n '/classify_bump() {$/,/^        }$/p' "$action")"
candidate_line=$(grep -E '^ +candidate=\$\(grep ' "$action")
base_line=$(grep -E '^ +base_version=\$\(grep ' "$action")

fail=0
expect() {
  if [ "$2" != "$3" ]; then echo "FAIL $1: got '$2', want '$3'"; fail=1; fi
}
check() {
  expect "$1 -> $2" "$(classify_bump "$1" "$2")" "$3"
}

check 1.7.0-fork.3 1.7.0-fork.4 patch
check 1.7.0-fork.9 1.7.0-fork.10 patch
check 1.7.0-fork.3 1.7.0 patch
check 1.7.0-fork.3 1.8.0-fork.1 minor
check 1.7.0-fork.3 2.0.0 major
check 1.7.0-fork.3 1.7.0-fork.3 ''
check 1.7.0-fork.4 1.7.0-fork.3 ''
check 1.7.0 1.7.0-fork.1 ''
check 1.2.3 1.2.4 patch
check 1.2.3 1.3.0 minor
check 1.2.3 2.0.0 major
check 1.2.3 1.2.3 ''
check 1.2.4 1.2.3 ''
check 1.2.3+a 1.2.3+b ''
check '' 1.2.3 ''

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work" || exit 1
for version in 1.2.3 1.7.0-fork.4; do
  printf '## [%s](https://example.invalid/compare) (2026-01-01)\n' "$version" > dryrun-output.txt
  cp dryrun-output.txt dryrun-base-output.txt
  candidate=''
  base_version=''
  eval "$candidate_line"
  eval "$base_line"
  expect "heading $version" "$candidate" "$version"
  expect "base heading $version" "$base_version" "$version"
done

[ "$fail" = 0 ] && echo OK
exit "$fail"
