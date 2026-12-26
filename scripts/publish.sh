#!/usr/bin/env bash
# Publishes a signed APK as a release and removes the oldest releases of this workflow.
# Usage: publish.sh <signed.apk>    Env: GH_TOKEN, GITHUB_REPOSITORY, ANDROID_HOME, UPSTREAM, SHA, PREVIOUS
set -euo pipefail

KEEP=10
tools="$(ls -d "$ANDROID_HOME"/build-tools/*/ | sort -V | tail -1)"

badging="$("${tools}aapt2" dump badging "$1")"
version="$(sed -nE "s/^package:.* versionName='([^']*)'.*/\1/p" <<< "$badging")"
package="$(sed -nE "s/^package: name='([^']*)'.*/\1/p" <<< "$badging")"
[ -n "$version" ] && [ -n "$package" ]

# Build time, not commit time: tags stay in order and a forced rebuild gets its own.
stamp="$(date -u +%Y%m%d.%H%M)"
tag="v$version-$stamp-${SHA:0:10}"
apk="DictateKeyboard-$version-$stamp.apk"
mv "$1" "$apk"

{
  echo "Built from [\`${SHA:0:10}\`](https://github.com/$UPSTREAM/commit/$SHA) of [$UPSTREAM](https://github.com/$UPSTREAM). Unofficial personal build, package \`$package\`, arm64."
  if [ -n "$PREVIOUS" ] && [ "${SHA:0:10}" != "$PREVIOUS" ]; then
    echo
    echo "### Changes since the last build"
    gh api "repos/$UPSTREAM/compare/$PREVIOUS...$SHA" \
      --jq '.commits | reverse | .[:100][] | "- " + (.commit.message | split("\n")[0])' ||
      echo "Not available (upstream rewrote its history)."
  fi
} > notes.md

gh release create "$tag" "$apk" -R "$GITHUB_REPOSITORY" --latest \
  --title "Dictate $version ($stamp)" --notes-file notes.md

gh release list -R "$GITHUB_REPOSITORY" --limit 100 --json tagName,publishedAt --jq '
  [.[] | select(.tagName | test("-[0-9]{8}\\.[0-9]{4}-[0-9a-f]{10}$"))]
  | sort_by(.publishedAt) | reverse | .['"$KEEP"':][] | .tagName' |
  while read -r old; do
    gh release delete "$old" -R "$GITHUB_REPOSITORY" --cleanup-tag --yes || echo "::warning::Could not delete $old"
  done
