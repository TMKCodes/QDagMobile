# Answers for the store forms

Checked against the stores' own help pages on 31 December 2026. The answers describe version 1.0.0 with
the built-in node at hoosat.fi and the explorer at explorer.hoosat.fi, whose logs are kept for at most one
year. Go through them again when the app, those servers or the forms change.

- Privacy policy: https://explorer.hoosat.fi/privacy/mobile-wallet
- Terms of use: https://explorer.hoosat.fi/terms
- Contact: toni.lukkaroinen@hoosat.fi

## Before you start

- **Account:** Apple accepts wallets only from developers enrolled as an organization. Google lists
  cryptocurrency software wallets among the services for organization accounts, which need a D-U-N-S number.
- **Name:** the privacy policy and terms name Toni Lukkaroinen as responsible. If a company publishes the app,
  change them first, so that they name the same publisher as the store.

## Google Play: Financial features declaration

Play Console > App content > Financial features > Start.

| Question | Answer |
| --- | --- |
| Financial features | Select **Cryptocurrency wallet** only |
| Cryptocurrency exchange, Mobile payments and digital wallets, Money transfer, Trading | Leave empty. The app cannot buy, sell or exchange, and moves no ordinary money |
| Each country on the list that follows | Select **I confirm that my app is a non-custodial software wallet.** |
| License or registration (MiCA, FinCEN, FCA and others) | None. Do not enter one |
| The option about not offering purchase, *holding* or exchange | Leave empty. It also needs geo-restriction, which the app does not have |
| The option about a legal exemption | Leave empty. It needs a legal opinion or a letter from the authority |

If a country's form does not offer the non-custodial option, remove that country from distribution. Google
does not check the local law for you, also not in countries that are missing from its list.

**Why the app is non-custodial**, if a reviewer asks:

> QuantumDAG Mobile is a non-custodial software wallet. The recovery phrase and private keys are created and
> stored on the user's device and never sent to us or anyone else. Transactions are signed on the device. We
> cannot access, move, freeze or restore a user's coins, and there are no user accounts. The app has no
> purchase, sale, exchange, staking or lending. Network fees go to miners, not to us. The source code is
> public: https://github.com/TMKCodes/QDagMobile

## Google Play: Data safety

| Question | Answer |
| --- | --- |
| Does the app collect or share user data? | **Yes** |
| Is all of it encrypted in transit? | **No.** The connection to the built-in node is not encrypted |
| Can users ask for deletion? | **Yes**, by email |
| Account creation | The app has no accounts |

| Data type | What it is here | Collected | Shared | Ephemeral | Required | Purpose |
| --- | --- | --- | --- | --- | --- | --- |
| Financial info > Purchase history | Addresses and transactions, which can end up in the logs | Yes | No | No | Yes | App functionality |
| Device or other IDs | IP address in the logs | Yes | No | No | Yes | App functionality; Fraud prevention, security, and compliance |

Leave every other type empty. Location is not derived from the IP address. Contacts, notes and pictures stay on
the device. A transaction goes to the public network, and an address to a node or explorer that the user has
chosen, only because the user does so. Google does not count that as sharing.

**Fix first:** encrypt the connection to the node. "No" above is shown to everyone in the store, and Google's
user data policy expects personal and financial data to be sent encrypted, so the app may be refused.

## Google Play: other declarations

| Form | Answer |
| --- | --- |
| Ads | No |
| Target age | 18 and over |
| App access | Everything is available without a login. Reviewers can create a wallet; it starts on the test network |

## App Store: privacy

| Question | Answer |
| --- | --- |
| Do you collect data? | **Yes** |
| Financial Info > Other Financial Info (addresses and transactions) | App Functionality. Linked to the user: **Yes**. Tracking: **No** |
| Diagnostics > Other Diagnostic Data (IP address in the logs) | App Functionality. Linked to the user: **Yes**. Tracking: **No** |

"Linked" is yes because the logs can hold the IP address next to the wallet's address, and Apple counts all
personal data as linked.

**Fix first:** `ios/Runner/PrivacyInfo.xcprivacy` says something else. It lists photos and a device ID, not
linked. Photos never leave the phone. Make it list the two types above.

## App Store: encryption

| Question | Answer |
| --- | --- |
| Does the app use encryption? | **Yes** |
| Which kind? | Standard algorithms, in addition to those of Apple's operating system |

The app encrypts wallets with its own copy of AES, not Apple's. According to Apple, an app like that needs a
French encryption declaration if it is available in France. Leave France out until you have one.

**Check first:** `ITSAppUsesNonExemptEncryption` in `ios/Runner/Info.plist` is `false`, which skips these
questions. Apple allows that only for exempt encryption. Ask Apple Developer Support, or set it to `true`.

## App Store: note to the reviewer

> QuantumDAG Mobile is a non-custodial wallet (guideline 3.1.5). Keys never leave the device. There is no
> exchange, purchase, mining, account or login. To try it, create a new wallet. The app starts on the test
> network, whose coins have no value.

## Sources

- [Google: Cryptocurrency exchanges and software wallets](https://support.google.com/googleplay/android-developer/answer/16329703?hl=en)
- [Google: Financial features declaration](https://support.google.com/googleplay/android-developer/answer/13849271?hl=en)
- [Google: Data safety](https://support.google.com/googleplay/android-developer/answer/10787469?hl=en)
- [Apple: App privacy details](https://developer.apple.com/app-store/app-privacy-details/)
- [Apple: Export compliance](https://developer.apple.com/help/app-store-connect/reference/app-information/export-compliance-documentation-for-encryption/)
- [Apple: Review guidelines](https://developer.apple.com/app-store/review/guidelines/)
