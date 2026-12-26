# Documentation

| File | Read it for |
|---|---|
| [design.md](design.md) | Goals, rules, decisions and rejected alternatives |
| [architecture.md](architecture.md) | Branches, jobs, scripts, data flow, security |
| [setup.md](setup.md) | Creating the whole thing from nothing |
| [development.md](development.md) | Changing and testing it, gotchas |
| [operations.md](operations.md) | Daily use, troubleshooting, key backup |
| [status.md](status.md) | Current state, history, known limitations |

## Overview

DevEmperor/DictateKeyboard is an Android dictation keyboard whose GitHub releases contain no APK. This project is a
fork that removes the manual pull, build and copy-to-phone work: a scheduled GitHub Actions workflow watches upstream's
`main` branch and publishes a signed, installable APK as a GitHub release whenever the app code changes.

It is for the repository owner's own phone. It runs entirely on GitHub; no computer needs to be on. The code is on the
`automation` branch, the upstream mirror on `main`, the APKs under Releases, the signing key in repository secrets with
a backup outside the repository. Current state: see [status.md](status.md).
