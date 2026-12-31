// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get account => 'Account';

  @override
  String get accounts => 'Accounts';

  @override
  String get ackBackedUp =>
      'Weet je zeker dat je een back-up hebt gemaakt van jouw Secret Phrase?';

  @override
  String get add => 'Toevoegen';

  @override
  String get addAccount => 'Account toevoegen';

  @override
  String get addContact => 'Contact toevoegen';

  @override
  String get addNode => 'Node toevoegen';

  @override
  String get addNodeFailed => 'QuantumDAG node toevoegen mislukt';

  @override
  String addNodeFailedMessage(String error) {
    return 'Mislukt: $error';
  }

  @override
  String get addNodeSuccess => 'Node Succesvol Toegevoegd';

  @override
  String get addingNodeMessage => 'Wacht even terwijl de node wordt verbonden';

  @override
  String get addingNodeTitle => 'Node wordt toegevoegd';

  @override
  String get address => 'Adres';

  @override
  String get addressCopied => 'Adres gekopieerd';

  @override
  String get addressCopiedFailed => 'Adres kopiëren is mislukt';

  @override
  String get addressHint => 'Voer adres in';

  @override
  String get addressMising => 'Voer a.u.b. een adres in';

  @override
  String get addressShare => 'Deel adres';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Geavanceerd';

  @override
  String get amount => 'Hoeveelheid';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Hoeveelheid $amount $coin';
  }

  @override
  String get amountMissing => 'Voer a.u.b. een hoeveelheid in';

  @override
  String get amountZero => 'Hoeveelheid kan geen nul zijn';

  @override
  String get areYouSure => 'Weet je het zeker?';

  @override
  String get authBiometricMessage => 'Verificatie om wallet toe te voegen';

  @override
  String get authMethod => 'Verificatiemethode';

  @override
  String get authPinMessage => 'Vul pincode in om wallet toe te voegen';

  @override
  String get autoLockHeader => 'Automatisch vergrendelen';

  @override
  String get available => 'Beschikbaar';

  @override
  String get backupConfirmButton => 'Ik heb er een back-up van gemaakt';

  @override
  String get backupSecretPhrase => 'Backup Secret Phrase';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biometrie';

  @override
  String get blockExplorer => 'Blok verkenner';

  @override
  String get cancel => 'Annuleer';

  @override
  String get change => 'Verander';

  @override
  String get changeAddress => 'Verander adres';

  @override
  String get changeAddressCopied => 'Verander adres gekopiëerd';

  @override
  String get changeIndex => 'Verander Index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Verander $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Controleer aub camera toestemming';

  @override
  String get clipboardEmpty => 'Klembord is leeg';

  @override
  String get close => 'Sluiten';

  @override
  String get confirm => 'Bevestig';

  @override
  String get confirmPasswordHint => 'Bevestig het wachtwoord';

  @override
  String confirmations(String confirmations) {
    return '$confirmations bevestigingen';
  }

  @override
  String get confirmed => 'bevestigd';

  @override
  String get confirming => 'bevestigen';

  @override
  String contactAdded(String contactName) {
    return '$contactName is toegevoegd aan contacten';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adres gekopieerd';
  }

  @override
  String get contactExists => 'Contact bestaat al';

  @override
  String get contactHeader => 'Contact';

  @override
  String get contactInvalid => 'Ongeldige contact naam';

  @override
  String get contactNameHint => 'Voer naam in @';

  @override
  String get contactNameMissing => 'Kies een naam voor dit contact';

  @override
  String contactRemoved(String contactName) {
    return '$contactName is verwijderd uit contacten!';
  }

  @override
  String get contactsHeader => 'Contacten';

  @override
  String get contactsImportErr => 'Contacten importeren mislukt';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts contacten succesvol geïmporteerd';
  }

  @override
  String get copied => 'Gekopieerd';

  @override
  String get copy => 'Kopiëren';

  @override
  String get copyAddress => 'Kopieer adres';

  @override
  String get copyErrorButton => 'Kopieer fout';

  @override
  String get createAPasswordHeader => 'Creëer een wachtwoord.';

  @override
  String get createPasswordFirstParagraph =>
      'Je kan een wachtwoord maken om extra beveiliging aan jouw wallet toe te voegen.';

  @override
  String get createPasswordHint => 'Creëer een wachtwoord';

  @override
  String get createPasswordSecondParagraph =>
      'Wachtwoord is optioneel en jouw wallet wordt in ieder geval met je pincode of biometrisch beveiligd.';

  @override
  String get createPasswordSheetHeader => 'Creëer';

  @override
  String get currency => 'Valuta';

  @override
  String get defaultAccountName => 'Adres 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Ontvang $addressIndex';
  }

  @override
  String get defaultWalletName => 'Mijn wallet';

  @override
  String get disablePasswordSheetHeader => 'Uitschakelen';

  @override
  String get disablePasswordSuccess => 'Wachtwoord is uitgeschakeld';

  @override
  String get disableWalletPassword => 'Wachtwoord van je wallet uitschakelen';

  @override
  String get doContinue => 'Doorgaan';

  @override
  String get dontShowAgain => 'Niet meer laten zien';

  @override
  String get emptyCardIntroUtxos =>
      'Dit is de UTXOs tab. Alle UTXOs in je wallet zullen hier te zien zijn';

  @override
  String get emptyResult => 'Leeg resultaat';

  @override
  String get emptyWalletName => 'Naam wallet kan niet leeg zijn';

  @override
  String get encryptionFailedError =>
      'Kan geen wachtwoord voor je wallet instellen';

  @override
  String get enterAddress => 'Vul adres in';

  @override
  String get enterAmount => 'Vul bedrag in';

  @override
  String get enterNote => 'Notitie invoeren';

  @override
  String get enterPasswordHint => 'Voer je wachtwoord in';

  @override
  String get errorMessageCopied => 'Fout melding gekopieerd naar klembord';

  @override
  String get exampleCardIntro =>
      'Dit is de transactie Tab. Wanneer je een transactie stuurt of ontvangt, is deze hier te zien.';

  @override
  String get export => 'Exporteren';

  @override
  String get fee => 'Tarief';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Tarief $amount $coin';
  }

  @override
  String get feeTitle => 'TARIEF';

  @override
  String get fetchingTransactions => 'Transacties ophalen';

  @override
  String get fingerprintSeedBackup =>
      'Authoriseer om een back-up van je Secret Phrase te maken';

  @override
  String get goBackButton => 'Ga terug';

  @override
  String get gotItButton => 'Begrepen!';

  @override
  String get import => 'Importeren';

  @override
  String get importSecretPhrase => 'Importeer Secret Phrase';

  @override
  String get importSecretPhraseHint =>
      'Vul hieronder jouw uit 24 woorden bestaande Secret Phrase in';

  @override
  String get importSecretPhraseHintCombo =>
      'Voer hieronder alsjeblieft jouw seed phrase bestaande uit 12 of 24 woorden in.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Voer hieronder uw seed phrase van 12 woorden in.';

  @override
  String get importWallet => 'Importeer wallet';

  @override
  String get importWalletDescription => 'Selecteer hieronder een optie.';

  @override
  String get instantly => 'Direct';

  @override
  String get insufficientBalance => 'Onvoldoende saldo';

  @override
  String get insufficientBalanceDetails =>
      'Je hebt niet genoeg QDAG voor deze transactie';

  @override
  String get invalidAddress => 'Ongeldig adres van ontvanger';

  @override
  String get invalidAmount => 'Ongeldige hoeveelheid';

  @override
  String get invalidChecksumMessage =>
      'Controleer a.u.b. of je Secret Phrase\n goed is ingevoerd!';

  @override
  String get invalidKpubMessage =>
      'Controleer alsjeblieft of je extended public key juist is ingevoerd!';

  @override
  String get invalidDestinationAddress => 'Ongeldig ontvangstadres';

  @override
  String get invalidPassword => 'Wachtwoord ongeldig';

  @override
  String get qdagMobile => 'QuantumDAG Mobile Wallet';

  @override
  String get language => 'Taal';

  @override
  String get loadingTransactions => 'Laden Transacties...';

  @override
  String get lockAppSetting => 'Authoriseer bij opstarten';

  @override
  String get locked => 'Vergrendeld';

  @override
  String get loggingOutMessage => 'Uitloggen...';

  @override
  String get logout => 'Uitloggen';

  @override
  String get logoutDialogContent =>
      'Weet je zeker dat je uit wil loggen bij deze portemonnee?';

  @override
  String get logoutOrSwitchWallet => 'Uitloggen / Portemonnee wisselen';

  @override
  String get manage => 'Beheren';

  @override
  String get manualEntry => 'Handmatige invoer';

  @override
  String get networkHeader => 'Netwerk';

  @override
  String get newAddress => 'Nieuw adres';

  @override
  String get newWallet => 'Nieuwe wallet';

  @override
  String get nextButton => 'Volgende';

  @override
  String get no => 'Nee';

  @override
  String get noContactsExport =>
      'Er zijn geen contacten aanwezig om te exporteren';

  @override
  String get noContactsImport =>
      'Geen nieuwe contacten gevonden om te importeren';

  @override
  String get noQrCodeFound => 'Geen QR code gevonden';

  @override
  String get noSkipButton => 'Nee, overslaan';

  @override
  String get noUppercase => 'Nee';

  @override
  String get nodeAddress => 'QuantumDAG Node';

  @override
  String get nodeDeleteMessage => 'Weet je zeker dat je het wil verwijderen?';

  @override
  String get nodeDeleteTitle => 'Verwijderen QuantumDAG Node configuratie?';

  @override
  String get nodeNameEmpty => 'Node naam kan niet leeg zijn';

  @override
  String get nodeNameHint => 'Node Naam invoeren';

  @override
  String get nodeUrlHint => 'Invoeren Node URL';

  @override
  String get nodeUrlInvalid => 'Invalide node URL';

  @override
  String get nodesSheetTitle => 'QuantumDAG Nodes';

  @override
  String get off => 'Uit';

  @override
  String get on => 'Aan';

  @override
  String get paperWallet => 'Paper wallet';

  @override
  String get passwordBlank => 'Wachtwoord mag niet leeg zijn';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Je hebt geen wachtwoord meer nodig deze wallet te openen.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Dit wachtwoord is vereist om deze wallet mee te openen.';

  @override
  String get passwordsDontMatch => 'Wachtwoorden komen niet overeen';

  @override
  String get pasteMnemonicError =>
      'Klembord inhoud is geen geldige Secret Phrase';

  @override
  String get pending => 'Afwachten';

  @override
  String get pinConfirmError => 'Pincodes komen niet overeen';

  @override
  String get pinConfirmTitle => 'Bevestig pincode';

  @override
  String get pinCreateTitle => 'Creëer een 6-cijferige pincode';

  @override
  String get pinEnterTitle => 'Voer pincode in';

  @override
  String get pinInvalid => 'Ongeldige pincode ingevoerd';

  @override
  String get pinMethod => 'Pincode';

  @override
  String get pinSeedBackup =>
      'Vul je pincode in om een back up te maken van je Secret Phrase';

  @override
  String get preferences => 'Voorkeuren';

  @override
  String get qrInvalidAddress => 'QR code bevat geen geldig adres';

  @override
  String get qrInvalidSeed => 'QR code bevat geen geldige seed of private key';

  @override
  String get qrMnemonicError => 'QR code bevat geen geldige Secret Phrase';

  @override
  String get receive => 'Ontvang';

  @override
  String get receiveAddress => 'Ontvangstadres';

  @override
  String get receiveAddressCopied => 'Ontvangstadres gekopieerd';

  @override
  String get receiveIndex => 'Ontvang Index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Ontvang $addressIndex';
  }

  @override
  String get received => 'Ontvangen';

  @override
  String get removeContact => 'Verwijder contact';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Weet je zeker dat je het contact $contactName wilt verwijderen?';
  }

  @override
  String get removeWalletAction => 'Verwijder wallet';

  @override
  String get removeWalletBiometricsMessage =>
      'Authenticatie om wallet te verwijderen';

  @override
  String get removeWalletDetail =>
      'Als u deze wallet verwijdert, worden je Secret Phrase en alle aan de wallet gerelateerde gegevens van dit apparaat verwijderd. Als er geen back-up wordt gemaakt van je Secret Phrase, heb je nooit meer toegang tot je fondsen.';

  @override
  String get removeWalletPinMessage => 'Vul PIN in om wallet te verwijderen';

  @override
  String get removeWalletReassurance =>
      'Zolang je een back-up van de Secret Phrase hebt gemaakt, hoef je je nergens zorgen over te maken.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Wachtwoord vereist om deze wallet te openen';

  @override
  String get restartSetupButton => 'Setup herstarten';

  @override
  String get scanQrCode => 'Scan QR Code';

  @override
  String get scanQrCodeError => 'Kan QR-code niet analyseren';

  @override
  String get secretInfo =>
      'In het volgende scherm zie je jouw Secret Phrase. Het is een wachtwoord voor toegang tot jouw fondsen. Het is cruciaal dat je er een back-up van maakt en het nooit met iemand deelt.';

  @override
  String get secretInfoHeader => 'Veiligheid eerst!';

  @override
  String get secretPhrase => 'Secret Phrase';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Als je jouw apparaat verliest of deze app verwijdert, heb je jouw Secret Phrase nodig om je fondsen te herstellen!';

  @override
  String get securityHeader => 'Beveiliging';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to Access Security Settings';

  @override
  String get securitySettingsPin => 'Enter PIN to Access Security Settings';

  @override
  String get seed => 'Seed';

  @override
  String get signMessage => 'Sign Message';

  @override
  String get signMessageCopySignature => 'Copy Signature';

  @override
  String get signMessageDescription =>
      'Sign a message with one of your wallet addresses';

  @override
  String get signMessageHint => 'Enter a message to sign';

  @override
  String get signMessageSignatureCopied => 'Signature Copied';

  @override
  String get signMessageSigned => 'Message Signed';

  @override
  String get signMessageTooLong => 'Message is too long';

  @override
  String get seedInvalid => 'Seed is ongeldig';

  @override
  String get send => 'Verstuur';

  @override
  String get sendConfirm => 'Stuur';

  @override
  String get sendError =>
      'Er is een fout opgetreden. Probeer het later nog eens.';

  @override
  String get sendNote => 'NOTITIE';

  @override
  String get sendToAddressTitle => 'naar';

  @override
  String get sendTxProgressDescription =>
      'Wacht even tot de transactie is verstuurd';

  @override
  String get sendTxProgressTitle => 'Transactie versturen';

  @override
  String get sending => 'Versturen';

  @override
  String get sent => 'Verstuurd';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Wachtwoord aanmaken';

  @override
  String get setPasswordSuccess =>
      'Wachtwoord van je wallet is succesvol ingesteld';

  @override
  String get setWalletPassword => 'Stel een wachtwoord voor je portemonnee in';

  @override
  String get settingsHeader => 'Instellingen';

  @override
  String get settingsTransfer => 'Van Paper Wallet importeren';

  @override
  String get setupFailedMessage => 'Er is iets verkeerd gegaan';

  @override
  String get shareQdagMobile => 'Deel QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Probeer de QuantumDAG Mobile Wallet';

  @override
  String get shareQdagMobileText =>
      'Probeer QuantumDAG Mobile! QuantumDAG Mobiele Wallet.\nWebsite - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Er is iets verkeerd gegaan';

  @override
  String get systemDefault => 'Systeem standaardinsteliingen';

  @override
  String get tapToHide => 'Tik om te verbergen';

  @override
  String get tapToReveal => 'Tik om zichtbaar te maken';

  @override
  String get themeDark => 'Donker thema';

  @override
  String get themeHeader => 'Thema';

  @override
  String get themeLight => 'Licht thema';

  @override
  String get thisWallet => '#Deze Wallet';

  @override
  String get to => 'Naar';

  @override
  String get toAddress => 'Naar Adres';

  @override
  String get tooManyFailedAttempts => 'Te veel mislukte ontgrendelpogingen.';

  @override
  String get totalValue => 'Totale Waarde';

  @override
  String get transactionId => 'Transactie ID';

  @override
  String get transactionsUppercase => 'TRANSACTIES';

  @override
  String get transfer => 'Overzetten';

  @override
  String get transferClose => 'Tik ergens om het venster te sluiten.';

  @override
  String transferComplete(String amount) {
    return '$amount QuantumDAG succesvol overgezet naar jouw QuantumDAG Mobile Wallet.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Een wallet met een saldo van $amount QDAG is gedetecteerd.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Tik op bevestigen om het saldo over te zetten.\n';

  @override
  String get transferConfirmInfoThird =>
      'Het overzetten kan enkele seconden duren om te voltooien.';

  @override
  String get transferError =>
      'Tijdens het overzetten is er een fout opgetreden. Probeer het later nog eens.';

  @override
  String get transferHeader => 'Saldo overzetten';

  @override
  String transferIntro(String button) {
    return 'Met dit proces wordt het saldo van een paper wallet overgezet naar jouw QuantumDAG Mobile Wallet.\n\nTik op de \"$button\" knop om te starten.';
  }

  @override
  String get transferLoading => 'Overzetten';

  @override
  String get transferManualHint => 'A.u.b. hieronder de seed invoeren.';

  @override
  String get transferNoFunds => 'Op deze seed staat geen QDAG.';

  @override
  String get transferQrScanError => 'Deze QR-code bevat geen geldige seed.';

  @override
  String get transferQrScanHint =>
      'Scan een QuantumDAG \nseed of een private key';

  @override
  String get unconfirmed => 'onbevestigd';

  @override
  String get notAccepted => 'niet geaccepteerd';

  @override
  String get accepted => 'geaccepteerd';

  @override
  String get unknown => 'Onbekend';

  @override
  String get unlock => 'Ontgrendelen';

  @override
  String get unlockBiometrics => 'Verifiëren om wallet te ontgrendelen';

  @override
  String get unlockPin => 'PIN invoeren om wallet te ontgrendelen';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Bekijk adres';

  @override
  String get viewTransaction => 'Bekijk transactie';

  @override
  String get walletAddresses => 'Adressen van je Wallet';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Naam van je wallet';

  @override
  String get walletNameDescription => 'Vul een naam voor je Wallet in';

  @override
  String get walletNameHint => 'Naam van je Wallet';

  @override
  String get walletSetupAddressDiscovery => 'Lopende adresdetectie';

  @override
  String get walletSetupMessage => 'Set up van je Wallet';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => 'WAARSCHUWING';

  @override
  String welcomeMessage(String version) {
    return 'Welkom!\n\nDit is versie $version van QuantumDAG Mobile - de mobiele wallet voor QuantumDAG';
  }

  @override
  String get welcomeText =>
      'Welkom bij QuantumDAG Mobile. Creëer een nieuwe wallet of importeer een bestaande wallet om verder te gaan.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutes',
      one: '1 minute',
    );
    return 'Na $_temp0';
  }

  @override
  String get yes => 'Ja';

  @override
  String get yesButton => 'Ja';

  @override
  String get yesUppercase => 'JA';

  @override
  String get nodeNotSyncedException => 'Node draait niet synchroon';

  @override
  String get nodeNoUTXOIndexException => 'Node heeft geen UTXO index';

  @override
  String get nodeSecureConnection => 'Beveiligde verbinding';

  @override
  String get qdagUriInvalid => 'Ongeldige QuantumDAG URI';

  @override
  String get compoundUtxos => 'Transacties compounden';

  @override
  String get compoundRequired => 'Kleine UTXO\'s consolideren';

  @override
  String get compoundRequiredDescription =>
      'Je hebt veel kleine onbestede outputs. Consolideren voegt ze samen tot minder, grotere UTXO\'s zodat toekomstige betalingen sneller zijn en mogelijk lagere kosten hebben. Dit maakt één of meer transacties aan en brengt netwerkkosten met zich mee.';

  @override
  String get compoundUtxosDescription => 'Combineer meerdere UTXOs in één';

  @override
  String get compoundUtxosConfirmation => 'Transacties compounden?';

  @override
  String get compoundingUtxos => 'Transacties aan het compounden';

  @override
  String get compoundingMessage => 'Even wachten...';

  @override
  String get compoundSuccess => 'Compounden gelukt';

  @override
  String get compoundFailure => 'Transacties compounden is mislukt';

  @override
  String get compoundTooFewUtxos => 'Ten minste twee UTXO\'s zijn vereist';

  @override
  String get balance => 'Saldo';

  @override
  String get maxSend => 'Max verzonden';

  @override
  String get compoundUppercased => 'COMPOUND';

  @override
  String get closeUppercased => 'SLUITEN';

  @override
  String get scanMoreAddresses => 'Scan voor meer adressen';

  @override
  String get addressDiscovery => 'Adres opzoeken';

  @override
  String get scanningTitle => 'Scannen';

  @override
  String get scanningDescription => 'Scannen naar nieuwe adressen...';

  @override
  String get scanMore => 'MEER SCANNEN';

  @override
  String get scanFailedMessage => 'Scan mislukt, probeer het later opnieuw';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Huidige';

  @override
  String get scannedIndex => 'Gescand';

  @override
  String get newIndex => 'Nieuw';

  @override
  String get addressFilterDialogTitle => 'Filter adressen';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Bekijk alle adressen';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Bekijk alle adressen met saldo';

  @override
  String get importOption24WordsTitle => 'Importeer 24-woordige seed phrase';

  @override
  String get importOption24WordsDescription =>
      'Compatibel met de Cli Wallet en Ledger';

  @override
  String get importOption12WordsTitle => 'Importeer 12-woordige seed phrase';

  @override
  String get importOption12WordsDescription =>
      'Compatibel met web wallet en KDX';

  @override
  String get importOptionStandardWalletTitle => 'Import Standard Wallet';

  @override
  String get importOptionStandardWalletDescription =>
      'Standard derivation 12 or 24 word wallets with optional BIP39 passphrase';

  @override
  String get importOptionLegacyWalletTitle => 'Import Legacy Wallet';

  @override
  String get importOptionLegacyWalletDescription =>
      'Legacy derivation 12 word wallets compatible with legacy Web Wallet and KDX';

  @override
  String get importOptionKpubTitle => 'Importeer Watch Only Wallet';

  @override
  String get importOptionKpubDescription =>
      'Monitor de balans en transacties van een wallet met behulp van een extended public key';

  @override
  String get importKpub => 'Importeer Watch Only Wallet';

  @override
  String get importKpubHint => 'Voer alsjeblieft je extended public key in.';

  @override
  String get importKpubClipboardError =>
      'Klembordinhoud is geen geldige extended public key';

  @override
  String get importKpubQrCodeError =>
      'QR-code bevat geen geldige extended public key';

  @override
  String get importKpubInvalidMessage =>
      'Controleer alsjeblieft of je extended public key correct is ingevoerd!';

  @override
  String get receiveAddressListEmpty => 'Ontvangstadreslijst is leeg';

  @override
  String get changeAddressListEmpty => 'Wisseladreslijst is leeg';

  @override
  String get hintAddressListEmpty =>
      'Controleer het adresfilter vanuit de rechterbovenhoek';

  @override
  String get invalidSecretPhrase => 'Invalid Secret Phrase';

  @override
  String get invalidSecretPhraseDetails =>
      'The Secret Phrase you entered has an invalid checksum.';

  @override
  String get invalidSecretPhraseConfirmation => 'I know what I\'m doing';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Note:';

  @override
  String get optionalLabel => '(Optional)';

  @override
  String get getStarted => 'Get Started';

  @override
  String get selectAddress => 'Select Address';

  @override
  String get chooseReceiveAddress => 'Choose address';

  @override
  String get kpubTitle => 'Extended Public Key';

  @override
  String get kpubAuth => 'View Extended Public Key';

  @override
  String get kpubDescription =>
      'The extended public key can be used to import your wallet as a \'watch only\' wallet.';

  @override
  String get copyKpub => 'Copy Kpub';

  @override
  String get kpubCopied => 'Extended Public Key Copied';

  @override
  String get kpubCopyFailed => 'Failed to copy Extended Public Key';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Wallet $addressType Addresses Copied to Clipboard';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Failed to Copy Wallet $addressType Addresses';
  }

  @override
  String get txReport => 'Transaction Report';

  @override
  String get txReportSubtitle => 'Get CSV file with transaction history';

  @override
  String get txReportDetails =>
      'Generate a transaction report, in CSV format, that contains all the wallet\'s transaction history.';

  @override
  String get txReportOptionIgnoreCompound => 'Ignore compound transactions';

  @override
  String get txReportOptionIgnoreSelfTxs => 'Ignore transactions sent to self';

  @override
  String get txReportOptionRefreshTxs => 'Refresh transactions';

  @override
  String get txReportGenerate => 'Generate';

  @override
  String get txReportStatusRefreshing => 'Refreshing transactions';

  @override
  String get txReportStatusLoading => 'Loading transactions';

  @override
  String get txReportStatusReady => 'Transaction report is ready!';

  @override
  String get txReportGetReport => 'Get Report';

  @override
  String get txReportDate => 'Date';

  @override
  String get txReportSentAmount => 'Sent Amount';

  @override
  String get txReportSentCurrency => 'Sent Currency';

  @override
  String get txReportReceivedAmount => 'Received Amount';

  @override
  String get txReportReceivedCurrency => 'Received Currency';

  @override
  String get txReportFeeAmount => 'Fee Amount';

  @override
  String get txReportFeeCurrency => 'Fee Currency';

  @override
  String get txReportLabel => 'Label';

  @override
  String get txReportDescription => 'Description';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Note';

  @override
  String get txReportLabelCost => 'cost';

  @override
  String get txReportFeeForCompound => 'Fee for Compound Transaction';

  @override
  String get txReportFeeForSelfSend => 'Fee to send to own addresses';

  @override
  String get txReportError => 'Error generating report';

  @override
  String txReportNoTxs(int numberOf) {
    return 'Found $numberOf transactions.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs of $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Transaction Filter';

  @override
  String get txFilterDialogOptionAllTxs => 'Show All Transactions';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Hide Not Accepted Coinbase Transactions';

  @override
  String get requestPasswordHeader => 'Request Password';

  @override
  String get requestPasswordAtLaunch => 'At Launch';

  @override
  String get requestPasswordWhenLocked => 'When Locked';

  @override
  String get requestPasswordWhenSigning => 'When Signing';

  @override
  String get importWalletAdvancedOptions => 'Advanced Options';

  @override
  String get bip39Passphrase => 'BIP39 Passphrase';

  @override
  String get bip39PassphraseWarning =>
      'NOTE: This is not a wallet password, different BIP39 passphrases will open different wallets.';

  @override
  String get bip39PassphraseEnter => 'Enter Passphrase';

  @override
  String get bip39PassphraseConfirm => 'Confirm Passphrase';

  @override
  String get bip39PassphraseMismatch => 'Passphrases do not match!';

  @override
  String get bip39PassphraseNote => 'Wallet with BIP39 passphrase.';

  @override
  String get feePriorityHint => 'Enter Priority Fee';

  @override
  String get feeBaseUppercase => 'BASE FEE';

  @override
  String get feePriorityUppsercase => 'PRIORITY FEE';

  @override
  String get feeUpdateAddressError => 'Failed to recognise destination address';

  @override
  String get feeUpdateRebuildError => 'Failed to rebuild transaction';

  @override
  String get feeUpdateRebuildError2 =>
      'Failed to rebuild transaction with new fee';

  @override
  String get feeUpdateError => 'Failed to update fee';

  @override
  String get feeUpdate => 'Update Fee';

  @override
  String get feeUpdateTitle => 'Updating fee';

  @override
  String get feeSheetRecommendedPriority => 'Recommended Priority Fees';

  @override
  String feeSheetPriorityFeeWarning(String amount, String symbol) {
    return 'New priority fee must be at least $amount $symbol';
  }

  @override
  String get txPending => 'PENDING';

  @override
  String get txPendingMessage => 'This transaction is pending';

  @override
  String get txPendingTitle => 'Pending Transaction';

  @override
  String get txPendingContent =>
      'There is a pending transactions in the mempool.';

  @override
  String get txPendingActionUpdateFee => 'Update Tx Fee';

  @override
  String get txPendingActionRbf => 'Replace By Fee';

  @override
  String get txInMempool => 'in mempool';

  @override
  String get utxoSelectionTitle => 'Select UTXOs';

  @override
  String get utxoSelectionHint => 'Please select more UTXOs';

  @override
  String get importRestoreWithPassphrase =>
      'Restore existing wallet with passphrase';

  @override
  String get walletSetupQuantumSafeKeys => 'Deriving quantum-safe keys';

  @override
  String get receiveAddressType => 'Default address type';

  @override
  String get newAddressType => 'New address type';

  @override
  String get addressFormP2pk => 'Schnorr, not quantum-safe (P2PK)';

  @override
  String get addressFormP2pkh => 'Schnorr, not quantum-safe (P2PKH)';

  @override
  String get addressFormP2sh => 'Schnorr, not quantum-safe (P2SH)';

  @override
  String addressFormMldsaP2pkh(String level) {
    return 'Quantum-safe ($level P2PKH)';
  }

  @override
  String addressFormMldsaP2sh(String level) {
    return 'Quantum-safe ($level P2SH)';
  }

  @override
  String get addressFormMultisig => 'Multisig';

  @override
  String addressFormMldsaMultisig(String level) {
    return 'Quantum-safe multisig ($level)';
  }

  @override
  String get addressTypeHeader => 'Address type';

  @override
  String get quantumSafeSweep => 'Move to quantum-safe address';

  @override
  String get quantumSafeSweepDescription =>
      'Send your coins to your own ML-DSA-87 address';

  @override
  String get quantumSafeSweepExplanation =>
      'Coins at P2PK addresses have their public key on-chain already, and P2PKH and P2SH addresses reveal it when they are spent, so a large enough quantum computer could take them. This sends them to your own quantum-safe ML-DSA-87 address, in as few transactions as the mass limit allows.';

  @override
  String get quantumSafeSweepNothing => 'There are no coins to move.';

  @override
  String get quantumSafeSweepSuccess =>
      'Coins sent to your quantum-safe address';

  @override
  String get quantumSafeSweepFailure => 'Failed to move coins';

  @override
  String get quantumSafeSweepUppercased => 'MOVE';

  @override
  String get introNetwork => 'Network';

  @override
  String get mainnet => 'Mainnet';

  @override
  String get testnet => 'Testnet';

  @override
  String get sendErrorCoinsTooNew =>
      'Some of these coins are too new to spend yet. Nodes relay a coin only after about 1000 DAA score units. Please try again in a few minutes.';

  @override
  String get amountNotSpendableShort => 'Not spendable yet';

  @override
  String get amountNotSpendableYet =>
      'Part of your balance can\'t be spent yet. New coins can be spent a few minutes after they arrive.';

  @override
  String get multisigHeader => 'Multisig';

  @override
  String get multisigIntro =>
      'A multisig wallet needs signatures from several cosigners to spend. This wallet\'s recovery phrase can be one of them: share your multisig key with the other cosigners and add theirs. It works with qdagwallet multisig wallets.';

  @override
  String get multisigUnsupported =>
      'Multisig needs a wallet with a recovery phrase on this phone.';

  @override
  String get multisigYourKey => 'Your multisig key';

  @override
  String get multisigKeyCopied => 'Multisig key copied';

  @override
  String get multisigCreate => 'Create multisig wallet';

  @override
  String get multisigCreateTitle => 'New multisig wallet';

  @override
  String get multisigCosignerKeysHint =>
      'The other cosigners\' multisig keys (kpub…), one per line';

  @override
  String get multisigRequiredSignatures => 'Required signatures';

  @override
  String get multisigEcdsa => 'ECDSA keys (qdagwallet create --ecdsa)';

  @override
  String multisigInvalidKey(String key) {
    return 'Not a multisig key: $key';
  }

  @override
  String get multisigDuplicateKey => 'A cosigner key appears twice';

  @override
  String get multisigNeedCosigners => 'Add at least one other cosigner\'s key';

  @override
  String get multisigCreated => 'Multisig wallet created';

  @override
  String multisigRequiredOf(String required, String total) {
    return '$required of $total signatures';
  }

  @override
  String get multisigCosigners => 'Cosigners';

  @override
  String get multisigYou => 'you';

  @override
  String get multisigTransactions => 'Multisig transactions';

  @override
  String get multisigNoTransactions =>
      'No transactions are waiting for signatures.';

  @override
  String get multisigSignFromCosigner => 'Sign a cosigner\'s transaction';

  @override
  String get multisigPasteHint =>
      'Copy the transaction a cosigner shared first; it is read from the clipboard.';

  @override
  String get multisigClipboardEmpty => 'The clipboard has no transaction';

  @override
  String get multisigShareMldsaKeys => 'Share quantum-safe keys';

  @override
  String get multisigImportMldsaKeys => 'Import quantum-safe keys';

  @override
  String multisigMldsaStatus(String count, String total, String level) {
    return '$level keys of $count of $total cosigners';
  }

  @override
  String get multisigMldsaUnsupported =>
      'Quantum-safe multisig allows at most 11 cosigners.';

  @override
  String multisigMldsaImported(String count, String level) {
    return 'Imported the $level keys of $count cosigners';
  }

  @override
  String get multisigMldsaNotReady =>
      'Your quantum-safe keys are still being derived. Try again in a moment.';

  @override
  String get multisigTransactionTitle => 'Multisig transaction';

  @override
  String multisigSignatures(String have, String need) {
    return 'Signatures: $have of $need';
  }

  @override
  String get multisigSign => 'Sign';

  @override
  String get multisigSignedByYou => 'You have signed this transaction';

  @override
  String get multisigShare => 'Share with cosigners';

  @override
  String get multisigShareSubject => 'QuantumDAG multisig transaction to sign';

  @override
  String get multisigCopied => 'Transaction copied';

  @override
  String get multisigAddSignatures => 'Add cosigner signatures';

  @override
  String multisigSignaturesAdded(String count) {
    return 'Added $count signatures';
  }

  @override
  String get multisigBroadcast => 'Broadcast';

  @override
  String get multisigBroadcasted => 'Transaction sent';

  @override
  String get multisigDelete => 'Delete';

  @override
  String get multisigDeleteConfirm =>
      'Delete this transaction? The signatures collected so far are lost.';

  @override
  String get multisigNotSigner =>
      'This wallet is not a signer of this transaction';

  @override
  String get multisigNotSupported =>
      'This is not available for multisig wallets yet.';

  @override
  String get multisigInvalidTransaction => 'That is not a multisig transaction';

  @override
  String get multisigNotThisWallet =>
      'That transaction spends coins of another wallet';

  @override
  String get multisigSendSigned =>
      'Signed. Share the transaction with your cosigners to collect the remaining signatures.';

  @override
  String get multisigToAddress => 'To';

  @override
  String get multisigChangeOutput => 'Change';

  @override
  String multisigError(String message) {
    return 'Multisig error: $message';
  }

  @override
  String get statusNodeDown =>
      'Can\'t reach the node. Balances aren\'t updating and transactions can\'t be sent until it\'s back.';

  @override
  String get statusNodeBehind =>
      'The node is still syncing with the network. Balances and transactions may be out of date until it catches up.';

  @override
  String get statusExplorerBehind =>
      'The explorer is behind the network. Recent transactions may be missing from the history for now.';

  @override
  String get statusExplorerDown =>
      'Can\'t load the transaction history. It may be incomplete.';

  @override
  String get historyFetchFailed => 'Couldn\'t load the transaction history.';

  @override
  String get utxoFetchFailed => 'Couldn\'t load your coins from the node.';

  @override
  String nodeWrongNetworkException(String network) {
    return 'This is not a QuantumDAG node: its network is $network';
  }

  @override
  String get blockExplorerNone => 'None: history from the node';

  @override
  String get blockExplorerDescription =>
      'The address of a QuantumDAG explorer website for this network. Leave it empty to read the transaction history from your node, which only keeps recent transactions.';

  @override
  String get blockExplorerHint => 'https://explorer.example.com';

  @override
  String get blockExplorerInvalid => 'Not a valid web address';

  @override
  String get introNode => 'Node';

  @override
  String walletSetupHistoryScan(String percent) {
    return 'Searching recent transactions, $percent %';
  }

  @override
  String get walletSetupNodeUnreachable =>
      'Couldn\'t search the network for this wallet\'s earlier addresses. Once connected to a node, use Address Discovery in the advanced settings.';

  @override
  String get save => 'Save';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get licenses => 'Open-Source Licenses';

  @override
  String get licenseOther => 'Other license';
}
