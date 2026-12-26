# Design

**Problem.** Upstream publishes source only, so each update meant pulling, building on a laptop and copying the APK.

**Goals.** Automatic sync, build and release of upstream app changes, once a week; updates install over each other; no
maintenance when upstream changes. **Non-goals.** Changing the app, publishing to a store, the Wear OS app.

**Constraints.** GitHub cannot run a workflow here when somebody else's repository is pushed to. Android only updates an
app when the signature is the same. A fork of a public repository is always public.

## Decisions

| Decision | Why | Rejected |
|---|---|---|
| Check every Monday at 07:00 India time (01:30 UTC) | Owner's choice (2026-12-26): one update a week is enough. A schedule is the only trigger available | Every 3 hours (first draft): more builds than wanted |
| Separate default branch `automation`, `main` a pure mirror | Syncing can never conflict; schedules only run from the default branch, so upstream's own workflow stays inactive | Workflow file inside `main`: diverges from upstream |
| The build checks out upstream directly, syncing `main` is best effort | GitHub's workflow token may not push commits that change workflow files, so the sync can fail | Personal access token: a broad credential to store and renew |
| Default variant `beta` ("Dictate Beta", `net.devemperor.dictate.beta`) | Optimised like the release and installs beside the Play Store version | `release` has the Play Store app's ID with another signature, so that app must be uninstalled first. Available with `BUILD_VARIANT=release`. `debug` is slow |
| Build latest `main`, not upstream version tags | Owner wants all changes, released or not | Tags: more stable, but fewer updates |
| Skip commits touching only docs, website images, `cloud/`, `.github/` | They do not change the APK | Building everything |
| Sign in a separate job | Upstream's build code never sees the key | Signing in Gradle |
| arm64 only | Less than the full three-CPU APK; on-device translation is arm64 only | Universal APK |
| Keep upstream's version name and code | The app shows its changelog once per version name and links to it | A unique version per build |
| Keep 10 releases | Allows going back without piling up files | Keeping all |
