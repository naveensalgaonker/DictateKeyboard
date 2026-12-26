# Status

**Now (2026-12-26):** live at https://github.com/naveensalgaonker/DictateKeyboard. Next automatic run: Monday 07:00 India
time. Latest release: `v6.5.1-20261226.0822-0ddcf50ec1` (70 MB). Nothing in progress.

## History

- **2026-12-26:** workflow, scripts and docs written; schedule changed from every 3 hours to Mondays 07:00 India time
  (01:30 UTC). Fork created, signing key created (certificate SHA-256 starts `68344b62`), secrets set, `automation` made
  the default branch.
- **2026-12-26:** first build succeeded in about 13.5 minutes, 12.7 of them in the `build` job with no caches. Released
  APK checked: signature matches the key, package `net.devemperor.dictate.beta`, arm64 only, all native libraries
  present. A repeated check correctly reports "Already released". The scheduled trigger and installing on a phone are
  not yet confirmed.

## Known limitations

| Issue | Impact | Idea |
|---|---|---|
| Weekly check | A change waits up to a week; GitHub may start a scheduled run late | Start the workflow by hand when needed |
| Builds unreleased code | A build may contain bugs upstream has not found yet | Build version tags instead |
| A failed build is not retried until next Monday | A temporary error can cost a week | Start the workflow by hand after a failure email |
| Play purchases (Dictate Cloud credits) | Not expected to work in an app not installed from Play; not tested | Use own API keys or on-device models |

## Next steps

Install on the phone; confirm the first scheduled run; keep a second copy of the signing key off the laptop.
