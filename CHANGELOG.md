# Changelog

## Unreleased

- The welcome screen and the settings menu link to the privacy policy.
- The settings menu lists the software in the app with its licenses.
- Android: the app no longer asks for NFC access, and no longer reads payment links from NFC tags. Links opened from other apps still work.
- iPhone: the photo access question says that the app reads a QR code from a picture you pick.

## 1.0.0 - QuantumDAG Mobile

- First version for QuantumDAG, based on Hoosat Mobile 1.1.0.
- Wallets receive to quantum-safe ML-DSA-87 addresses, and Schnorr addresses are used only when picked. The node must run a version that knows ML-DSA-87.
- Addresses with the smaller ML-DSA-65 and ML-DSA-44 signatures are available too, also in multisig wallets.
- Multisig wallets receive to ML-DSA addresses once every cosigner's quantum-safe keys are imported.
- The change of ML-DSA coins goes to an address of the highest ML-DSA level among them, and merging coins never moves one to a weaker address.
- ML-DSA multisig wallets can have up to 11 cosigners and require all of them to sign.
- Sending from an ML-DSA multisig wallet pays at least the fee nodes require for its size.
- The transaction history comes from the node, or from an explorer website. Testnet uses explorer.hoosat.fi unless another one is set.
- Imported wallets search for used addresses on every network, not only on mainnet.
- A node can be chosen or added before the first wallet is created.
- Pasted and scanned addresses are accepted with spaces or line breaks around them.
- The recovery phrase cannot be captured in screenshots or screen recordings on Android.
- Merging many coins signs faster, and no longer picks coins that a transaction just used.
- Coin and balance updates that fail or come too close together are made later instead of being skipped.
- The transaction history loads from explorers that send numbers as numbers, such as explorer.hoosat.fi.
- A node without peers, such as the only node of a test network, is no longer shown as still syncing.
- The app uses far less mobile data: it no longer downloads every new block, only changes to its own coins.
- Importing a wallet continues when the app goes to the background.
- The app also builds for Windows, macOS, Linux and the web, where it fills the whole window.
- The web version reaches a node through a small bridge, which also serves the app. See docs/WEB.md.
- Removed fiat prices, buying, donations and the Hoosat website login, which QuantumDAG has no services for.

## 1.1.0 - Hoosat Mobile

- Multisig wallets: create one from your recovery phrase and your cosigners' keys, sign transactions together, and exchange ML-DSA-44 keys in htnwallet's key file format.
- Sending no longer gets stuck on "Sending Transaction" after the transaction went through.
- Wallets with tens of thousands of coins open and update much faster.
- The transaction history keeps working when the explorer is slow or behind, and shows a sent transaction at once.
- A bar on the home screen shows whenever the node or the explorer is unreachable or behind, and a notice shows when loading the history or coins fails.
- Typing a recovery phrase is faster, and the phrase is no longer passed to the phone's autofill service.

## 1.0.10 - Hoosat Mobile

- Target Android 16 (API 36) so Google Play accepts a new release.
- Build with Android Gradle Plugin 9.1, Gradle 9.3.1, and NDK r28 for 16 KB page size support.
- Drop broad storage access. Gallery QR import uses the system photo picker.
- Bring over compatible Kaspium wallet improvements: sign a message, choose UTXOs when sending, require authentication before security settings, and keep balance and transaction refresh from failing when the node blips.

## 1.0.2 - Hoosat Mobile

- Change rest of the Kaspa references.

## 1.0.1 - Hoosat Mobile

- Fix Privacy Policy to match Google requirements.

## 1.0.0 - Hoosat Mobile

- First Play store release.
