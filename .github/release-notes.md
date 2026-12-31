## For Android phones

| File | For |
| --- | --- |
| `quantumdag-mobile-{version}-android-arm64-v8a.apk` | Almost all phones. Try this one first |
| `quantumdag-mobile-{version}-android-armeabi-v7a.apk` | Old or very cheap phones, if the first one does not install |
| `quantumdag-mobile-{version}-android-x86_64.apk` | Emulators and some Chromebooks |

Open the file on the phone. Android asks you to allow installing apps from this source.

## For computers

| File | For |
| --- | --- |
| `quantumdag-mobile-{version}-windows-x64.zip` | Windows 10 and 11 |
| `quantumdag-mobile-{version}-macos.zip` | macOS 12 and newer, Intel and Apple silicon |
| `quantumdag-mobile-{version}-linux-x64.tar.gz`, `quantumdag-mobile-{version}-linux-arm64.tar.gz` | Linux, such as Ubuntu 22.04 and newer |

Unpack the whole file first and keep the folder together. **Write down your recovery phrase**: it is the only way to get a wallet back.

- **Windows:** open `quantumdag_mobile.exe`. If Windows says it protected your PC, choose **More info**, then **Run anyway**.
- **macOS:** move `quantumdag_mobile` to Applications and open it. When macOS refuses, open **System Settings > Privacy & Security** and choose **Open Anyway**. After an update, macOS may ask for your password to let the app read its keys.
- **Linux:** open `quantumdag_mobile`, or run `install.sh` once to put it in your menu. It needs GTK 3 and a password store such as GNOME Keyring.

These warnings appear because the files are not signed with a paid certificate. You can check them as described below.

## Check a download

`SHA256SUMS.txt` lists the checksums. With the [GitHub CLI](https://cli.github.com) you can also check that GitHub built a file from this source code:

    gh attestation verify <file> --repo {repo}
