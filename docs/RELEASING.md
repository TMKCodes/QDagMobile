# Make a release

GitHub builds the files when a version tag appears, and puts them in the release of
that tag. There are two ways:

- **Make the release on GitHub.** It keeps your title and text, and gets the files and
  the instructions for installing them. It is public at once, and has no files until
  the build is done.
- **Push only the tag.** GitHub then makes a draft that only maintainers can see, so
  you can try the files before publishing it.

| System | Result |
| --- | --- |
| Android | An APK each for `arm64-v8a`, `armeabi-v7a` and `x86_64` |
| Linux | `x64` and `arm64` |
| macOS | One app for Intel and Apple silicon |
| Windows | `x64` |
| Web | Only at the bottom of the finished run, not in the release |
| iOS | Only tries whether it builds |

GitHub starts each computer version once and checks that it makes its database, and
opens the web version in Chrome. It also checks the wallet's keys, addresses and
signatures as JavaScript, which is what the web version runs.

The web version stays out of releases because it needs a server. [WEB.md](WEB.md)
explains how to run it.

The Windows and macOS apps are not signed with a paid certificate, so both systems
warn before the first start. The release notes tell people what to do.

## Once: give GitHub the signing key

Android installs an update only if it is signed with the same key as before.

- **If you lose the key, nobody can update.** Everyone has to remove the app and
  restore their wallets from the recovery phrase.
- **Whoever gets the key can make fake updates** that phones accept.

If you do not have a key yet, make one on your own computer, outside the project
folder. `keytool` comes with Java. It asks for a new password. Use a long one from a
password manager.

    keytool -genkeypair -keystore qdag-release.jks -storetype PKCS12 -alias qdag -keyalg RSA -keysize 4096 -validity 20000 -dname "CN=QuantumDAG Mobile"

Keep a copy of the file and the password in two safe places. Then give both to
GitHub, which stores them encrypted. In PowerShell, in the folder with the key, and
with your own repository instead of `OWNER/REPO`:

    [Convert]::ToBase64String([IO.File]::ReadAllBytes("$PWD\qdag-release.jks")) | gh secret set QDAG_KEYSTORE --repo OWNER/REPO
    gh secret set QDAG_KEYSTORE_PASSWORD --repo OWNER/REPO

The second command asks for the password. The key and the file must have the same
one. If the key's alias is not `qdag`, also set `QDAG_KEY_ALIAS`.

Anyone who can push to the repository can use these secrets in a workflow, so be
careful about whom you let in.

An app from Google Play is signed by Google with another key, so it cannot be updated
with these files, nor the other way round.

## Each time

1. In `pubspec.yaml`, raise both parts of the version, for example from `1.0.0+1`
   to `1.0.1+2`. Android refuses an update unless the number after `+` has grown.
2. Run `flutter test` on your own computer, with the node's source in `../QuantumDAG`.
   GitHub does not have it and skips those tests. Then commit and push to `main`.
3. Tag it with the same version and push the tag:

       git tag v1.0.1
       git push origin v1.0.1

4. Wait for **Release** to finish on the repository's Actions page.
5. Open the draft on the Releases page, try the files, write what changed at the top
   of the text and publish it.

If the build fails, no files were added. Fix it on `main` and move the tag with
`git tag -f v1.0.1` and `git push -f origin v1.0.1`. Never move the tag of a release
that people can already download. Make a new version instead.

## Try it without releasing

On the Actions page, open **Release** and press **Run workflow**. The files appear at
the bottom of the finished run. Without the signing key, the Android app is signed
with a temporary one and is good only for testing.

## Update the tools

`.github/workflows/release.yml` names an exact version and commit of Flutter and of
each GitHub action. Change both together.
