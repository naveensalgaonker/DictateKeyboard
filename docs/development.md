# Development

- Logic goes in `scripts/` (bash, `set -euo pipefail`), the workflow only wires it together. LF line endings.
- Pin actions to a commit with the version in a comment.
- There are no unit tests. Check with [actionlint](https://github.com/rhysd/actionlint) and `bash -n scripts/*.sh`, run
  `decide.sh` locally (read-only; its environment variables are listed at its top), then start the workflow with
  `gh workflow run build.yml -f force=true`.

**Change the frequency:** the `cron` line in `build.yml` (UTC). **Change what is skipped:** `IGNORED` in `decide.sh`.
**Change how many releases are kept:** `KEEP` in `publish.sh`.

## Gotchas

- Upstream does not commit two native libraries. The Gradle build stops without them, hence the two library steps.
- `build-android.sh` works on Linux only.
- A release's `createdAt` is the date of the tagged commit, the same for all releases here. Sort by `publishedAt`.
- Schedules run only from the default branch and are off in a new fork until Actions is enabled.
