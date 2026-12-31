// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String get account => 'Kontua';

  @override
  String get accounts => 'Kontuak';

  @override
  String get ackBackedUp =>
      'Ziur zaude zure esaldi sekretuaren babeskopia egin duzula?';

  @override
  String get add => 'Gehitu';

  @override
  String get addAccount => 'Kontua gehitu';

  @override
  String get addContact => 'Gehitu kontaktua';

  @override
  String get addNode => 'Gehitu nodoa';

  @override
  String get addNodeFailed => 'Ezin izan da gehitu QuantumDAG nodoa';

  @override
  String addNodeFailedMessage(String error) {
    return 'Huts egin du: $error';
  }

  @override
  String get addNodeSuccess => 'Nodoa ondo gehitu da';

  @override
  String get addingNodeMessage =>
      'Mesedez, itxaron nodoarekin harremanetan jartzen zaren bitartean';

  @override
  String get addingNodeTitle => 'Nodoa gehitzen';

  @override
  String get address => 'Helbidea';

  @override
  String get addressCopied => 'Helbidea kopiatu da';

  @override
  String get addressCopiedFailed => 'Ezin izan da helbidea kopiatu';

  @override
  String get addressHint => 'Sartu helbidea';

  @override
  String get addressMising => 'Mesedez, sartu helbide bat';

  @override
  String get addressShare => 'Partekatu helbidea';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Aurreratua';

  @override
  String get amount => 'Kopurua';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Kopurua $amount $coin';
  }

  @override
  String get amountMissing => 'Mesedez, sartu kopurua';

  @override
  String get amountZero => 'Kopurua ezin da zero izan';

  @override
  String get areYouSure => 'Ziur zaude?';

  @override
  String get authBiometricMessage => 'Autentifikatu kartera gehitzeko';

  @override
  String get authMethod => 'Autentifikazio-metodoa';

  @override
  String get authPinMessage => 'Sartu PIN zenbakia kartera gehitzeko';

  @override
  String get autoLockHeader => 'Blokeatu automatikoki';

  @override
  String get available => 'Eskuragarri';

  @override
  String get backupConfirmButton => 'babeskopia egin dut';

  @override
  String get backupSecretPhrase => 'Esaldi sekretua gorde';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biometria';

  @override
  String get blockExplorer => 'Bloke esploratzailea';

  @override
  String get cancel => 'Bertan behera utzi';

  @override
  String get change => 'Aldatu';

  @override
  String get changeAddress => 'Helbidea aldatu';

  @override
  String get changeAddressCopied => 'Aldatzeko helbidea kopiatu da';

  @override
  String get changeIndex => 'Aldatu indizea';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Aldatu $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Mesedez, egiaztatu kameraren baimenak';

  @override
  String get clipboardEmpty => 'Paper-zorroa hutsik dago';

  @override
  String get close => 'Itxi';

  @override
  String get confirm => 'Baieztatu';

  @override
  String get confirmPasswordHint => 'Pasahitza baieztatu';

  @override
  String confirmations(String confirmations) {
    return '$confirmations baimenak';
  }

  @override
  String get confirmed => 'Baieztatuta';

  @override
  String get confirming => 'Baieztatzen';

  @override
  String contactAdded(String contactName) {
    return '$contactName kontaktuetara gehitu da';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address Helbidea kopiatu da';
  }

  @override
  String get contactExists => 'Helbidea dagoeneko existitzen da';

  @override
  String get contactHeader => 'Kontaktua';

  @override
  String get contactInvalid => 'Kontaktuaren izen baliogabea';

  @override
  String get contactNameHint => 'Sartu izena @';

  @override
  String get contactNameMissing => 'Aukeratu kontaktu honentzako izen bat';

  @override
  String contactRemoved(String contactName) {
    return '$contactName kontaktuetatik kendu egin da!';
  }

  @override
  String get contactsHeader => 'Kontaktuak';

  @override
  String get contactsImportErr => 'Ezin izan dira inportatu kontaktuak';

  @override
  String contactsImportSuccess(String noContacts) {
    return ' $noContacts kontaktuak ondo inportatu dira';
  }

  @override
  String get copied => 'Kopiatutak';

  @override
  String get copy => 'Kopiatu';

  @override
  String get copyAddress => 'Helbidea kopiatu';

  @override
  String get copyErrorButton => 'Kopiaren akatsa';

  @override
  String get createAPasswordHeader => 'Pasahitza sortu';

  @override
  String get createPasswordFirstParagraph =>
      'Zure karterari segurtasun gehiago emateko pasahitz bat sor dezakezu.';

  @override
  String get createPasswordHint => 'Pasahitza sortu';

  @override
  String get createPasswordSecondParagraph =>
      'Pasahitza aukerakoa da, eta zure kartera PIN zenbakiarekin edo biometrikoekin babestuta egongo da edozein dela ere.';

  @override
  String get createPasswordSheetHeader => 'Sortu';

  @override
  String get currency => 'Moneta';

  @override
  String get defaultAccountName => 'Helbide 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Jaso $addressIndex';
  }

  @override
  String get defaultWalletName => 'Nere Kartera';

  @override
  String get disablePasswordSheetHeader => 'Ezinduta utzi';

  @override
  String get disablePasswordSuccess => 'Pasahitza ezinduta izan da';

  @override
  String get disableWalletPassword => 'Ezinduta utzi karteraren pasahitza';

  @override
  String get doContinue => 'Jarraitu';

  @override
  String get dontShowAgain => 'Berriro ez erakutsi';

  @override
  String get emptyCardIntroUtxos =>
      'Hau da UTXOren fitxa. Zure karterako UTXO guztiak hemen agertuko dira';

  @override
  String get emptyResult => 'Emaitza hutsa';

  @override
  String get emptyWalletName => 'Karterako izena ezin da hutsik egon';

  @override
  String get encryptionFailedError =>
      'Ezin izan da karteraren pasahitza ezarri';

  @override
  String get enterAddress => 'Helbidea jarri';

  @override
  String get enterAmount => 'Zenbatekoa sartu';

  @override
  String get enterNote => 'Sartu oharra';

  @override
  String get enterPasswordHint => 'Sartu zure pasahitza';

  @override
  String get errorMessageCopied => 'Akats mezua paperzorroan kopiatu egin da';

  @override
  String get exampleCardIntro =>
      'Hau da transakzioen fitxa. Transakzio bat bidali edo jasotzen duzunean, hemen agertuko da.';

  @override
  String get export => 'Esportatu';

  @override
  String get fee => 'Kuota';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Kouta $amount $coin';
  }

  @override
  String get feeTitle => 'KUOTA';

  @override
  String get fetchingTransactions => 'Transakzioak eskuratzen';

  @override
  String get fingerprintSeedBackup =>
      'Autentifikatu esaldi sekretua gordetzeko.';

  @override
  String get goBackButton => 'Atzera Egin';

  @override
  String get gotItButton => 'Ulertuta!';

  @override
  String get import => 'Inportatu';

  @override
  String get importSecretPhrase => 'Esaldi sekretua inportatu';

  @override
  String get importSecretPhraseHint =>
      'Mesedez, idatzi behean zure 24 hitzeko esaldi sekretua.';

  @override
  String get importSecretPhraseHintCombo =>
      'Sar ezazu 12 edo 24 hitzeko esaldi sekretua jarraian.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Sar ezazu 12 hitzeko esaldi sekretua jarraian.';

  @override
  String get importWallet => 'Kartera inportatu';

  @override
  String get importWalletDescription => 'Mesedez, hautatu aukera bat jarraian.';

  @override
  String get instantly => 'Berehala';

  @override
  String get insufficientBalance => 'Oreka Eskasa';

  @override
  String get insufficientBalanceDetails =>
      'Ez duzu QDAG nahikoa transakzio honetarako';

  @override
  String get invalidAddress => 'Sartutako helbidea okerra da';

  @override
  String get invalidAmount => 'Kopuru okerra';

  @override
  String get invalidChecksumMessage =>
      'Mesedez, egiaztatu zure esaldi sekretua\nbehar bezala sartu dela!';

  @override
  String get invalidKpubMessage =>
      'Egiaztatu zure gako publiko hedatua behar bezala sartuta dagoela!';

  @override
  String get invalidDestinationAddress => 'Helmuga-helbide okerra';

  @override
  String get invalidPassword => 'Pasahitza okerra';

  @override
  String get qdagMobile => 'QuantumDAG Mobile Kartera';

  @override
  String get language => 'Hezkuntza';

  @override
  String get loadingTransactions => 'Transakzioak kargatzen';

  @override
  String get lockAppSetting => 'Hasieran autentifikatu';

  @override
  String get locked => 'Blokeatuta';

  @override
  String get loggingOutMessage => 'Saioa amaitzen...';

  @override
  String get logout => 'Saioa amaitu';

  @override
  String get logoutDialogContent =>
      'Ziur zaude kartera honetatik saioa amaitu nahi duzula?';

  @override
  String get logoutOrSwitchWallet => 'Amaitu / Aldatu Kartera';

  @override
  String get manage => 'Kudeatu';

  @override
  String get manualEntry => 'Eskuzko Sarrera';

  @override
  String get networkHeader => 'Sarea';

  @override
  String get newAddress => 'Helbide Berria';

  @override
  String get newWallet => 'Kartera Berria';

  @override
  String get nextButton => 'Hurrengoa';

  @override
  String get no => 'Ez';

  @override
  String get noContactsExport => 'Ez dago kontakturik esportatzeko';

  @override
  String get noContactsImport => 'Ez dago inportatzeko kontaktu berririk';

  @override
  String get noQrCodeFound => 'Ez da QR koderik aurkitu';

  @override
  String get noSkipButton => 'Ez. Saltatu.';

  @override
  String get noUppercase => 'EZ';

  @override
  String get nodeAddress => 'QuantumDAG Nodoa';

  @override
  String get nodeDeleteMessage => 'Ziur al zaude ezabatu nahi duzula?';

  @override
  String get nodeDeleteTitle => 'QuantumDAG Nodoaren konfigurazioa ezabatu?';

  @override
  String get nodeNameEmpty => 'Nodoaren izena ezin da hutsik egon';

  @override
  String get nodeNameHint => 'Sartu Nodoaren Izena';

  @override
  String get nodeUrlHint => 'Sartu Nodoaren URL';

  @override
  String get nodeUrlInvalid => 'Nodoaren URL okerra';

  @override
  String get nodesSheetTitle => 'QuantumDAG Nodoak';

  @override
  String get off => 'Itzali';

  @override
  String get on => 'Piztu';

  @override
  String get paperWallet => 'Paperezko Kartera';

  @override
  String get passwordBlank => 'Pasahitza ezin da hutsik egon';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Ez duzu pasahitzik beharko kartera hau irekitzeko.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Pasahitz hau beharrezkoa izango da kartera hau irekitzeko.';

  @override
  String get passwordsDontMatch => 'Pasahitzak ez dira berdinak';

  @override
  String get pasteMnemonicError =>
      'Paper zorroan dagoen esaldi sekretua okerra da';

  @override
  String get pending => 'zain';

  @override
  String get pinConfirmError => 'Pin zenbakiak ezberdinak dira';

  @override
  String get pinConfirmTitle => 'Balieztatu zure PIN zenbakia';

  @override
  String get pinCreateTitle => 'Sortu 6 digituko PIN zenbakia';

  @override
  String get pinEnterTitle => 'Satu PIN zenbakia';

  @override
  String get pinInvalid => 'PIN zenbakia okerra';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Sartu PIN zenbakia esaldi sekretua gordetzeko';

  @override
  String get preferences => 'Lehentasunak';

  @override
  String get qrInvalidAddress => 'QR kodeak ez du baliozko helbiderik';

  @override
  String get qrInvalidSeed =>
      'QR kodeak ez du baliozko hazia edo gako pribaturik';

  @override
  String get qrMnemonicError => 'QR kodeak ez du baliozko esaldi sekreturik';

  @override
  String get receive => 'Jaso';

  @override
  String get receiveAddress => 'Jasotzeko Helbidea';

  @override
  String get receiveAddressCopied => 'Jasotezko helbidea kopiatuta';

  @override
  String get receiveIndex => 'Jaso Indizea';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Jaso $addressIndex';
  }

  @override
  String get received => 'Jasotuta';

  @override
  String get removeContact => 'Ezabatu Kontaktua';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Ziur zaude $contactName ezabatu nahi duzula?';
  }

  @override
  String get removeWalletAction => 'Kartera Ezabatu';

  @override
  String get removeWalletBiometricsMessage => 'Autentifikatu Kartera kentzeko';

  @override
  String get removeWalletDetail =>
      'Kartera hau kentzen baduzu, esaldi sekretua eta karterarekin erlazionatutako datu guztiak kenduko dira gailutik. Esaldi sekretuaren babeskopia egiten ez bada, ezingo dituzu berriro zure fondoei sartu.';

  @override
  String get removeWalletPinMessage => 'Sartu PIN zenbakia Kartera Kentzeko';

  @override
  String get removeWalletReassurance =>
      'Esaldi sekretuaren babeskopia egiten duzun bitartean, ez duzu zertaz kezkatu.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Pasahitz bat beharra jar nahi duzu kartera hau irekitzeko?';

  @override
  String get restartSetupButton => 'Konfigurazioa berriro hazi';

  @override
  String get scanQrCode => 'Eskaneatu QR kodea';

  @override
  String get scanQrCodeError => 'Ezin izan da qr kodea ulertzea';

  @override
  String get secretInfo =>
      'Hurrengo pantailan, zure esaldi sekretua ikusiko duzu. Zure fondoak sartzeko pasahitza da. Funtsezkoa da babeskopia egitea eta inoiz inorekin partekatzea.';

  @override
  String get secretInfoHeader => 'Segurtasuna lehenik!';

  @override
  String get secretPhrase => 'Esaldi sekretua';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Zure gailua galtzen baduzu edo aplikazioa desinstalatzen baduzu, zure esaldi sekretua beharko duzu zure fondoak berreskuratzeko!';

  @override
  String get securityHeader => 'Segurtasuna';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to Access Security Settings';

  @override
  String get securitySettingsPin => 'Enter PIN to Access Security Settings';

  @override
  String get seed => 'Hazia';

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
  String get seedInvalid => 'Hazia okerra da';

  @override
  String get send => 'Bidali';

  @override
  String get sendConfirm => 'Bidali';

  @override
  String get sendError => 'Akats bat gertatu da. Saiatu berriro mesedez';

  @override
  String get sendNote => 'OHARRA';

  @override
  String get sendToAddressTitle => 'Nori';

  @override
  String get sendTxProgressDescription =>
      'Mesedez, itxaron transakzioa bidaltzen den bitartean';

  @override
  String get sendTxProgressTitle => 'Transakzioa bidaltzen';

  @override
  String get sending => 'Bidali';

  @override
  String get sent => 'Bidalita';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Ezarri Pasahitza';

  @override
  String get setPasswordSuccess => 'Karteraren pasahitza ezarri da';

  @override
  String get setWalletPassword => 'Ezarri kartearen pasahitza';

  @override
  String get settingsHeader => 'Ezarpenak';

  @override
  String get settingsTransfer => 'Kargatu Paper-karteratik';

  @override
  String get setupFailedMessage => 'Zerbait gaizki joan da';

  @override
  String get shareQdagMobile => 'Partekatu QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Ikusi QuantumDAG Mobile Kartera';

  @override
  String get shareQdagMobileText =>
      'Ikusi QuantumDAG Mobile - QuantumDAG mugikorren Kartera. \nWebgunea - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Zerbait gaizki joan da';

  @override
  String get systemDefault => 'Sistema lehenetsia';

  @override
  String get tapToHide => 'Sakatu ezkutatzeko';

  @override
  String get tapToReveal => 'Sakatu erakusteko';

  @override
  String get themeDark => 'Gai iluna';

  @override
  String get themeHeader => 'Gaia';

  @override
  String get themeLight => 'Gai Argia';

  @override
  String get thisWallet => '#Kartera hau';

  @override
  String get to => 'Nori';

  @override
  String get toAddress => 'Helbidera';

  @override
  String get tooManyFailedAttempts => 'Huts gehigi saiatu dira desblokeatzeko.';

  @override
  String get totalValue => 'Balio Osoa';

  @override
  String get transactionId => 'Transakzio ID';

  @override
  String get transactionsUppercase => 'TRANSAKZIOAK';

  @override
  String get transfer => 'Transferentzia';

  @override
  String get transferClose => 'Sakatu edozein lekutan leihoa ixteko.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG behar bezala transferitu da zure QuantumDAG Mobile Karterera.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '$amount QDAG-ko saldoa duen kartera bat detektatu da.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Ukitu berretsi funtsak transferitzeko.\n';

  @override
  String get transferConfirmInfoThird =>
      'Baliteke transferentzia segundo batzuk behar izatea burutzeko.';

  @override
  String get transferError =>
      'Akats bat gertatu da transferentzian. Saiatu berriro geroago.';

  @override
  String get transferHeader => 'Funtsak transferitzea';

  @override
  String transferIntro(String button) {
    return 'Prozesu honek funtsak paperezko kartera batetik zure QuantumDAG Mobile Kartera transferituko ditu. \n\nSakatu \"$button\" botoia hasteko.';
  }

  @override
  String get transferLoading => 'Bidaltzen';

  @override
  String get transferManualHint => 'Mesedez, sartu behean hazia.';

  @override
  String get transferNoFunds => 'Hazi honek ez du QDAGrik';

  @override
  String get transferQrScanError => 'QR kode honek ez du baliozko hazirik.';

  @override
  String get transferQrScanHint =>
      'Eskaneatu QuantumDAG \nhazia edo giltza pribatu bat';

  @override
  String get unconfirmed => 'Baieztatu gabe';

  @override
  String get notAccepted => 'ez da onartu';

  @override
  String get accepted => 'onartuta';

  @override
  String get unknown => 'ezezaguna';

  @override
  String get unlock => 'desblokeatu';

  @override
  String get unlockBiometrics => 'Autentifikatu kartera desblokeatzeko';

  @override
  String get unlockPin => 'Sartu PIN zenbakia kartera desblokeatzeko';

  @override
  String get utxosUppercase => 'UTXOak';

  @override
  String get viewAddress => 'Helbidea Ikusi';

  @override
  String get viewTransaction => 'Transakzioa Ikusi';

  @override
  String get walletAddresses => 'Karteraren Helbideak';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Helbidearen izena';

  @override
  String get walletNameDescription => 'Sartu izen bat zure helbidearentzat';

  @override
  String get walletNameHint => 'Helbidearen Izena';

  @override
  String get walletSetupAddressDiscovery => 'Helbideen aurkikuntza martxan';

  @override
  String get walletSetupMessage => 'Diru kartera konfiguratzen';

  @override
  String get walletsTitle => 'Karterak';

  @override
  String get warning => 'Abisua';

  @override
  String welcomeMessage(String version) {
    return 'Ongi etorri!\n\nHau da $version QuantumDAG Mobile-en bertsioa - QuantumDAG-ren mugikorren kartera';
  }

  @override
  String get welcomeText =>
      'Ongi etorri QuantumDAG Mobile-era. Hasteko, diru kartera berri bat sor dezakezu edo lehendik dagoen bat inporta dezakezu.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutuak',
      one: '1 minutu',
    );
    return 'Gero eta $_temp0';
  }

  @override
  String get yes => 'Bai';

  @override
  String get yesButton => 'Bai';

  @override
  String get yesUppercase => 'BAI';

  @override
  String get nodeNotSyncedException => 'Nodoa ez dago sinkronizatuta';

  @override
  String get nodeNoUTXOIndexException => 'Nodoak ez du UTXO indizerik';

  @override
  String get nodeSecureConnection => 'Secure connection';

  @override
  String get qdagUriInvalid => 'QuantumDAG URI baliogabea';

  @override
  String get compoundUtxos => 'Transakzio konposatuak';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'UTXO txiki asko dituzu. Bateratzeak hauek UTXO handiago gutxiagotan elkartuko ditu, etorkizuneko bidalketak azkarragoak izan daitezen eta baliteke kuota txikiagoak behar izatea. Honek transakzio bat edo gehiago sortzen ditu eta sare-tasak sortzen dira.';

  @override
  String get compoundUtxosDescription => 'Konbinatu hainbat UTXO bakarrean';

  @override
  String get compoundUtxosConfirmation => 'Transakzio konposatu?';

  @override
  String get compoundingUtxos => 'Konposaketa-eragiketak';

  @override
  String get compoundingMessage => 'Itxaron mesedez...';

  @override
  String get compoundSuccess => 'konposizioa behar bezala egin da';

  @override
  String get compoundFailure => 'Ezin izan dira konposatu transakzioak';

  @override
  String get compoundTooFewUtxos => 'Gutxienez bi UTXO behar dira';

  @override
  String get balance => 'Balantzea';

  @override
  String get maxSend => 'Gehienezko bidalketa';

  @override
  String get compoundUppercased => 'KONPOSATU';

  @override
  String get closeUppercased => 'ITXI';

  @override
  String get scanMoreAddresses => 'Eskaneatu helbide gehiago bilatzeko';

  @override
  String get addressDiscovery => 'Helbidea aurkitzea';

  @override
  String get scanningTitle => 'Eskaneatzen';

  @override
  String get scanningDescription => 'Helbide berriak bilatzen...';

  @override
  String get scanMore => 'GEHIAGO ESKANEATU';

  @override
  String get scanFailedMessage =>
      'Ezin izan da eskaneatu. Saiatu berriro geroago';

  @override
  String get indexHeader => 'Aurkibidea';

  @override
  String get currentIndex => 'Oraingoa';

  @override
  String get scannedIndex => 'Eskaneatuta';

  @override
  String get newIndex => 'Berria';

  @override
  String get addressFilterDialogTitle => 'Helbide-iragazkia';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Ikusi helbide guztiak';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Ikusi helbideak saldoarekin';

  @override
  String get importOption24WordsTitle => 'Inportatu 24 hitz esaldi sekretua';

  @override
  String get importOption24WordsDescription =>
      'Cli Wallet eta Ledger-ekin bateragarria';

  @override
  String get importOption12WordsTitle => 'Inportatu 12 hitz esaldi sekretua';

  @override
  String get importOption12WordsDescription =>
      'Web Wallet eta KDX-rekin bateragarria';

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
  String get importOptionKpubTitle =>
      'Inportatu zorroa ikusteko moduan bakarrik';

  @override
  String get importOptionKpubDescription =>
      'Kontrolatu diru-zorro baten saldoa eta transakzioak gako publiko hedatua erabiliz';

  @override
  String get importKpub => 'Inportatu zorroa ikusteko moduan bakarrik';

  @override
  String get importKpubHint => 'Mesedez, sartu zure gako publiko hedatua.';

  @override
  String get importKpubClipboardError =>
      'Arbeleko edukia ez da baliozko gako publiko hedatua';

  @override
  String get importKpubQrCodeError =>
      'QR kodeak ez du baliozko gako publiko hedatua';

  @override
  String get importKpubInvalidMessage =>
      'Mesedez, egiaztatu zure gako publiko hedatua behar bezala sartu dela!';

  @override
  String get receiveAddressListEmpty =>
      'Jasotzeko helbide-zerrenda hutsik dago';

  @override
  String get changeAddressListEmpty => 'Aldatu helbideen zerrenda hutsik dago';

  @override
  String get hintAddressListEmpty =>
      'Egiaztatu helbide-iragazkia goiko eskuineko izkinan';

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
