// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get account => 'Llogaria';

  @override
  String get accounts => 'Llogaritë';

  @override
  String get ackBackedUp =>
      'Jeni i sigurt që e keni ruajtur frazën tuaj sekrete?';

  @override
  String get add => 'Shto';

  @override
  String get addAccount => 'Shto Llogari';

  @override
  String get addContact => 'Shto Kontakte';

  @override
  String get addNode => 'Shto Nyje';

  @override
  String get addNodeFailed => 'Shtimi i nyjes QuantumDAG dështoi';

  @override
  String addNodeFailedMessage(String error) {
    return 'Dështoi: $error';
  }

  @override
  String get addNodeSuccess => 'Nyja u shtua me sukses';

  @override
  String get addingNodeMessage => 'Ju lutemi prisni gjatë kontaktit me nyjen';

  @override
  String get addingNodeTitle => 'Duke shtuar nyjen';

  @override
  String get address => 'Adrresa';

  @override
  String get addressCopied => 'Adresa u kopjua';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Fut Adresën';

  @override
  String get addressMising => 'Ju lutemi shkruani një adresë';

  @override
  String get addressShare => 'Ndani adresën';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'E avancuar';

  @override
  String get amount => 'Sasia';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Shuma $amount $coin';
  }

  @override
  String get amountMissing => 'Ju lutemi vendosni një shumë';

  @override
  String get amountZero => 'Shuma nuk mund të jetë zero';

  @override
  String get areYouSure => 'A je i sigurt?';

  @override
  String get authBiometricMessage => 'Autentifikohu për të shtuar portofolin';

  @override
  String get authMethod => 'Metoda e vërtetimit';

  @override
  String get authPinMessage => 'Fut kodin PIN për të shtuar portofolin';

  @override
  String get autoLockHeader => 'Kyç automatikisht';

  @override
  String get available => 'Në dispozicion';

  @override
  String get backupConfirmButton => 'Unë e kam ruajtur atë';

  @override
  String get backupSecretPhrase => 'Ruaj Frazën Sekrete';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biometrike';

  @override
  String get blockExplorer => 'Block Explorer';

  @override
  String get cancel => 'Anullo';

  @override
  String get change => 'Ndrysho';

  @override
  String get changeAddress => 'Ndrysho Adrresën';

  @override
  String get changeAddressCopied => 'Ndrysho adrresën qe keni kopjuar';

  @override
  String get changeIndex => 'Ndrysho Indeksin';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Ndrysho $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Ju lutemi kontrolloni lejet e kamerës';

  @override
  String get clipboardEmpty => 'Clipboard është bosh';

  @override
  String get close => 'Mbylle';

  @override
  String get confirm => 'Konfirmo';

  @override
  String get confirmPasswordHint => 'Konfirmoni fjalëkalimin';

  @override
  String confirmations(String confirmations) {
    return '$confirmations konfirmime';
  }

  @override
  String get confirmed => 'konfirmuar';

  @override
  String get confirming => 'duke konfirmuar';

  @override
  String contactAdded(String contactName) {
    return '$contactName u shtua te kontaktet';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresa u kopjua';
  }

  @override
  String get contactExists => 'Kontakti tashmë ekziston';

  @override
  String get contactHeader => 'Kontaktoni';

  @override
  String get contactInvalid => 'Emri i pavlefshëm i kontaktit';

  @override
  String get contactNameHint => 'Fut një emër @';

  @override
  String get contactNameMissing => 'Zgjidhni një emër për këtë kontakt';

  @override
  String contactRemoved(String contactName) {
    return '$contactName është hequr nga kontaktet!';
  }

  @override
  String get contactsHeader => 'Kontaktet';

  @override
  String get contactsImportErr => 'Importimi i kontakteve dështoi';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Kontaktet e $noContacts u importuan me sukses';
  }

  @override
  String get copied => 'U kopjua';

  @override
  String get copy => 'Kopjo';

  @override
  String get copyAddress => 'Kopjo Adrresën';

  @override
  String get copyErrorButton => 'Gabim ne kopim';

  @override
  String get createAPasswordHeader => 'Krijo një fjalëkalim.';

  @override
  String get createPasswordFirstParagraph =>
      'Ju mund të krijoni një fjalëkalim për të shtuar siguri shtesë në portofolin tuaj.';

  @override
  String get createPasswordHint => 'Krijo një fjalëkalim';

  @override
  String get createPasswordSecondParagraph =>
      'Fjalëkalimi është opsional dhe kuleta juaj do të mbrohet me kodin PIN ose biometrikë pavarësisht.';

  @override
  String get createPasswordSheetHeader => 'Krijo';

  @override
  String get currency => 'Valuta';

  @override
  String get defaultAccountName => 'Adrresa 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Merr $addressIndex';
  }

  @override
  String get defaultWalletName => 'Portofoli im';

  @override
  String get disablePasswordSheetHeader => 'Çaktivizo';

  @override
  String get disablePasswordSuccess => 'Fjalëkalimi është çaktivizuar';

  @override
  String get disableWalletPassword => 'Çaktivizo fjalëkalimin e portofolit';

  @override
  String get doContinue => 'Vazhdo';

  @override
  String get dontShowAgain => 'Mos e shfaq më';

  @override
  String get emptyCardIntroUtxos =>
      'Kjo është skeda UTXOs. Të gjitha UTXO-të në portofolin tuaj do të shfaqen këtu';

  @override
  String get emptyResult => 'Rezultati bosh';

  @override
  String get emptyWalletName => 'Emri i portofolit nuk mund të jetë bosh';

  @override
  String get encryptionFailedError =>
      'Vendosja e fjalëkalimit të portofolit dështoi';

  @override
  String get enterAddress => 'Fut adresën';

  @override
  String get enterAmount => 'Futni shumën';

  @override
  String get enterNote => 'Shkruani Shënimin';

  @override
  String get enterPasswordHint => 'Futni fjalëkalimin tuaj';

  @override
  String get errorMessageCopied => 'Mesazhi i gabimit u kopjua';

  @override
  String get exampleCardIntro =>
      'Kjo është skeda e transaksioneve. Pasi të dërgoni ose merrni një transaksion, ai do të shfaqet këtu.';

  @override
  String get export => 'Eksporto';

  @override
  String get fee => 'Tarifa';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Tarifa $amount $coin';
  }

  @override
  String get feeTitle => 'TARIFA';

  @override
  String get fetchingTransactions => 'Marrja e transaksioneve';

  @override
  String get fingerprintSeedBackup =>
      'Vërtetoni për të ruajtur frazën sekrete.';

  @override
  String get goBackButton => 'Shko Mbrapa';

  @override
  String get gotItButton => 'E kuptova!';

  @override
  String get import => 'Importo';

  @override
  String get importSecretPhrase => 'Importo Frazën Sekrete';

  @override
  String get importSecretPhraseHint =>
      'Ju lutemi shkruani frazën tuaj sekrete prej 24 fjalësh më poshtë.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Importo Portofolin';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Menjëherë';

  @override
  String get insufficientBalance => 'Bilanci i pamjaftueshëm';

  @override
  String get insufficientBalanceDetails =>
      'Nuk keni mjaftueshëm QDAG për këtë transaksion';

  @override
  String get invalidAddress => 'Adresa e futur ishte e pavlefshme';

  @override
  String get invalidAmount => 'Shuma e pavlefshme';

  @override
  String get invalidChecksumMessage =>
      'Ju lutemi kontrolloni që fraza juaj sekrete\nështë futur saktë!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Adresa e destinacionit e pavlefshme';

  @override
  String get invalidPassword => 'Fjalëkalim i pavlefshëm';

  @override
  String get qdagMobile => 'Portofoli i QuantumDAGit';

  @override
  String get language => 'Gjuhë';

  @override
  String get loadingTransactions => 'Transaksionet po ngarkohen...';

  @override
  String get lockAppSetting => 'Autentifikojeni në nisje';

  @override
  String get locked => 'Kycur';

  @override
  String get loggingOutMessage => 'Po dilni...';

  @override
  String get logout => 'Dil';

  @override
  String get logoutDialogContent =>
      'Jeni i sigurt që dëshironi të dilni nga ky portofol?';

  @override
  String get logoutOrSwitchWallet => 'Dilni / Ndërroni portofolin';

  @override
  String get manage => 'Menaxho';

  @override
  String get manualEntry => 'Hyrja manuale';

  @override
  String get networkHeader => 'Rrjeti';

  @override
  String get newAddress => 'Adrresë e re';

  @override
  String get newWallet => 'Portofol i ri';

  @override
  String get nextButton => 'Tjetra';

  @override
  String get no => 'Jo';

  @override
  String get noContactsExport => 'Nuk ka kontakte për të eksportuar';

  @override
  String get noContactsImport => 'Nuk ka kontakte të reja për të eksportuar';

  @override
  String get noQrCodeFound => 'Nuk u gjet asnjë kod QR';

  @override
  String get noSkipButton => 'Jo, Kalo';

  @override
  String get noUppercase => 'JO';

  @override
  String get nodeAddress => 'Nyje QuantumDAG';

  @override
  String get nodeDeleteMessage => 'Jeni i sigurt që dëshironi ta fshini?';

  @override
  String get nodeDeleteTitle => 'Të fshihet konfigurimi i Nyjes QuantumDAG?';

  @override
  String get nodeNameEmpty => 'Emri i nyjes nuk mund të jetë bosh';

  @override
  String get nodeNameHint => 'Futni emrin e nyjes';

  @override
  String get nodeUrlHint => 'Fut URL-në e nyjes';

  @override
  String get nodeUrlInvalid => 'URL e pavlefshme e nyjes';

  @override
  String get nodesSheetTitle => 'Nyjet QuantumDAG';

  @override
  String get off => 'Fik';

  @override
  String get on => 'Ndiz';

  @override
  String get paperWallet => 'Portofoli prej letre';

  @override
  String get passwordBlank => 'Fjalëkalimi nuk mund të jetë bosh';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Nuk do t\'ju duhet një fjalëkalim për të hapur këtë portofol.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Ky fjalëkalim do të kërkohet për të hapur këtë portofol.';

  @override
  String get passwordsDontMatch => 'Fjalëkalimet nuk përputhen';

  @override
  String get pasteMnemonicError =>
      'Përmbajtja e kujtesës nuk është një frazë e vlefshme sekrete';

  @override
  String get pending => 'në pritje';

  @override
  String get pinConfirmError => 'Pinet nuk përputhen';

  @override
  String get pinConfirmTitle => 'Konfirmoni PIN-in tuaj';

  @override
  String get pinCreateTitle => 'Krijo një PIN 6-shifror';

  @override
  String get pinEnterTitle => 'Fut kodin PIN';

  @override
  String get pinInvalid => 'Është futur kodi PIN i pavlefshëm';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Fut kodin PIN për të rezervuar frazën sekrete';

  @override
  String get preferences => 'Preferancat';

  @override
  String get qrInvalidAddress => 'Kodi QR nuk përmban një adresë të vlefshme';

  @override
  String get qrInvalidSeed =>
      'Kodi QR nuk përmban një seed të vlefshme ose çelës privat';

  @override
  String get qrMnemonicError =>
      'Kodi QR nuk përmban një frazë të vlefshme sekrete';

  @override
  String get receive => 'Merrni';

  @override
  String get receiveAddress => 'Merrni Adrresën';

  @override
  String get receiveAddressCopied => 'Adressa e marrjes është kopjuar';

  @override
  String get receiveIndex => 'Merr Indeksin';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Marrë $addressIndex';
  }

  @override
  String get received => 'Marrë';

  @override
  String get removeContact => 'Hiq kontaktin';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Jeni i sigurt që dëshironi të fshini $contactName?';
  }

  @override
  String get removeWalletAction => 'Hiq portofolin';

  @override
  String get removeWalletBiometricsMessage =>
      'Autentifikohu për të hequr portofolin';

  @override
  String get removeWalletDetail =>
      'Heqja e këtij portofoli do të heqë frazën sekrete dhe të gjitha të dhënat e lidhura me portofolin nga kjo pajisje. Nëse Fraza Sekrete nuk është e rezervuar, nuk do të mund të përdorni më kurrë fondet tuaja.';

  @override
  String get removeWalletPinMessage => 'Fut kodin PIN për të hequr portofolin';

  @override
  String get removeWalletReassurance =>
      'Për sa kohë që e keni ruajtur Frazën Sekrete, nuk keni asgjë për t\'u shqetësuar.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Kërkohet një fjalëkalim për të hapur këtë portofol?';

  @override
  String get restartSetupButton => 'Rinis konfigurimin';

  @override
  String get scanQrCode => 'Skanoni kodin QR';

  @override
  String get scanQrCodeError => 'Analizimi i kodit qr dështoi';

  @override
  String get secretInfo =>
      'Në ekranin tjetër, do të shihni frazën tuaj sekrete. Është një fjalëkalim për të hyrë në fondet tuaja. Është thelbësore që ta mbështesni atë dhe të mos e ndani kurrë me askënd.';

  @override
  String get secretInfoHeader => 'Siguaria Primare!';

  @override
  String get secretPhrase => 'Fraze Sekrete';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Nëse humbni pajisjen tuaj ose çinstaloni aplikacionin, do t\'ju duhet fraza juaj sekrete për të rikuperuar fondet tuaja!';

  @override
  String get securityHeader => 'Siguria';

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
  String get seedInvalid => 'Seed është i pavlefshëm';

  @override
  String get send => 'Dërgo';

  @override
  String get sendConfirm => 'Dërgo';

  @override
  String get sendError => 'Ka ndodhur një problem. Provoni përsëri';

  @override
  String get sendNote => 'SHËNIM';

  @override
  String get sendToAddressTitle => 'Në';

  @override
  String get sendTxProgressDescription =>
      'Ju lutemi prisni derisa transaksioni të dërgohet';

  @override
  String get sendTxProgressTitle => 'Dërgimi i transaksionit';

  @override
  String get sending => 'Dërgo';

  @override
  String get sent => 'Dërguar';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Vendosni fjalëkalimin';

  @override
  String get setPasswordSuccess => 'Është vendosur fjalëkalimi i portofolit';

  @override
  String get setWalletPassword => 'Vendosni fjalëkalimin e portofolit';

  @override
  String get settingsHeader => 'Cilësimet';

  @override
  String get settingsTransfer => 'Ngarkoni nga Portofoli i letrës';

  @override
  String get setupFailedMessage => 'Dicka shkoj keq';

  @override
  String get shareQdagMobile => 'Shpërnda QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Shikoni Portofolin QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Shikoni QuantumDAG Mobile - QuantumDAG Mobile Wallet.\nFaqja e internetit - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Dicka shkoj keq';

  @override
  String get systemDefault => 'Parazgjedhjet e sistemit';

  @override
  String get tapToHide => 'Trokit për ta fshehur';

  @override
  String get tapToReveal => 'Trokit për të zbuluar';

  @override
  String get themeDark => 'Temë e errët';

  @override
  String get themeHeader => 'Tema';

  @override
  String get themeLight => 'Tema e lehtë';

  @override
  String get thisWallet => '#Ky Portofol';

  @override
  String get to => 'Në';

  @override
  String get toAddress => 'Në adresën';

  @override
  String get tooManyFailedAttempts =>
      'Shumë përpjekje të dështuara për shkyçje.';

  @override
  String get totalValue => 'Vlera Totale';

  @override
  String get transactionId => 'ID Transaksionit';

  @override
  String get transactionsUppercase => 'TRANSAKSION';

  @override
  String get transfer => 'Transfertë';

  @override
  String get transferClose => 'Prekni kudo për të mbyllur dritaren.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG u transferua me sukses në portofolin tuaj QuantumDAG Mobile.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Është zbuluar një portofol me një bilanc prej $amount QDAG.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Prekni konfirmoni për të transferuar fondet.\n';

  @override
  String get transferConfirmInfoThird =>
      'Transferimi mund të marrë disa sekonda për të përfunduar.';

  @override
  String get transferError =>
      'Ka ndodhur një gabim gjatë transferimit. Ju lutemi provoni përsëri më vonë.';

  @override
  String get transferHeader => 'Transfero Fondet';

  @override
  String transferIntro(String button) {
    return 'Ky proces do të transferojë fondet nga një portofol letre në portofolin tuaj QuantumDAG Mobile.\n\nPrekni butonin \"$button\" për të filluar.';
  }

  @override
  String get transferLoading => 'Duke transferuar';

  @override
  String get transferManualHint => 'Ju lutemi shkruani seed më poshtë.';

  @override
  String get transferNoFunds => 'Ky seed nuk ka asnjë QDAG mbi të';

  @override
  String get transferQrScanError =>
      'Ky kod QR nuk përmban një seed të vlefshme.';

  @override
  String get transferQrScanHint =>
      'Skanoni një seed QuantumDAG\n ose çelës privat';

  @override
  String get unconfirmed => 'e pakonfirmuar';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'e paditur';

  @override
  String get unlock => 'Hap';

  @override
  String get unlockBiometrics => 'Autentifikohu për të zhbllokuar portofolin';

  @override
  String get unlockPin => 'Fut kodin PIN për të zhbllokuar portofolin';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Shiko adresën';

  @override
  String get viewTransaction => 'Shikoni transaksionin';

  @override
  String get walletAddresses => 'Adresat e portofolit';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Emri i portofolit';

  @override
  String get walletNameDescription => 'Futni një emër për portofolin tuaj';

  @override
  String get walletNameHint => 'Emri i portofolit';

  @override
  String get walletSetupAddressDiscovery => 'Zbulimi i adresës në punë';

  @override
  String get walletSetupMessage => 'Vendosja e portofolit';

  @override
  String get walletsTitle => 'Portofolat';

  @override
  String get warning => 'Paralajmërim';

  @override
  String welcomeMessage(String version) {
    return 'Mirë se vini!\n\nKy është versioni $version i QuantumDAG Mobile - portofoli celular për QuantumDAG';
  }

  @override
  String get welcomeText =>
      'Mirë se vini në QuantumDAG Mobile. Për të filluar, mund të krijoni një portofol të ri ose të importoni një ekzistues.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutash',
      one: '1 minuti',
    );
    return 'Pas $_temp0';
  }

  @override
  String get yes => 'Po';

  @override
  String get yesButton => 'Po';

  @override
  String get yesUppercase => 'PO';

  @override
  String get nodeNotSyncedException => 'Nyja nuk sinkronizohet';

  @override
  String get nodeNoUTXOIndexException => 'Nyja nuk ka indeks UTXO';

  @override
  String get nodeSecureConnection => 'Lidhje e sigurt';

  @override
  String get qdagUriInvalid => 'Invalid QuantumDAG URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'Keni shumë dalje të vogla të pashfrytëzuara (UTXO). Konsolidimi do t’i bashkojë ato në më pak UTXO më të mëdha, kështu që dërgesat e ardhshme do të jenë më të shpejta dhe mund të kenë tarifa më të ulëta. Kjo krijon një ose më shumë transaksione dhe shkakton tarifa rrjeti.';

  @override
  String get compoundUtxosDescription => 'Combine multiple UTXOs into one';

  @override
  String get compoundUtxosConfirmation => 'Compound transactions?';

  @override
  String get compoundingUtxos => 'Compounding transactions';

  @override
  String get compoundingMessage => 'Please wait...';

  @override
  String get compoundSuccess => 'Compound successful';

  @override
  String get compoundFailure => 'Failed to compound transactions';

  @override
  String get compoundTooFewUtxos => 'At least two UTXOs are required';

  @override
  String get balance => 'Balance';

  @override
  String get maxSend => 'Max Send';

  @override
  String get compoundUppercased => 'COMPOUND';

  @override
  String get closeUppercased => 'CLOSE';

  @override
  String get scanMoreAddresses => 'Scan For More Addresses';

  @override
  String get addressDiscovery => 'Address Discovery';

  @override
  String get scanningTitle => 'Scanning';

  @override
  String get scanningDescription => 'Scanning for new addresses...';

  @override
  String get scanMore => 'SCAN MORE';

  @override
  String get scanFailedMessage => 'Scan failed, please try again later';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Current';

  @override
  String get scannedIndex => 'Scanned';

  @override
  String get newIndex => 'New';

  @override
  String get addressFilterDialogTitle => 'Address Filter';

  @override
  String get addressFilterDialogOptionAllAddresses => 'View All Addresses';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'View Addresses With Balance';

  @override
  String get importOption24WordsTitle => 'Import 24 Word Secret Phrase';

  @override
  String get importOption24WordsDescription =>
      'Compatible with Cli Wallet and Ledger';

  @override
  String get importOption12WordsTitle => 'Import 12 Word Secret Phrase';

  @override
  String get importOption12WordsDescription =>
      'Compatible with Web Wallet and KDX';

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
  String get importOptionKpubTitle => 'Import Watch Only Wallet';

  @override
  String get importOptionKpubDescription =>
      'Monitor the balance and transactions of a wallet using an extended public key';

  @override
  String get importKpub => 'Import Watch Only Wallet';

  @override
  String get importKpubHint => 'Please enter your extended public key.';

  @override
  String get importKpubClipboardError =>
      'Clipboard content is not a valid extended public key';

  @override
  String get importKpubQrCodeError =>
      'QR code does not contain a valid extended public key';

  @override
  String get importKpubInvalidMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get receiveAddressListEmpty => 'Receive address list is empty';

  @override
  String get changeAddressListEmpty => 'Change address list is empty';

  @override
  String get hintAddressListEmpty =>
      'Check address filter from the top right corner';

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
