// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get account => 'Cont';

  @override
  String get accounts => 'Conturi';

  @override
  String get ackBackedUp =>
      'Ești sigur/ă că ai salvat formula secretă ori seed-ul portofelului?';

  @override
  String get add => 'Adaugă';

  @override
  String get addAccount => 'Adaugă cont';

  @override
  String get addContact => 'Adaugă contact';

  @override
  String get addNode => 'Adaugă notă';

  @override
  String get addNodeFailed => 'Adăugare eșuată a nodului QuantumDAG';

  @override
  String addNodeFailedMessage(String error) {
    return 'Eroare: $error';
  }

  @override
  String get addNodeSuccess => 'Nodul a fost adăugat cu succes';

  @override
  String get addingNodeMessage =>
      'Vă rugăm să așteptați cât se contactează nodul';

  @override
  String get addingNodeTitle => 'Se adaugă nodul';

  @override
  String get address => 'Adresă';

  @override
  String get addressCopied => 'Adresă copiată';

  @override
  String get addressCopiedFailed => 'Adresa nu a putut fi copiată';

  @override
  String get addressHint => 'Introdu adresa';

  @override
  String get addressMising => 'Introduceți o Adresă';

  @override
  String get addressShare => 'Distribuie Adresa';

  @override
  String get qdagUriCopied => 'QuantumDAG URI a fost copiat';

  @override
  String get qdagUriCopyFailed => 'QuantumDAG URI nu a putut fi copiat';

  @override
  String get advancedHeader => 'Avansat';

  @override
  String get amount => 'Cantitate';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Cantitate $amount $coin';
  }

  @override
  String get amountMissing => 'Introduceți o sumă';

  @override
  String get amountZero => 'Cantitatea nu poate fi zero';

  @override
  String get areYouSure => 'Sunteți sigur?';

  @override
  String get authBiometricMessage =>
      'Autentificați-vă pentru a adăuga portofelul';

  @override
  String get authMethod => 'Metoda de Autentificare';

  @override
  String get authPinMessage =>
      'Introduceți codul PIN pentru a adăuga portofelul';

  @override
  String get autoLockHeader => 'Blocare automată';

  @override
  String get available => 'Disponibil';

  @override
  String get backupConfirmButton => 'Am salvat-o într-un loc sigur';

  @override
  String get backupSecretPhrase => 'Backup formulă secretă';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biometria';

  @override
  String get blockExplorer => 'Explorator de blocuri';

  @override
  String get cancel => 'Anulare';

  @override
  String get change => 'Schimbare';

  @override
  String get changeAddress => 'Modifică adresa';

  @override
  String get changeAddressCopied => 'Modificarea adresei a fost copiată';

  @override
  String get changeIndex => 'Modifică indexul';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Modifică $addressIndex';
  }

  @override
  String get checkCameraPermission =>
      'Vă rugăm să verificați permisiunile camerei foto';

  @override
  String get clipboardEmpty => 'Clipboard-ul este gol';

  @override
  String get close => 'Închide';

  @override
  String get confirm => 'Confirmare';

  @override
  String get confirmPasswordHint => 'Confirmă parola';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmări';
  }

  @override
  String get confirmed => 'confirmat';

  @override
  String get confirming => 'în confirmare';

  @override
  String contactAdded(String contactName) {
    return '$contactName a fost adăugat la contacte';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresa copiată';
  }

  @override
  String get contactExists => 'Contactul deja există';

  @override
  String get contactHeader => 'Contact';

  @override
  String get contactInvalid => 'Nume de Contact invalid';

  @override
  String get contactNameHint => 'Introdu un nume @';

  @override
  String get contactNameMissing => 'Alege un Nume pentru acest Contact';

  @override
  String contactRemoved(String contactName) {
    return '$contactName a fost șters din lista contactelor!';
  }

  @override
  String get contactsHeader => 'Contacte';

  @override
  String get contactsImportErr => 'Importarea contactelor a eșuat';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Am importat $noContacts contacte';
  }

  @override
  String get copied => 'Copiat';

  @override
  String get copy => 'Copiere';

  @override
  String get copyAddress => 'Copiază adresa';

  @override
  String get copyErrorButton => 'Copiaza eroarea';

  @override
  String get createAPasswordHeader => 'Creați o parolă.';

  @override
  String get createPasswordFirstParagraph =>
      'Puteți adauga o parolă pentru a spori securitatea portofelului.';

  @override
  String get createPasswordHint => 'Creează parola';

  @override
  String get createPasswordSecondParagraph =>
      'Parola este opțională, portofelul este protejat indiferent de către codul PIN sau datele biometrice.';

  @override
  String get createPasswordSheetHeader => 'Creează';

  @override
  String get currency => 'Valută';

  @override
  String get defaultAccountName => 'Adresa 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Primește $addressIndex';
  }

  @override
  String get defaultWalletName => 'Portofelul meu';

  @override
  String get disablePasswordSheetHeader => 'Dezactivează';

  @override
  String get disablePasswordSuccess => 'Parola a fost dezactivată';

  @override
  String get disableWalletPassword => 'Dezactivați parola portofelului';

  @override
  String get doContinue => 'Continuă';

  @override
  String get dontShowAgain => 'Nu arăta din nou';

  @override
  String get emptyCardIntroUtxos =>
      'Aceasta este fila UTXO. Toate UTXO-urile din portofelul tău vor apărea aici';

  @override
  String get emptyResult => 'Rezultatul este gol';

  @override
  String get emptyWalletName =>
      'Numele portofelului nu poate rămâne necompletat';

  @override
  String get encryptionFailedError => 'Setarea parolei a eșuat';

  @override
  String get enterAddress => 'Introdu adresa';

  @override
  String get enterAmount => 'Introdu suma';

  @override
  String get enterNote => 'Introdu nota';

  @override
  String get enterPasswordHint => 'Introdu parola';

  @override
  String get errorMessageCopied =>
      'Mesajul de eroare a fost copiat în clipboard';

  @override
  String get exampleCardIntro =>
      'Bine ai venit! Odată ce primești sau trimiți QDAG, tranzacțiile vor fi afișate aici.';

  @override
  String get export => 'Exportă';

  @override
  String get fee => 'Taxă';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Taxă $amount $coin';
  }

  @override
  String get feeTitle => 'TAXĂ';

  @override
  String get fetchingTransactions => 'Tranzactiile sunt în curs de primire';

  @override
  String get fingerprintSeedBackup =>
      'Autentifică-te pentru a efectua back-up-ul cuvintelor secrete.';

  @override
  String get goBackButton => 'Înapoi';

  @override
  String get gotItButton => 'Am înțeles!';

  @override
  String get import => 'Importă';

  @override
  String get importSecretPhrase => 'Importare formulă secretă';

  @override
  String get importSecretPhraseHint =>
      'Introduceți fraza de 24 de cuvinte mai jos. Fiecare cuvânt trebuie să fie separat printr-un spațiu.';

  @override
  String get importSecretPhraseHintCombo =>
      'Te rog să introduci cele 12 sau 24 cuvinte secrete mai jos.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Te rog să introduci cele 12 cuvinte secrete mai jos.';

  @override
  String get importWallet => 'Importă portofelul';

  @override
  String get importWalletDescription => 'Selectează o opțiune de mai jos.';

  @override
  String get instantly => 'Instant';

  @override
  String get insufficientBalance => 'Fonduri insuficiente';

  @override
  String get insufficientBalanceDetails =>
      'Nu aveți destui QDAG pentru această tranzacție';

  @override
  String get invalidAddress => 'Adresa introdusă este invalidă';

  @override
  String get invalidAmount => 'Cantitate greșită';

  @override
  String get invalidChecksumMessage =>
      'Vă rugăm să verifcați dacă fraza secretă\neste introdusă corect!';

  @override
  String get invalidKpubMessage =>
      'Verifică dacă cheia ta publică extinsă este introdusă corect!';

  @override
  String get invalidDestinationAddress => 'Adresa destinatarului este greșită';

  @override
  String get invalidPassword => 'Parolă incorectă';

  @override
  String get qdagMobile => 'Portofelul QuantumDAG Mobile';

  @override
  String get language => 'Limba';

  @override
  String get loadingTransactions => 'Tranzacțiile se încarcă...';

  @override
  String get lockAppSetting => 'Autentificare la deschidere';

  @override
  String get locked => 'Închis';

  @override
  String get loggingOutMessage => 'Deconectare...';

  @override
  String get logout => 'Deconectare';

  @override
  String get logoutDialogContent =>
      'Sunteți sigur că doriți să vă deconectați de la acest portofel?';

  @override
  String get logoutOrSwitchWallet => 'Deconectare / Schimbare Portofel';

  @override
  String get manage => 'Administrare';

  @override
  String get manualEntry => 'Introducere manuală';

  @override
  String get networkHeader => 'Rețea';

  @override
  String get newAddress => 'Adresă nouă';

  @override
  String get newWallet => 'Portofel nou';

  @override
  String get nextButton => 'Continuă';

  @override
  String get no => 'Nu';

  @override
  String get noContactsExport => 'Nu există contacte pentru export';

  @override
  String get noContactsImport => ' Nu am gasit contacte pentru import';

  @override
  String get noQrCodeFound => 'Codul QR nu a fost găsit';

  @override
  String get noSkipButton => 'Sari peste';

  @override
  String get noUppercase => 'NU';

  @override
  String get nodeAddress => 'Nod QuantumDAG';

  @override
  String get nodeDeleteMessage => 'Sigur doriți să ștergeți?';

  @override
  String get nodeDeleteTitle => 'Ștergeți configurația nodului QuantumDAG?';

  @override
  String get nodeNameEmpty => 'Numele nodului nu poate rămâne necompletat';

  @override
  String get nodeNameHint => 'Introduceți numele nodului';

  @override
  String get nodeUrlHint => 'Introduceți URL-ul nodului';

  @override
  String get nodeUrlInvalid => 'URL-ul nodului este greșit';

  @override
  String get nodesSheetTitle => 'Noduri QuantumDAG';

  @override
  String get off => 'Dezactivate';

  @override
  String get on => 'Activate';

  @override
  String get paperWallet => 'Paper Wallet';

  @override
  String get passwordBlank => 'Parola nu poate fi goală';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Deschideți aplicația fără a mai introduce parola.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Această parolă va fi necesară pentru a deschide QuantumDAG Mobile.';

  @override
  String get passwordsDontMatch => 'Parolele nu corespund';

  @override
  String get pasteMnemonicError =>
      'Clipboard-ul nu conține o frază secretă validă';

  @override
  String get pending => 'în așteptare';

  @override
  String get pinConfirmError => 'PIN-urile nu corespund';

  @override
  String get pinConfirmTitle => 'Confirmă PIN-ul';

  @override
  String get pinCreateTitle => 'Creați un PIN cu 6 cifre';

  @override
  String get pinEnterTitle => 'Introdu PIN-ul';

  @override
  String get pinInvalid => 'PIN invalid';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup =>
      'Introdu PIN-ul pentru a vedea seed-ul portofelului.';

  @override
  String get preferences => 'Preferințe';

  @override
  String get qrInvalidAddress => 'Codul QR nu conține o adresă validă';

  @override
  String get qrInvalidSeed =>
      'Codul QR nu conține un seed sau private key valid';

  @override
  String get qrMnemonicError => 'Codul QR nu conține o formulă secretă corectă';

  @override
  String get receive => 'Primește';

  @override
  String get receiveAddress => 'Adresa destinatarului';

  @override
  String get receiveAddressCopied => 'Adresa destinatarului este copiată';

  @override
  String get receiveIndex => 'Indexul destinatarului';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Primește $addressIndex';
  }

  @override
  String get received => 'Ai primit';

  @override
  String get removeContact => 'Șterge contactul';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Dorești să elimini contactul $contactName?';
  }

  @override
  String get removeWalletAction => 'Șterge portofelul';

  @override
  String get removeWalletBiometricsMessage =>
      'Autentificați-vă pentru a șterge portofelul';

  @override
  String get removeWalletDetail =>
      'Ștergerea acestui portofel va înlătura de pe dspozitiv fraza secretă și toate datele refertoare la acest portofel. Dacă fraza secretă nu a fost salvată de Dvs., nu veți putea accesa acest portofel niciodată. ';

  @override
  String get removeWalletPinMessage =>
      'Introduceți codul PIN pentru a șterge portofelul';

  @override
  String get removeWalletReassurance =>
      'Atât timp cât ați salvat faza secretă, nu aveți de ce sa vă faceți griji. ';

  @override
  String get requireAPasswordToOpenHeader =>
      'Doriți să setați o parolă pentru a deschide QuantumDAG Mobile?';

  @override
  String get restartSetupButton => 'Reporniți configurarea';

  @override
  String get scanQrCode => 'Scanare cod QR';

  @override
  String get scanQrCodeError => 'Codul QR nu a putut fi analizat';

  @override
  String get secretInfo =>
      'În continuare, veți vedea formula secretă a portofelului. Aceasta este o parolă care permite accesul la fonduri. Este vital să fie notată într-un caiet și să nu fie arătată vreodată nimănui.';

  @override
  String get secretInfoHeader => 'Siguranța înainte de toate!';

  @override
  String get secretPhrase => 'Formula secretă';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Dacă vă pierdeți dispozitivul sau dezinstalați aplicația, aveți nevoie de seed sau de formula secretă pentru a recupera fondurile!';

  @override
  String get securityHeader => 'Securitate';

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
  String get seedInvalid => 'Seed invalid';

  @override
  String get send => 'Trimite';

  @override
  String get sendConfirm => 'Trimite';

  @override
  String get sendError => 'A apărut o eroare. Încercați din nou mai târziu.';

  @override
  String get sendNote => 'NOTĂ';

  @override
  String get sendToAddressTitle => 'Către';

  @override
  String get sendTxProgressDescription =>
      'Vă rugăm să așteptați cât se timp se efectuează tranzacția';

  @override
  String get sendTxProgressTitle => 'Se efectuează tranzacția';

  @override
  String get sending => 'Trimitere...';

  @override
  String get sent => 'Trimis';

  @override
  String get sentTo => 'Trimis către';

  @override
  String get setPassword => 'Setează parola';

  @override
  String get setPasswordSuccess => 'Parola a fost setată cu succes';

  @override
  String get setWalletPassword => 'Setați o parolă portofelului';

  @override
  String get settingsHeader => 'Setări';

  @override
  String get settingsTransfer => 'Încarcă din Paper Wallet';

  @override
  String get setupFailedMessage => 'Ceva nu a mers bine';

  @override
  String get shareQdagMobile => 'Distribuie QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Verifică portofelul QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Descoperă QuantumDAG Mobile - Portofelul mobil QDAG.\nWebsite - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Ceva nu a mers bine';

  @override
  String get systemDefault => 'Limba implicită';

  @override
  String get tapToHide => 'Apăsați pentru a ascunde';

  @override
  String get tapToReveal => 'Apăsați pentru a afișa';

  @override
  String get themeDark => 'Aspect întunecat';

  @override
  String get themeHeader => 'Aspect';

  @override
  String get themeLight => 'Aspect deschis';

  @override
  String get thisWallet => '#Acest Portofel';

  @override
  String get to => 'Către';

  @override
  String get toAddress => 'Către adresa';

  @override
  String get tooManyFailedAttempts =>
      'Prea multe încercări de deblocare eșuate.';

  @override
  String get totalValue => 'Valoare totală';

  @override
  String get transactionId => 'ID-ul tranzacției';

  @override
  String get transactionsUppercase => 'TRANZACȚII';

  @override
  String get transfer => 'Transferă';

  @override
  String get transferClose =>
      'Apăsați oriunde pentru a închide această fereastră.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG au fost transferate cu succes în portofelul dvs. QuantumDAG Mobile.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Un portofel cu un sold de $amount QDAG a fost găsit.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Apăsați pentru a confirma transferul.\n';

  @override
  String get transferConfirmInfoThird =>
      'Transferul poate dura câteva secunde.';

  @override
  String get transferError =>
      'A avut loc o eroare în timpul transferului. Vă rugăm să încercați din nou mai târziu.';

  @override
  String get transferHeader => 'Transferă Fonduri';

  @override
  String transferIntro(String button) {
    return 'Acest proces va transfera fondurile dintr-un Paper Wallet către contul dvs. QuantumDAG Mobile.\n\nAtingeți butonul \"$button\" pentru a începe.';
  }

  @override
  String get transferLoading => 'Se transferă...';

  @override
  String get transferManualHint => 'Introduceți seed-ul mai jos.';

  @override
  String get transferNoFunds => 'Acest seed nu conține QDAG.';

  @override
  String get transferQrScanError => 'Acest cod QR nu conține un seed valid.';

  @override
  String get transferQrScanHint =>
      'Scanați un seed pentru QDAG\n sau un private key';

  @override
  String get unconfirmed => 'neconfirmat';

  @override
  String get notAccepted => 'neacceptat';

  @override
  String get accepted => 'acceptat';

  @override
  String get unknown => 'necunoscut';

  @override
  String get unlock => 'Deblochează';

  @override
  String get unlockBiometrics =>
      'Autentificaţi-vă pentru a debloca QuantumDAG Mobile';

  @override
  String get unlockPin =>
      'Introduceți codul PIN pentru a debloca QuantumDAG Mobile';

  @override
  String get utxosUppercase => 'UTXO-uri';

  @override
  String get viewAddress => 'Vezi adresa';

  @override
  String get viewTransaction => 'Vezi tranzacția';

  @override
  String get walletAddresses => 'Adresele portofelelor';

  @override
  String get walletAddress => 'Adresa Portofelului';

  @override
  String get walletName => 'Numele portofelului';

  @override
  String get walletNameDescription =>
      'Introduceți un nume pentru portofelul Dvs.';

  @override
  String get walletNameHint => 'Numele Portofelului';

  @override
  String get walletSetupAddressDiscovery => 'Descoperă adresa de rulare';

  @override
  String get walletSetupMessage => 'Setează portofelul';

  @override
  String get walletsTitle => 'Portofele';

  @override
  String get warning => 'Avertisment';

  @override
  String welcomeMessage(String version) {
    return 'Bine ați venit!\n\nAceasta este versunea $version a QuantumDAG Mobile - portofelului mobil pentru QuantumDAG';
  }

  @override
  String get welcomeText =>
      'Bine ai venit! Pentru a continua, creează un portofel nou sau importă unul deja existent.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minute',
      one: '1 minut',
    );
    return 'După $_temp0';
  }

  @override
  String get yes => 'Da';

  @override
  String get yesButton => 'Da';

  @override
  String get yesUppercase => 'DA';

  @override
  String get nodeNotSyncedException => 'Nodul nu este sincronizat';

  @override
  String get nodeNoUTXOIndexException => 'Nodul nu are un index UTXO.';

  @override
  String get nodeSecureConnection => 'Conexiune securizată';

  @override
  String get qdagUriInvalid => 'Adresa URL QuantumDAG este invalidă';

  @override
  String get compoundUtxos => 'Agrega tranzacțiile';

  @override
  String get compoundRequired => 'Compus este necesar';

  @override
  String get compoundRequiredDescription =>
      'Ai multe ieșiri necheltuite mici. Consolidarea le va contopi în mai puține UTXO-uri mai mari, astfel încât trimitările viitoare să fie mai rapide și să poată necesita comisioane mai mici. Aceasta creează una sau mai multe tranzacții și implică plata comisioanelor rețelei.';

  @override
  String get compoundUtxosDescription =>
      'Combină mai multe tranzacții in una singură';

  @override
  String get compoundUtxosConfirmation => 'Agregare tranzacții?';

  @override
  String get compoundingUtxos => 'Tranzacțiile se agregă';

  @override
  String get compoundingMessage => 'Te rog să astepți...';

  @override
  String get compoundSuccess => 'Agregare cu succes';

  @override
  String get compoundFailure => 'Eroare la agregarea tranzacțiilor.';

  @override
  String get compoundTooFewUtxos => 'Cel putin două UTXOs sunt necesare';

  @override
  String get balance => 'Balanță';

  @override
  String get maxSend => 'Trimite Max';

  @override
  String get compoundUppercased => 'AGREGĂ';

  @override
  String get closeUppercased => 'ÎNCHIDE';

  @override
  String get scanMoreAddresses => 'Scanează pentru mai multe adrese';

  @override
  String get addressDiscovery => 'Explorează adresa';

  @override
  String get scanningTitle => 'Scanare';

  @override
  String get scanningDescription => 'Se scanează pentru noi adrese...';

  @override
  String get scanMore => 'SCANEAZĂ MAI MULT';

  @override
  String get scanFailedMessage => 'Scanarea a eșuat, încearca mai târziu';

  @override
  String get indexHeader => 'Index';

  @override
  String get currentIndex => 'Curent';

  @override
  String get scannedIndex => 'Scanat';

  @override
  String get newIndex => 'Nou';

  @override
  String get addressFilterDialogTitle => 'Filtru Adresă';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Vezi toate Adresele';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Vezi Adresele cu sold';

  @override
  String get importOption24WordsTitle => 'Importă cele 24 cuvinte secrete';

  @override
  String get importOption24WordsDescription =>
      'Compatibil cu Portofel Cli si Ledger';

  @override
  String get importOption12WordsTitle => 'Importă cele 12 cuvinte secrete';

  @override
  String get importOption12WordsDescription =>
      'Compatibil cu Web Wallet și KDX';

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
  String get importOptionKpubTitle => 'Importă Portofelul Watch Only';

  @override
  String get importOptionKpubDescription =>
      'Monitorizați soldul și tranzacțiile unui portofel folosind o cheie publică extinsă';

  @override
  String get importKpub => 'Importă Portofelul Watch Only';

  @override
  String get importKpubHint => 'Te rog să introduci cheia ta publica extinsă.';

  @override
  String get importKpubClipboardError =>
      'Conținutul clipboard-ului nu este o cheie publică extinsă validă';

  @override
  String get importKpubQrCodeError =>
      'Codul QR nu conține o cheie publică extinsă validă';

  @override
  String get importKpubInvalidMessage =>
      'Te rog să verifici dacă cheia ta publica extinsă este introdusă corect!';

  @override
  String get receiveAddressListEmpty =>
      'Lista de adrese pentru primire este goală';

  @override
  String get changeAddressListEmpty =>
      'Modificarea listei de adresa este goală';

  @override
  String get hintAddressListEmpty =>
      'Verificati filtrul de adrese din colțul din dreapta sus';

  @override
  String get invalidSecretPhrase => 'Fraza secreta este invalidă';

  @override
  String get invalidSecretPhraseDetails =>
      'Fraza secretă introdusă are o sumă de verificare invalidă.';

  @override
  String get invalidSecretPhraseConfirmation => 'Înțeleg ce fac';

  @override
  String get contactSupport => 'Contactează Suport-ul';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Notă:';

  @override
  String get optionalLabel => '(Opțional)';

  @override
  String get getStarted => 'Începeți';

  @override
  String get selectAddress => 'Selectează Adresa';

  @override
  String get chooseReceiveAddress => 'Choose address';

  @override
  String get kpubTitle => 'Cheia Publică Extinsă';

  @override
  String get kpubAuth => 'Vezi Cheia Publică Extinsă';

  @override
  String get kpubDescription =>
      'Cheia publică extinsă poate fi folosită pentru a importa portofelul dvs. ca un portofel \'doar pentru vizualizare\'.';

  @override
  String get copyKpub => 'Copiază Kpub';

  @override
  String get kpubCopied => 'Cheia Publică Extinsă a fost copiată';

  @override
  String get kpubCopyFailed => 'Nu s-a putut copia Cheia Publică Extinsă';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Adresele portofelului $addressType au fost copiate în clipboard';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Nu s-au putut copia adresele portofelului $addressType';
  }

  @override
  String get txReport => 'Raport Tranzacție';

  @override
  String get txReportSubtitle =>
      'Obțineți fișierul CSV cu istoricul tranzacțiilor';

  @override
  String get txReportDetails =>
      'Generați un raport de tranzacții, în format CSV, care conține întregul istoric al tranzacțiilor portofelului.';

  @override
  String get txReportOptionIgnoreCompound => 'Ignorați tranzacțiile compuse';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'Ignorați tranzacțiile trimise către sine';

  @override
  String get txReportOptionRefreshTxs => 'Reîmprospătați tranzacțiile';

  @override
  String get txReportGenerate => 'Generează';

  @override
  String get txReportStatusRefreshing => 'Se reîmprospătează tranzacțiile';

  @override
  String get txReportStatusLoading => 'Se încarcă tranzacțiile';

  @override
  String get txReportStatusReady => 'Raportul de tranzacții este pregătit!';

  @override
  String get txReportGetReport => 'Obțineți Raportul';

  @override
  String get txReportDate => 'Data';

  @override
  String get txReportSentAmount => 'Sumă Trimisă';

  @override
  String get txReportSentCurrency => 'Monedă Trimisă';

  @override
  String get txReportReceivedAmount => 'Suma primită';

  @override
  String get txReportReceivedCurrency => 'Valuta primită';

  @override
  String get txReportFeeAmount => 'Suma taxei';

  @override
  String get txReportFeeCurrency => 'Suma Valutei';

  @override
  String get txReportLabel => 'Etichetă';

  @override
  String get txReportDescription => 'Descriere';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Notă';

  @override
  String get txReportLabelCost => 'cost';

  @override
  String get txReportFeeForCompound => 'Taxa pentru tranzacția compusă';

  @override
  String get txReportFeeForSelfSend =>
      'Taxa pentru a trimite către propriile adrese';

  @override
  String get txReportError => 'Eroare la generarea raportului';

  @override
  String txReportNoTxs(int numberOf) {
    return 'Au fost găsite $numberOf tranzacții.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs din $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Filtru de tranzacție';

  @override
  String get txFilterDialogOptionAllTxs => 'Arată toate Tranzacțiile';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Ascundeți tranzacțiile Coinbase care nu sunt acceptate';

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
