# Architecture

```
DevEmperor/DictateKeyboard (main)
   |  Mondays 07:00 India time
   v
check ----> main branch here (mirror)
   | app changed?
   v
build (no secrets) --unsigned APK--> release (signing key) --> GitHub release --> phone
```

## Files (`automation` branch)

| File | Role |
|---|---|
| `.github/workflows/build.yml` | The workflow, three jobs |
| `scripts/decide.sh` | Compares upstream's newest commit with the last release; outputs `build`, `sha`, `previous` |
| `scripts/sign.sh` | Removes x86_64 and 32-bit ARM libraries, aligns, signs, verifies |
| `scripts/publish.sh` | Creates the release with a change list; deletes releases beyond the newest 10 |

## Jobs

1. **check**: re-enables the workflow through the API (GitHub pauses schedules in public repositories after 60 days
   without activity), syncs `main` with the merge-upstream API, runs `decide.sh`.
2. **build**: checks out the upstream commit into `src/`, installs the NDK, CMake and build tools pinned in upstream's
   `gradle/tools.versions.toml`, builds `libdictate_bergamot.so` (cached until its sources change), fetches the
   sherpa-onnx libraries (checksummed by upstream's script), runs `assembleBeta` or `assembleRelease`.
3. **release**: downloads the unsigned APK, signs and publishes it.

## State

There is no database. The release tags are the state: `v<version>-<YYYYMMDD.HHMM UTC>-<first 10 characters of the
upstream commit>`. The newest such tag says what was built last.

## Configuration

| Name | Kind | Meaning |
|---|---|---|
| `KEYSTORE_BASE64` | secret | PKCS12 signing key, alias `dictate`, base64 |
| `KEYSTORE_PASSWORD` | secret | Its password |
| `BUILD_VARIANT` | variable, optional | `beta` (default) or `release` |

## Security

Upstream's code runs only in `build`, with a read-only token and no secrets. Third-party actions are GitHub's own,
pinned to commits. Installing these APKs means trusting upstream's newest unreleased code.
