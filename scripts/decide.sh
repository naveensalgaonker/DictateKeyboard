#!/usr/bin/env bash
# Decides whether upstream has app changes that no release here contains yet.
# Env: GH_TOKEN, GITHUB_REPOSITORY, GITHUB_OUTPUT, UPSTREAM, UPSTREAM_BRANCH, FORCE
set -euo pipefail

# Changes only to these never reach the APK.
IGNORED='^(docs|img|cloud|\.github)/|^[^/]+\.md$'

sha="$(gh api "repos/$UPSTREAM/commits/$UPSTREAM_BRANCH" --jq .sha)"
# Our tags end in the first 10 characters of the upstream commit: v6.5.1-20261226.0135-abcdef0123
previous="$(gh release list -R "$GITHUB_REPOSITORY" --limit 50 --json tagName,publishedAt --jq '
  [.[] | select(.tagName | test("-[0-9]{8}\\.[0-9]{4}-[0-9a-f]{10}$"))]
  | sort_by(.publishedAt) | last | .tagName // "" | split("-") | last // ""')"

build=true
if [ "${FORCE:-}" = true ]; then
  echo "Forced."
elif [ -z "$previous" ]; then
  echo "No release yet."
elif [ "${sha:0:10}" = "$previous" ]; then
  echo "Already released: $sha"
  build=false
elif files="$(gh api "repos/$UPSTREAM/compare/$previous...$sha" --jq '.files[] | .filename, (.previous_filename // empty)')"; then
  # The API lists 300 files at most; a list that long always contains something worth building.
  if [ "$(grep -c . <<< "$files" || true)" -lt 300 ] && ! grep -qvE "$IGNORED" <<< "$files"; then
    echo "Only documentation or server files changed since $previous."
    build=false
  fi
else
  echo "Cannot compare with $previous (history rewritten?), building."
fi

echo "build=$build sha=$sha previous=$previous"
printf 'build=%s\nsha=%s\nprevious=%s\n' "$build" "$sha" "$previous" >> "$GITHUB_OUTPUT"
