#!/usr/bin/env bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_common.sh"

[[ $# -le 1 ]] || die "Usage: scripts/release.sh [release-notes.md]"
notes="${1:-}"
if [[ -n "$notes" ]]; then
  [[ -s "$notes" ]] || die "Release notes file is missing or empty: $notes"
fi

require_release_checkout
require_command shasum
read_version
check_release_available

for asset in Aftertone.apk Aftertone.ipa SHA256SUMS.txt build-info.txt; do
  [[ -s "$RELEASE_DIR/$asset" ]] || die "Missing $asset. Run scripts/build.sh first."
done
[[ "$(cat "$RELEASE_DIR/build-info.txt")" == "$(build_info)" ]] ||
  die "Build assets do not match HEAD and pubspec.yaml. Rebuild before publishing."
(
  cd "$RELEASE_DIR"
  shasum -a 256 -c SHA256SUMS.txt
)

# A retry may reuse a tag already pointing at this exact commit.
if git show-ref --verify --quiet "refs/tags/$TAG"; then
  [[ "$(git rev-parse "refs/tags/$TAG^{commit}")" == "$COMMIT" ]] ||
    die "Local tag $TAG points to another commit."
else
  remote_tags="$(git ls-remote --tags origin "refs/tags/$TAG" "refs/tags/$TAG^{}")"
  if [[ -n "$remote_tags" ]]; then
    git fetch origin "refs/tags/$TAG:refs/tags/$TAG"
    [[ "$(git rev-parse "refs/tags/$TAG^{commit}")" == "$COMMIT" ]] ||
      die "Remote tag $TAG points to another commit."
  else
    git tag -a "$TAG" "$COMMIT" -m "Aftertone $TAG"
  fi
fi

# Never force-push or overwrite a published release.
git push origin "$COMMIT:refs/heads/main"
git push origin "refs/tags/$TAG"

args=(--repo "$REPO" --verify-tag --title "Aftertone $TAG" --latest)
if [[ -n "$notes" ]]; then
  args+=(--notes-file "$notes")
else
  args+=(--generate-notes)
fi

gh release create "$TAG" \
  "$RELEASE_DIR/Aftertone.apk" \
  "$RELEASE_DIR/Aftertone.ipa" \
  "$RELEASE_DIR/SHA256SUMS.txt" \
  "${args[@]}"
