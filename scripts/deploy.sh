#!/usr/bin/env bash

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_common.sh"

[[ $# -le 1 ]] || die "Usage: scripts/deploy.sh [release-notes.md]"
if [[ $# -eq 1 ]]; then
  [[ -s "$1" ]] || die "Release notes file is missing or empty: $1"
fi

require_release_checkout
read_version
check_release_available

"$ROOT/scripts/build.sh"
"$ROOT/scripts/release.sh" "$@"
