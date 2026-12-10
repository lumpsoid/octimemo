#!/usr/bin/env bash
# Prints Markdown release notes for TAG: the user-facing Conventional Commits
# (feat, fix, perf, and anything breaking) since the previous version tag.
# Usage: release_notes.sh v0.6.0
set -euo pipefail

tag=${1:?usage: release_notes.sh <tag>}
prev=$(git describe --tags --abbrev=0 --match 'v[0-9]*' "$tag^" 2>/dev/null || true)
range=${prev:+$prev..}$tag

section() { # title, grep -E pattern on the subject
  local lines
  lines=$(git log --no-merges --format='%s' "$range" | grep -E "$2" |
    sed -E 's/^[a-z]+(\(([^)]*)\))?!?: /- **\2** /; s/\*\*\*\* //' || true)
  [[ -n $lines ]] && printf '### %s\n\n%s\n\n' "$1" "$lines"
  return 0
}

section 'Breaking changes' '^[a-z]+(\([^)]*\))?!: '
section 'Features' '^feat(\([^)]*\))?: '
section 'Fixes' '^fix(\([^)]*\))?: '
section 'Performance' '^perf(\([^)]*\))?: '

if [[ -n $prev ]]; then
  echo "**Full changelog:** https://github.com/${GITHUB_REPOSITORY:-lumpsoid/octimemo}/compare/$prev...$tag"
fi
