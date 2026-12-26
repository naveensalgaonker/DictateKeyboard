# Setup from nothing

Needs: a GitHub account, GitHub CLI (`gh`, signed in with the `repo` and `workflow` scopes), Git, a JDK for `keytool`
(21 was used). Commands are PowerShell, run in this folder. `<you>` is your GitHub user name.

1. Fork and enable Actions:
   ```powershell
   gh repo fork DevEmperor/DictateKeyboard --clone=false --default-branch-only
   gh api -X PUT repos/<you>/DictateKeyboard/actions/permissions -F enabled=true -f allowed_actions=all
   ```
2. Create the signing key **outside** the repository, with a long random password, and back up both:
   ```powershell
   keytool -genkeypair -keystore <folder>\dictate-signing.p12 -storetype PKCS12 -alias dictate -keyalg RSA -keysize 4096 -validity 20000 -dname "CN=Dictate personal build"
   ```
3. Store it as secrets (the second command asks for the password):
   ```powershell
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("<folder>\dictate-signing.p12")) | gh secret set KEYSTORE_BASE64 -R <you>/DictateKeyboard
   gh secret set KEYSTORE_PASSWORD -R <you>/DictateKeyboard
   ```
4. Push this folder as branch `automation` and make it the default:
   ```powershell
   git push -u origin automation
   gh repo edit <you>/DictateKeyboard --default-branch automation
   ```
5. Start the first build, then install from Releases:
   ```powershell
   gh workflow run build.yml -R <you>/DictateKeyboard
   ```

Optional: `gh variable set BUILD_VARIANT -b release -R <you>/DictateKeyboard` to build the app under its normal ID.
Uninstall the Play Store version first in that case (back up its settings in the app).

Phone: allow the browser (or Obtainium) to install unknown apps when Android asks, then enable the keyboard in the app.
