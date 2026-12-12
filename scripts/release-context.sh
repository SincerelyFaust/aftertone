#!/usr/bin/env bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_common.sh"

[[ $# -le 2 ]] || die "Usage: scripts/release-context.sh [base-tag] [output-directory]"
for tool in git zip; do
  require_command "$tool"
done
require_clean_tree

target="$(git rev-parse HEAD)"
base_tag="${1:-}"
if [[ -z "$base_tag" ]]; then
  base_tag="$(git describe --tags --abbrev=0 --match 'v[0-9]*' "$target")" ||
    die "No reachable version tag found. Specify the previous release tag."
fi
[[ "$base_tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] ||
  die "Expected a stable release tag such as v1.0.0."
base="$(git rev-parse --verify "refs/tags/$base_tag^{commit}")" ||
  die "Unknown release tag: $base_tag."
git merge-base --is-ancestor "$base" "$target" ||
  die "Release tag $base_tag is not an ancestor of HEAD."
[[ "$base" != "$target" ]] ||
  die "HEAD is already at $base_tag. Specify an earlier release tag."

output="${2:-$HOME/Downloads}"
mkdir -p "$output"
output="$(cd "$output" && pwd)"
archive="$output/aftertone-release-context-$base_tag-${target:0:12}.zip"
[[ ! -e "$archive" ]] || die "Archive already exists: $archive"

# Collect only committed content from the two fixed Git revisions.
stage="$(mktemp -d "$output/.aftertone-context.XXXXXX")"
trap 'rm -rf "$stage"' EXIT

printf 'Collecting Aftertone release context: %s..%s\n' "$base_tag" "$target"

git log "$base..$target" --no-merges --reverse --no-color \
  --format='%h %s%n%b' > "$stage/aftertone-commits.txt"
git diff --stat --no-color --no-ext-diff --no-textconv "$base" "$target" \
  > "$stage/aftertone-changes.txt"
git diff --binary --no-color --no-ext-diff --no-textconv "$base" "$target" \
  > "$stage/aftertone-diff.patch"
git archive --format=zip --prefix="aftertone-$base_tag/" \
  --output="$stage/aftertone-$base_tag.zip" "$base"
git archive --format=zip --prefix=aftertone-next/ \
  --output="$stage/aftertone-next.zip" "$target"

(
  cd "$stage"
  zip -q context.zip aftertone-commits.txt aftertone-changes.txt \
    aftertone-diff.patch "aftertone-$base_tag.zip" aftertone-next.zip
)
mv "$stage/context.zip" "$archive"
printf 'Release context: %s\n' "$archive"
