#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

REPO="sincerelyfaust/aftertone"
RELEASE_DIR="$ROOT/build/release"

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

require_command() {
  command -v "$1" >/dev/null 2>&1 || die "Missing command: $1"
}

require_clean_tree() {
  [[ -z "$(git status --porcelain)" ]] ||
    die "Commit or remove local changes before continuing (git status)."
}

read_version() {
  local value
  value="$(awk '/^version:[[:space:]]*/ {print $2; exit}' pubspec.yaml)"
  if [[ ! "$value" =~ ^([0-9]+\.[0-9]+\.[0-9]+)\+([1-9][0-9]*)$ ]]; then
    die "Expected a stable version such as 1.0.0+1 in pubspec.yaml."
  fi
  VERSION="${BASH_REMATCH[1]}"
  BUILD_NUMBER="${BASH_REMATCH[2]}"
  TAG="v$VERSION"
  COMMIT="$(git rev-parse HEAD)"
}

require_build_checkout() {
  require_clean_tree
  [[ "$(git rev-parse HEAD)" == "$COMMIT" ]] ||
    die "HEAD changed during the build. Rebuild from the intended commit."
}

build_info() {
  printf 'version=%s\nbuild=%s\ncommit=%s\n' "$VERSION" "$BUILD_NUMBER" "$COMMIT"
}

require_release_checkout() {
  local remote
  require_command git
  require_command gh
  require_clean_tree
  [[ "$(git symbolic-ref --quiet --short HEAD)" == main ]] ||
    die "Publish releases from the main branch."

  # GitHub repository names are case-insensitive.
  remote="$(git remote get-url origin | tr '[:upper:]' '[:lower:]')"
  case "$remote" in
    https://github.com/"$REPO"|https://github.com/"$REPO".git|\
    git@github.com:"$REPO"|git@github.com:"$REPO".git|\
    ssh://git@github.com/"$REPO"|ssh://git@github.com/"$REPO".git) ;;
    *) die "origin must point to github.com/$REPO." ;;
  esac

  gh auth status --hostname github.com
}

check_release_available() {
  if gh release view "$TAG" --repo "$REPO" >/dev/null 2>&1; then
    die "Release $TAG already exists. Do not overwrite it; bump the version for a new release."
  fi
}