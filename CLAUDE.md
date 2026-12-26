# DictateKeyboard auto-builder

Builds upstream DevEmperor/DictateKeyboard on GitHub Actions and releases a signed APK. Read `docs/README.md` first and
keep `docs/` current (at least a dated entry in `docs/status.md`) with every change.

- `automation` (default branch, this one) holds only the workflow, scripts and docs. `main` is an untouched mirror of
  upstream: never commit to it.
- Never commit, print or replace the signing key: a new key means the app must be uninstalled to update.
- The `build` job runs upstream's code, so it must never get secrets or write permission.
