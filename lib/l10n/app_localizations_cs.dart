// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get account => 'Účet';

  @override
  String get accounts => 'Účty';

  @override
  String get ackBackedUp =>
      'Jste si jisti, že jste zálohovali svou tajnou frázi?';

  @override
  String get add => 'Přidat';

  @override
  String get addAccount => 'Přidat účet';

  @override
  String get addContact => 'Přidat kontakt';

  @override
  String get addNode => 'Přidat Uzel';

  @override
  String get addNodeFailed => 'Přidání QuantumDAG Uzlu selhalo';

  @override
  String addNodeFailedMessage(String error) {
    return 'Selhání: $error';
  }

  @override
  String get addNodeSuccess => 'Uzel Úspěšně Přidán';

  @override
  String get addingNodeMessage => 'Počkejte prosím, spojuji se s uzlem';

  @override
  String get addingNodeTitle => 'Přidávám Uzel';

  @override
  String get address => 'Adresa';

  @override
  String get addressCopied => 'Adresa zkopírována';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Zadejte adresu';

  @override
  String get addressMising => 'Prosím zadejte adresu';

  @override
  String get addressShare => 'Sdílet adresu';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Rozšířené';

  @override
  String get amount => 'Částka';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Částka $amount $coin';
  }

  @override
  String get amountMissing => 'Prosím zadejte částku';

  @override
  String get amountZero => 'Částka nemůže být nula';

  @override
  String get areYouSure => 'Jste si jistí?';

  @override
  String get authBiometricMessage => 'Pro přidání Peněženky Ověřte';

  @override
  String get authMethod => 'Metoda ověření';

  @override
  String get authPinMessage => 'Pro přidání Peněženky zadejte PIN';

  @override
  String get autoLockHeader => 'Automaticky zamknout';

  @override
  String get available => 'Dostupný';

  @override
  String get backupConfirmButton => 'Zálohoval jsem to';

  @override
  String get backupSecretPhrase => 'Zálohovat tajnou frázi';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biometrie';

  @override
  String get blockExplorer => 'Průzkumník bloků';

  @override
  String get cancel => 'Zrušit';

  @override
  String get change => 'Změnit';

  @override
  String get changeAddress => 'Změnit Adresu';

  @override
  String get changeAddressCopied => 'Změna Adresy Zkopírována';

  @override
  String get changeIndex => 'Index Změny';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Změnit $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Zkontrolujte prosím přístupy kamery';

  @override
  String get clipboardEmpty => 'Schránka je prázdná';

  @override
  String get close => 'Zavřít';

  @override
  String get confirm => 'Potvrdit';

  @override
  String get confirmPasswordHint => 'Potvrďte heslo';

  @override
  String confirmations(String confirmations) {
    return '$confirmations potvrzení';
  }

  @override
  String get confirmed => 'potvrzeno';

  @override
  String get confirming => 'potvrzuji';

  @override
  String contactAdded(String contactName) {
    return '$contactName přidán do kontaktů.';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresa zkopírována';
  }

  @override
  String get contactExists => 'Kontakt Již Existuje.';

  @override
  String get contactHeader => 'Kontakt';

  @override
  String get contactInvalid => 'Neplatné Jméno Kontaktu';

  @override
  String get contactNameHint => 'Zadejte jméno @';

  @override
  String get contactNameMissing => 'Zadejte nové jméno pro tento kontakt';

  @override
  String contactRemoved(String contactName) {
    return '$contactName byl úspěšně odstraněn z kontaktů!';
  }

  @override
  String get contactsHeader => 'Kontakty';

  @override
  String get contactsImportErr => 'Import kontaktů se nezdařil';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Úspěšně importovány $noContacts kontakty ';
  }

  @override
  String get copied => 'Zkopírováno';

  @override
  String get copy => 'Kopírovat';

  @override
  String get copyAddress => 'Kopírovat adresu';

  @override
  String get copyErrorButton => 'Chyba Kopírování';

  @override
  String get createAPasswordHeader => 'Vytvořte si heslo.';

  @override
  String get createPasswordFirstParagraph =>
      'Můžete si vytvořit heslo a lépe tak zabezpečit svou peněženku';

  @override
  String get createPasswordHint => 'Vytvořit heslo';

  @override
  String get createPasswordSecondParagraph =>
      'Heslo je volitelné a vaše peněženka bude bez ohledu na to chráněna vaším PIN kódem nebo biometrickými údaji.';

  @override
  String get createPasswordSheetHeader => 'Vytvořit';

  @override
  String get currency => 'Měna';

  @override
  String get defaultAccountName => 'Adresa 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Přijmout $addressIndex';
  }

  @override
  String get defaultWalletName => 'Má Peněženka';

  @override
  String get disablePasswordSheetHeader => 'Znemožnit';

  @override
  String get disablePasswordSuccess => 'Heslo bylo úspěšně znemožněno';

  @override
  String get disableWalletPassword => 'Znemožnit heslo peněženky';

  @override
  String get doContinue => 'Pokračovat';

  @override
  String get dontShowAgain => 'Znovu Neukazovat';

  @override
  String get emptyCardIntroUtxos =>
      'Toto je záložka UTXO. Všechna UTXO ve Vaší peněžence se objeví zde';

  @override
  String get emptyResult => 'Výsledek Prázdný';

  @override
  String get emptyWalletName => 'Název Peněženky nemůže být prázdný';

  @override
  String get encryptionFailedError =>
      'Nastavení hesla k peněžence se nezdařilo';

  @override
  String get enterAddress => 'Zadejte Adresu';

  @override
  String get enterAmount => 'Zadejte Částku';

  @override
  String get enterNote => 'Zadejte Poznámku';

  @override
  String get enterPasswordHint => 'Zadejte vaše heslo';

  @override
  String get errorMessageCopied => 'Kód chyby zkopírován do schránky';

  @override
  String get exampleCardIntro =>
      'Toto je záložka transakcí. Jakmile pošleš nebo obdržíš QDAG, ukáže se to zde:';

  @override
  String get export => 'Exportovat';

  @override
  String get fee => 'Poplatek';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Poplatek $amount $coin';
  }

  @override
  String get feeTitle => 'POPLATEK';

  @override
  String get fetchingTransactions => 'Přivádím Transakce';

  @override
  String get fingerprintSeedBackup => 'Ověřte se pro zálohu Tajné Fráze.';

  @override
  String get goBackButton => 'Zpět';

  @override
  String get gotItButton => 'Rozumím!';

  @override
  String get import => 'Importovat';

  @override
  String get importSecretPhrase => 'Importovat tajnou frázi';

  @override
  String get importSecretPhraseHint =>
      'Níže prosím zadejte svoji 24-slovní tajnou frázi. ';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Importovat pěněženku';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Ihned';

  @override
  String get insufficientBalance => 'Nedostatečný zůstatek';

  @override
  String get insufficientBalanceDetails =>
      'Nemáte dostatek QDAG pro provedení této transakce';

  @override
  String get invalidAddress => 'Zadaná adresa je neplatná';

  @override
  String get invalidAmount => 'Neplatná Částka';

  @override
  String get invalidChecksumMessage =>
      'Zkontrolujte prosím, zda je Vaše Tajná Fráze \nzadána správně!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Neplataná Doručovací Adresa';

  @override
  String get invalidPassword => 'Neplatné Heslo';

  @override
  String get qdagMobile => 'Peněženka QuantumDAG Mobile';

  @override
  String get language => 'Jazyk';

  @override
  String get loadingTransactions => 'Nahrávám Transakce...';

  @override
  String get lockAppSetting => 'Ověřit při Spuštění';

  @override
  String get locked => 'Zamčeno';

  @override
  String get loggingOutMessage => 'Odhlašuji...';

  @override
  String get logout => 'Odhlásit';

  @override
  String get logoutDialogContent =>
      'Opravdu se chcete odhlásit z této peněženky?';

  @override
  String get logoutOrSwitchWallet => 'Odhlásit / Přepnout Peněženku';

  @override
  String get manage => 'Spravovat';

  @override
  String get manualEntry => 'Ruční zadání';

  @override
  String get networkHeader => 'Síť';

  @override
  String get newAddress => 'Nová Adresa';

  @override
  String get newWallet => 'Nová Peněženka';

  @override
  String get nextButton => 'Další';

  @override
  String get no => 'Ne';

  @override
  String get noContactsExport => 'Neexistují žádné kontakty k exportu.';

  @override
  String get noContactsImport => 'Žádné nové kontakty k importu.';

  @override
  String get noQrCodeFound => 'Žádný QR kód nenalezen';

  @override
  String get noSkipButton => 'Ne, přeskočit';

  @override
  String get noUppercase => 'NO';

  @override
  String get nodeAddress => 'QuantumDAG Uzel';

  @override
  String get nodeDeleteMessage => 'Jste si jisti, že to chcete smazat?';

  @override
  String get nodeDeleteTitle => 'Smazat nastavení QuantumDAG Uzlu?';

  @override
  String get nodeNameEmpty => 'Název Uzlu nemůže být prázdný';

  @override
  String get nodeNameHint => 'Přidat Název Uzlu';

  @override
  String get nodeUrlHint => 'Přidat URL Uzlu';

  @override
  String get nodeUrlInvalid => 'Neplatné URL Uzlu';

  @override
  String get nodesSheetTitle => 'QuantumDAG Uzly';

  @override
  String get off => 'Vypnout';

  @override
  String get on => 'Zapnout';

  @override
  String get paperWallet => 'Papírová Peněženka';

  @override
  String get passwordBlank => 'Heslo nemůže být prázdné';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Už nebudete potřebovat heslo pro otevření Peněženky.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Toto heslo bude vyžadováno k otevření Peněženky.';

  @override
  String get passwordsDontMatch => 'Hesla se neshodují';

  @override
  String get pasteMnemonicError => 'Zkopírovaný obsah není platná tajná fráze';

  @override
  String get pending => 'čekající';

  @override
  String get pinConfirmError => 'Piny se neshodují';

  @override
  String get pinConfirmTitle => 'Potvrdit Váš pin';

  @override
  String get pinCreateTitle => 'Vytvořte si 6-místný pin';

  @override
  String get pinEnterTitle => 'Zadejte pin';

  @override
  String get pinInvalid => 'Zadaný PIN je neplatný';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Zadejte PIN pro Zálohu Tajné Fráze';

  @override
  String get preferences => 'Předvolby';

  @override
  String get qrInvalidAddress => 'QR kód neobsahuje platnou cílovou adresu';

  @override
  String get qrInvalidSeed =>
      'QR kód neobsahuje platné jádro ani soukromý klíč';

  @override
  String get qrMnemonicError => 'QR neobsahuje platnou tajnou frázi';

  @override
  String get receive => 'Přijmout';

  @override
  String get receiveAddress => 'Příjmová Adresa';

  @override
  String get receiveAddressCopied => 'Příjmová Adresa Zkopírována';

  @override
  String get receiveIndex => 'Příjmový Index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Přijmout $addressIndex';
  }

  @override
  String get received => 'Přijato';

  @override
  String get removeContact => 'Odstranit kontakt';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Opravdu chcete odstranit $contactName?';
  }

  @override
  String get removeWalletAction => 'Odstranit Peněženku';

  @override
  String get removeWalletBiometricsMessage =>
      'Ověřte se pro odstranění Peněženky';

  @override
  String get removeWalletDetail =>
      'Odstranění této peněženky odstraní tajnou frázi a všechna na peněženku vázaná data z tohoto zařízení. Pokud jste si nezálohovali tajnou frázi, už se nikdy ke svým prostředkům nedostanete.';

  @override
  String get removeWalletPinMessage => 'Zadat PIN pro Odstranění Peněženky';

  @override
  String get removeWalletReassurance =>
      'Pokud jste si zálohovaly tajnou frázi, nemusíte se ničeho obávat.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Vyžadovat heslo k otevření této peněženky?';

  @override
  String get restartSetupButton => 'Restartovat Nastavení?';

  @override
  String get scanQrCode => 'Naskenovat QR kód';

  @override
  String get scanQrCodeError => 'Selhání rozebrání qr kódu';

  @override
  String get secretInfo =>
      'Na následující obrazovce uvidíte svoji tajnou frázi. Jedná se o heslo pro přístup k vašim finančním prostředkům. Je klíčové, abyste jej zálohovali a nikdy s nikým nesdíleli.';

  @override
  String get secretInfoHeader => 'Bezpečnost především!';

  @override
  String get secretPhrase => 'Tajná fráze';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Pokud ztratíte zařízení nebo odinstalujete aplikaci, budete potřebovat tajnou frázi nebo jádro, abyste mohli získat zpět své prostředky!';

  @override
  String get securityHeader => 'Zabezpečení';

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
  String get seedInvalid => 'Jádro je Neplatné';

  @override
  String get send => 'Poslat';

  @override
  String get sendConfirm => 'Poslat';

  @override
  String get sendError => 'Došlo k chybě. Zkuste to znovu.';

  @override
  String get sendNote => 'POZNÁMKA';

  @override
  String get sendToAddressTitle => 'Kam';

  @override
  String get sendTxProgressDescription =>
      'Prosím počkejte, než se transakce odešle';

  @override
  String get sendTxProgressTitle => 'Odesílám Transakci';

  @override
  String get sending => 'Poslat';

  @override
  String get sent => 'Odesláno';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Nastavit heslo';

  @override
  String get setPasswordSuccess => 'Heslo bylo úspěšně nastaveno';

  @override
  String get setWalletPassword => 'Nastavit heslo peněženky';

  @override
  String get settingsHeader => 'Nastavení';

  @override
  String get settingsTransfer => 'Načíst z Papírové Peněženky';

  @override
  String get setupFailedMessage => 'Něco se pokazilo';

  @override
  String get shareQdagMobile => 'Sdílet QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Vyzkoušet Peněženku QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Vyzkoušejte QuantumDAG Mobile - mobilní peněženka pro Kaspu. Web - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Něco se pokazilo';

  @override
  String get systemDefault => 'Výchozí systému';

  @override
  String get tapToHide => 'Klepnutím skryjete';

  @override
  String get tapToReveal => 'Klikněte pro odhalení';

  @override
  String get themeDark => 'Tmavý Motiv';

  @override
  String get themeHeader => 'Motiv';

  @override
  String get themeLight => 'Světlý Motiv';

  @override
  String get thisWallet => '#Tato Peněženka';

  @override
  String get to => 'Kam';

  @override
  String get toAddress => 'Na Adresu';

  @override
  String get tooManyFailedAttempts =>
      'Příliš mnoho neúspěšných pokusů o odemknutí.';

  @override
  String get totalValue => 'Celková Hodnota';

  @override
  String get transactionId => 'ID Transakce';

  @override
  String get transactionsUppercase => 'TRANSAKCE';

  @override
  String get transfer => 'Převést';

  @override
  String get transferClose => 'Klepnutím kamkoli zavřete okno.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG úspěšně převedeno do vaší peněženky QuantumDAG Mobile. \n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Byla nalezena peněženka se zůstatkem $amount QDAG. ';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Klepněte pro potvrzení převedení prostředků.\n';

  @override
  String get transferConfirmInfoThird =>
      'Dokončení přenosu může trvat několik sekund.';

  @override
  String get transferError =>
      'Během přenosu došlo k chybě. Prosím zkuste to znovu později.';

  @override
  String get transferHeader => 'Převést Prostředky';

  @override
  String transferIntro(String button) {
    return 'Tento proces přenese prostředky z papírové peněženky do vaší peněženky QuantumDAG Mobile. \n\n Začněte klepnutím na tlačítko \"$button\".';
  }

  @override
  String get transferLoading => 'Probíhá Přenos';

  @override
  String get transferManualHint => 'Zadejte jádro níže.';

  @override
  String get transferNoFunds => 'Toto jádro na sobě nemá žádné QDAG ';

  @override
  String get transferQrScanError => 'Tento QR kód neobsahuje platné jádro.';

  @override
  String get transferQrScanHint =>
      'Naskenujte QuantumDAG\njádro nebo soukromý klíč ';

  @override
  String get unconfirmed => 'nepotvrzená';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'Neznámá';

  @override
  String get unlock => 'Odemknout';

  @override
  String get unlockBiometrics => 'Ověřte a Odemkněte QuantumDAG Mobile';

  @override
  String get unlockPin => 'Zadejte PIN pro odemčení Peněženky';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Zobrazit Adresu';

  @override
  String get viewTransaction => 'Zobrazit Transakci';

  @override
  String get walletAddresses => 'Adresy Peněženky';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Název Peněženky';

  @override
  String get walletNameDescription => 'Zadejte název své peněženky';

  @override
  String get walletNameHint => 'Název Peněženky';

  @override
  String get walletSetupAddressDiscovery => 'Probíhá Odhalování Adres ';

  @override
  String get walletSetupMessage => 'Nastavuji Peněženku';

  @override
  String get walletsTitle => 'Peněženky';

  @override
  String get warning => 'Varování';

  @override
  String welcomeMessage(String version) {
    return 'Vítejte!\n\nToto je verze $version QuantumDAG Mobile Peněženky - mobilní peněženky pro Kaspu';
  }

  @override
  String get welcomeText =>
      'Vítejte v QuantumDAG Mobile. Nejprve můžete vytvořit novou peněženku nebo importovat stávající.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutách',
      one: '1 minutě',
    );
    return 'Po $_temp0';
  }

  @override
  String get yes => 'Ano';

  @override
  String get yesButton => 'Ano';

  @override
  String get yesUppercase => 'ANO';

  @override
  String get nodeNotSyncedException => 'Uzel není synchronizován';

  @override
  String get nodeNoUTXOIndexException => 'Uzel nemá UTXO index';

  @override
  String get nodeSecureConnection => 'Bezpečné spojení';

  @override
  String get qdagUriInvalid => 'Invalid QuantumDAG URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'Máte mnoho malých nevyužitých výstupů (UTXO). Konsolidace je sloučí do menšího počtu větších UTXO, takže budoucí platby budou rychlejší a mohou vyžadovat nižší poplatky. Tím vznikne jedna nebo více transakcí a budou účtovány síťové poplatky.';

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
