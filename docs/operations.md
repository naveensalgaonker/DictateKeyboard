# Operations

**Update the phone:** open the latest release and install the APK, or let Obtainium notify you. All builds of one
upstream version show the same version number, so Obtainium should track the release, not the app version (turn off
version detection for this app if it reports wrong updates).

**Build now:** Actions → Build and release → Run workflow. Tick *force* to rebuild an unchanged version.

**Logs:** the Actions tab. GitHub emails the owner when a run fails.

| Symptom | Cause | Fix |
|---|---|---|
| Android: "App not installed" / conflicts with existing package | Same app ID with another signature | Back up in the app, uninstall the old one, install, restore |
| Warning "main was not synced" | Upstream changed a workflow file | Press *Sync fork* on `main`. Builds are unaffected |
| Build fails repeatedly | Upstream's newest commit is broken or its build changed | Read the log; run the workflow by hand once upstream has fixed it, or wait for Monday |
| Secret KEYSTORE_BASE64 is missing | Secrets not set | [setup.md](setup.md) step 3 |
| No run on a Monday | Schedule paused | Enable the workflow in the Actions tab |

**Going back:** Install an older release. If its version number is lower, Android requires uninstalling first.

**Backup:** the signing key and its password. GitHub secrets cannot be read back. If both copies are lost, a new key
works only after uninstalling the app.
The owner's copy is in `C:\0. Projects\Data\DictateKeyboard` (key, password file, README).

**"1 commit ahead, many behind" on GitHub** is normal for `automation`: it shares no history with the app. Do not press
*Sync fork* or *Update branch* there; `main` is the branch that follows upstream.
