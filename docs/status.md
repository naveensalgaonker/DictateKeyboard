# Status

**2026-12-26:** workflow, scripts and docs written; actionlint clean; `decide.sh` checked against upstream. Not yet
pushed, no build has run yet.

**2026-12-26:** schedule changed from every 3 hours to Mondays 07:00 India time (01:30 UTC).

## Known limitations

| Issue | Impact | Idea |
|---|---|---|
| Weekly check | A change waits up to a week; GitHub may start a scheduled run late | Start the workflow by hand when needed |
| Builds unreleased code | A build may contain bugs upstream has not found yet | Build version tags instead |
| A failed build is not retried until next Monday | A temporary error can cost a week | Start the workflow by hand after a failure email |
| Play purchases (Dictate Cloud credits) | Not expected to work in an app not installed from Play; not tested | Use own API keys or on-device models |

## Next steps

Create the fork, add the key, run the first build, install it on the phone.
