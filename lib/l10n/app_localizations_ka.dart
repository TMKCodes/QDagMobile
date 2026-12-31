// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get account => 'პირადი ანგარიში';

  @override
  String get accounts => 'პირადი ანგარიშები';

  @override
  String get ackBackedUp =>
      'დარწმუნებული ხართ, რომ შექმენით თქვენი საიდუმლო ფრაზის სარეზერვო ასლი?';

  @override
  String get add => 'დამატება';

  @override
  String get addAccount => 'პირადი ანგარიშის დამატება';

  @override
  String get addContact => 'კონტაქტის დამატება';

  @override
  String get addNode => 'ნოუდის დამატება';

  @override
  String get addNodeFailed => 'ვერ მოხერხდა QuantumDAG-ს ნოუდის დამატება';

  @override
  String addNodeFailedMessage(String error) {
    return 'ვერ მოხერხდა: $error';
  }

  @override
  String get addNodeSuccess => 'ნოუდი წარმატებულად იქნა დამატებული';

  @override
  String get addingNodeMessage =>
      'გთხოვთ მოიცადოთ იქამდე სანამ ვუკავშირდებით ნოუდს';

  @override
  String get addingNodeTitle => 'ნოუდის დამატება';

  @override
  String get address => 'მისამართი';

  @override
  String get addressCopied => 'მისამართი დაკოპირებულია';

  @override
  String get addressCopiedFailed => 'მისამართის კოპირება ვერ მოხერხდა';

  @override
  String get addressHint => 'შეიყვანეთ მისამართი';

  @override
  String get addressMising => 'გთხოვთ შეიყვანოთ მისამართი';

  @override
  String get addressShare => 'მისამართის გაზიარება';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'სიღრმისეული';

  @override
  String get amount => 'ოდენობა';

  @override
  String amountConfirm(String amount, String coin) {
    return 'ოდენობა $amount $coin';
  }

  @override
  String get amountMissing => 'გთხოვთ შეიყვანოთ ოდენობა';

  @override
  String get amountZero => 'ოდენობა არ შეიძლება იყოს ნოლი';

  @override
  String get areYouSure => 'დარწმუნებული ხართ?';

  @override
  String get authBiometricMessage => 'ავთენტიფიკაცია საფულის დასამატებლად';

  @override
  String get authMethod => 'ავთეტიფიკაციის მეთოდი';

  @override
  String get authPinMessage => 'შეიყვანეთ პინ კოდი საფულის დასამატებლად';

  @override
  String get autoLockHeader => 'ავტომატური დაკეტვა';

  @override
  String get available => 'ხელმისაწვდომი';

  @override
  String get backupConfirmButton => 'მე შევქმენი სარეზერვო ასლი';

  @override
  String get backupSecretPhrase => 'საიდუმლო ფრაზის ბექაფი';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'ბიომეტრიკა';

  @override
  String get blockExplorer => 'ბლოკის მაძიებელი';

  @override
  String get cancel => 'გაუქმება';

  @override
  String get change => 'შეცვლა';

  @override
  String get changeAddress => 'მისამართის ცვლილება';

  @override
  String get changeAddressCopied => 'დაკოპირებული მისამართის ცვლილება';

  @override
  String get changeIndex => 'ინდექსის ცვლილება';

  @override
  String changeIndexParam(String addressIndex) {
    return 'ცვლილება $addressIndex';
  }

  @override
  String get checkCameraPermission => 'გთხოვთ, შეამოწმოთ კამერის ნებართვა';

  @override
  String get clipboardEmpty => 'ბუფერი ცარიელია';

  @override
  String get close => 'დახურვა';

  @override
  String get confirm => 'დადასტურება';

  @override
  String get confirmPasswordHint => 'პაროლის დასტური';

  @override
  String confirmations(String confirmations) {
    return '$confirmations დასტური';
  }

  @override
  String get confirmed => 'დადასტურდა';

  @override
  String get confirming => 'დასტურდება';

  @override
  String contactAdded(String contactName) {
    return '$contactName დამატებულია კონტაქტებში';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address მისამართი კოპირებულია';
  }

  @override
  String get contactExists => 'აღნიშნული კონტაქტი უკვე არსებობს';

  @override
  String get contactHeader => 'კონტაქტი';

  @override
  String get contactInvalid => 'არასწორი კონტაქტის დასახელება';

  @override
  String get contactNameHint => 'მიუთითეთ კონტაქტის სახელი @';

  @override
  String get contactNameMissing => 'აირჩიეთ დასახელება კონტაქტისთვის';

  @override
  String contactRemoved(String contactName) {
    return '$contactName ამოღებული იქნა კონტაქტების სიიდან!';
  }

  @override
  String get contactsHeader => 'კონტაქტები';

  @override
  String get contactsImportErr =>
      'დაფიქსირდა შეცდომა კონტაქტების იმპორტირებისას';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'წარმატებით დაიმპორტდა $noContacts კონტაქტები';
  }

  @override
  String get copied => 'დაკოპირდა';

  @override
  String get copy => 'დაკოპირება';

  @override
  String get copyAddress => 'მისამართის დაკოპირება';

  @override
  String get copyErrorButton => 'კოპირების შეცდომა';

  @override
  String get createAPasswordHeader => 'შექმენით პაროლი.';

  @override
  String get createPasswordFirstParagraph =>
      'თქვენ შეგიძლიათ შექმნათ პაროლი თქვენს საფულეზე დამატებითი უსაფრთხოების დასამატებლად.';

  @override
  String get createPasswordHint => 'შექმენით პაროლი';

  @override
  String get createPasswordSecondParagraph =>
      'პაროლი არჩევითია, თქვენი საფულე დაცული იქნება თქვენი PIN-ით ან ბიომეტრიით, მიუხედავად იმისა დააყენებთ თუ არა პაროლს.';

  @override
  String get createPasswordSheetHeader => 'შექმნა';

  @override
  String get currency => 'ვალუტა';

  @override
  String get defaultAccountName => 'მისამართი 1 ';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'მიღება $addressIndex';
  }

  @override
  String get defaultWalletName => 'ჩემი საფულე';

  @override
  String get disablePasswordSheetHeader => 'გამორთვა';

  @override
  String get disablePasswordSuccess => 'პაროლი გამორთულია';

  @override
  String get disableWalletPassword => 'საფულის პაროლის გამორთვა';

  @override
  String get doContinue => 'გაგრძელება';

  @override
  String get dontShowAgain => 'აღარ მაჩვენო';

  @override
  String get emptyCardIntroUtxos =>
      'ეს არის UTXO-ს გვერდი. ყველა UTXO თქვენს საფულეში გამოჩნდება აქ';

  @override
  String get emptyResult => 'ცარიელი შედეგი';

  @override
  String get emptyWalletName => 'საფულის დასახელება არ შეიძლება იყოს ცარიელი';

  @override
  String get encryptionFailedError => 'საფულის პაროლის დაყენება ვერ მოხერხდა';

  @override
  String get enterAddress => 'შეიყვანეთ მისამართი';

  @override
  String get enterAmount => 'შეიყვანეთ ოდენობა';

  @override
  String get enterNote => 'შეიყვანეთ ტექსტი';

  @override
  String get enterPasswordHint => 'შეიყვანეთ თქვენი პაროლი';

  @override
  String get errorMessageCopied => 'შეცდომის შეტყობინება კოპირებულია ბუფერში';

  @override
  String get exampleCardIntro =>
      'ეს არის ტრანზაქციების გვერდი. ტრანზაქციის გაგზავნის ან მიღების შემდეგ, იგი გამოჩნდება აქ.';

  @override
  String get export => 'ექსპორტი';

  @override
  String get fee => 'საკომისიო';

  @override
  String feeConfirm(String amount, String coin) {
    return 'საკომისიო $amount $coin';
  }

  @override
  String get feeTitle => 'საკომისიო';

  @override
  String get fetchingTransactions => 'ტრანზაქციის მიღება';

  @override
  String get fingerprintSeedBackup =>
      'გაიარეთ ავთენტიფიკაცია საიდუმლო ფრაზის სარეზერვო ასლის შესაქმნელად';

  @override
  String get goBackButton => 'უკან წასვლა';

  @override
  String get gotItButton => 'მიღებულია!';

  @override
  String get import => 'იმპორტი';

  @override
  String get importSecretPhrase => 'საიდუმლო ფრაზის იმპორტი';

  @override
  String get importSecretPhraseHint =>
      'გთხოვთ ქვემოთ შეიყვანოთ თქვენი 24 სიტყვიანი საიდუმლო ფრაზა';

  @override
  String get importSecretPhraseHintCombo =>
      'გთხოვთ შეიყვანოთ თქვენი 12 ან 24 სიტყვიანი საიდუმლო ფრაზა ქვემოთ.';

  @override
  String get importSecretPhraseHintLegacy =>
      'გთხოვთ შეიყვანოთ თქვენი 12 სიტყვიანი საიდუმლო ფრაზა ქვემოთ.';

  @override
  String get importWallet => 'საფულის იმპორტი';

  @override
  String get importWalletDescription => 'გთხოვთ აირჩიოთ ქვემოთმოცემული ოფცია.';

  @override
  String get instantly => 'მყისიერად';

  @override
  String get insufficientBalance => 'აკმარისი ბალანსი';

  @override
  String get insufficientBalanceDetails =>
      'თქვენ არ გაქვთ საკმარისი QDAG ამ ტრანზაქციისთვის';

  @override
  String get invalidAddress => 'შეყვანილი მისამართი იყო არასწორი';

  @override
  String get invalidAmount => 'არასწორი ოდენობა';

  @override
  String get invalidChecksumMessage =>
      'გთხოვთ შეამოწმოთ, რომ თქვენ მიერ შეყვანილი საიდუმლო ფრაზა\nშეყვანილია სწორად!';

  @override
  String get invalidKpubMessage =>
      'გთხოვთ შეამოწმოთ რომ თქვენი გაფართოებული საჯარო გასაღები შეყვანილია სწორად!';

  @override
  String get invalidDestinationAddress => 'არასწორი დანიშნულების მისამართი';

  @override
  String get invalidPassword => 'არასწორი პაროლი';

  @override
  String get qdagMobile => 'QuantumDAG Mobile საფულე';

  @override
  String get language => 'ენა';

  @override
  String get loadingTransactions => 'ტრანზაქციები იტვირთება...';

  @override
  String get lockAppSetting => 'ავთენტიფიკაცია გაშვებისას';

  @override
  String get locked => 'ჩაკეტილია';

  @override
  String get loggingOutMessage => 'გასვლა...';

  @override
  String get logout => 'გასვლა';

  @override
  String get logoutDialogContent =>
      'დარწმუნებული ხართ რომ გსურთ ამ საფულიდან გასვლა?';

  @override
  String get logoutOrSwitchWallet => 'გასვლა / საფულის ცვლილება';

  @override
  String get manage => 'მართვა';

  @override
  String get manualEntry => 'ხელით შეყვანა';

  @override
  String get networkHeader => 'ქსელ';

  @override
  String get newAddress => 'ახალი მისამართი';

  @override
  String get newWallet => 'ახალი საფულე';

  @override
  String get nextButton => 'შემდეგი';

  @override
  String get no => 'არა';

  @override
  String get noContactsExport => 'არ არის კონტაქტები ექსპორტისთვის';

  @override
  String get noContactsImport => 'არ არის კონტაქტები იმპორტისთვის';

  @override
  String get noQrCodeFound => 'QR კოდი არ იქნა ნაპოვნი';

  @override
  String get noSkipButton => 'არა, გამოტოვე';

  @override
  String get noUppercase => 'არა';

  @override
  String get nodeAddress => 'QuantumDAG-ს ნოუდი ';

  @override
  String get nodeDeleteMessage => 'Დარწმუნებული ხართ რომ გსურთ წაშლა?';

  @override
  String get nodeDeleteTitle => 'წაიშალოს QuantumDAG-ს ნოუდის კონფიგურაცია?';

  @override
  String get nodeNameEmpty => 'ნოუდის დასახელება არ შეიძლება იყოს ცარიელი';

  @override
  String get nodeNameHint => 'შეიყვანეთ ნოუდის დასახელება';

  @override
  String get nodeUrlHint => 'შეიყვანეთ ნოუდის URL';

  @override
  String get nodeUrlInvalid => 'არასწორი ნოუდის URL';

  @override
  String get nodesSheetTitle => 'QuantumDAG-ს ნოუდები';

  @override
  String get off => 'გამორთული';

  @override
  String get on => 'ჩართული';

  @override
  String get paperWallet => 'ქაღალდის საფულე';

  @override
  String get passwordBlank => 'პაროლი არ შეიძლება იყოს ცარიელი';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'ამ საფულის გასახსნელად პაროლი არ დაგჭირდებათ.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'ეს პაროლი საჭირო იქნება ამ საფულის გასახსნელად.';

  @override
  String get passwordsDontMatch => 'პაროლები არ ემთხვევა';

  @override
  String get pasteMnemonicError =>
      'ბუფერში არსებული ინფორმაცია არ არის ვალიდური საიდუმლო ფრაზა';

  @override
  String get pending => 'მოლოდინის რეჟიმი';

  @override
  String get pinConfirmError => 'წერტილები არ ემთხვევა';

  @override
  String get pinConfirmTitle => 'დაადასტურეთ თქვენი PIN';

  @override
  String get pinCreateTitle => 'შექმენით 6-ციფრა PIN';

  @override
  String get pinEnterTitle => 'შეიყვანეთ PIN';

  @override
  String get pinInvalid => 'იქნა შეყვანილი არასწორი PIN';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup =>
      'შეიყვანეთ PIN საიდუმლო ფრაზის სარეზერვო ასლის შესაქმნელად';

  @override
  String get preferences => 'პრეფერენციები';

  @override
  String get qrInvalidAddress => 'QR კოდი არ შეიცავს სწორ მისამართს';

  @override
  String get qrInvalidSeed =>
      'QR კოდი არ შეიცავს ვალიდურ seed-ს ან პირად გასაღებს ';

  @override
  String get qrMnemonicError => 'QR კოდი არ შეიცავს მოქმედ საიდუმლო ფრაზას';

  @override
  String get receive => 'მიღება';

  @override
  String get receiveAddress => 'მიმღები მისამართი';

  @override
  String get receiveAddressCopied => 'მიმღები მისამართი დაკოპირებიულია';

  @override
  String get receiveIndex => 'მიმღები ინდექსი';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'მიმღები $addressIndex';
  }

  @override
  String get received => 'მიღებული';

  @override
  String get removeContact => 'კონტაქტის ამოღება';

  @override
  String removeContactConfirmation(String contactName) {
    return 'დარწმუნებული ხართ რომ გსურთ წაშლა $contactName?';
  }

  @override
  String get removeWalletAction => 'საფულის ამოღება';

  @override
  String get removeWalletBiometricsMessage =>
      'ავთენტიფიკაცია საფულის ამოსაღებად';

  @override
  String get removeWalletDetail =>
      'ამ საფულის ამოღება ამოშლის საიდუმლო ფრაზას და საფულესთან დაკავშირებულ ყველა მონაცემს ამ მოწყობილობიდან. თუ საიდუმლო ფრაზის სარეზერვო ასლი არ არსებობს, თქვენ ვეღარასოდეს შეძლებთ თქვენს სახსრებზე წვდომას.';

  @override
  String get removeWalletPinMessage => 'შეიყვანეთ PIN საფულის ამოსაღებად';

  @override
  String get removeWalletReassurance =>
      'სანამ საიდუმლო ფრაზის სარეზერვო ასლი გაქვთ, სანერვიულო არაფერი გაქვთ.';

  @override
  String get requireAPasswordToOpenHeader =>
      'მოვითხოვოთ პაროლი ამ საფულის გასახსნელად?';

  @override
  String get restartSetupButton => 'წყობის გადატვირთვა';

  @override
  String get scanQrCode => 'QR კოდის სკანირება';

  @override
  String get scanQrCodeError => 'qr კოდის გარჩევა ვერ მოხერხდა';

  @override
  String get secretInfo =>
      'შემდეგ ეკრანზე ნახავთ თქვენს საიდუმლო ფრაზას. ეს არის პაროლი თქვენს სახსრებზე წვდომისთვის. გადამწყვეტი მნიშვნელობა აქვს მისი სარეზერვო ასლის შენახვას, რომელიც არასოდეს უნდა გაუზიაროთ ვინმეს.';

  @override
  String get secretInfoHeader => 'უსაფრთხოება უპირველეს ყოვლისა!';

  @override
  String get secretPhrase => 'საიდუმლო ფრაზა';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'თუ დაკარგავთ თქვენს მოწყობილობას ან წაშლით აპლიკაციას, დაგჭირდებათ თქვენი საიდუმლო ფრაზა სახსრების დასაბრუნებლად!';

  @override
  String get securityHeader => 'უსაფრთხოება';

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
  String get seedInvalid => 'Seed არასწორია';

  @override
  String get send => 'გაგზავნა';

  @override
  String get sendConfirm => 'გაგზავნა';

  @override
  String get sendError => 'დაფიქსირდა შეცდომა. გთხოვთ სცადოთ თავიდან';

  @override
  String get sendNote => 'შენიშვნა';

  @override
  String get sendToAddressTitle => 'რომ';

  @override
  String get sendTxProgressDescription =>
      'გთხოვთ, დაელოდოთ ტრანზაქციის გაგზავნას';

  @override
  String get sendTxProgressTitle => 'იგზავნება ტრანზაქცია';

  @override
  String get sending => 'გაგზავნა';

  @override
  String get sent => 'გაგზავნილია';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'პაროლის დაყენება';

  @override
  String get setPasswordSuccess => 'საფულის პაროლი დაყენებული იქნა';

  @override
  String get setWalletPassword => 'საფულის პაროლის დაყენება';

  @override
  String get settingsHeader => 'პარამეტრები';

  @override
  String get settingsTransfer => 'ქაღალდის საფულიდან ჩატვირთვა';

  @override
  String get setupFailedMessage => 'Რაღაც წავიდა არასწორად';

  @override
  String get shareQdagMobile => 'QuantumDAG Mobile-ის გაზიარება';

  @override
  String get shareQdagMobileSubject => 'Kapsium-ის საფულის შემოწმება';

  @override
  String get shareQdagMobileText =>
      'იხილეთ QuantumDAG Mobile - QuantumDAG-ს მობილური საფულე. \nვებსაიტი - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Რაღაც წავიდა არასწორად';

  @override
  String get systemDefault => 'სისტემის ქარხნული პარამეტრები';

  @override
  String get tapToHide => 'შეეხეთ დასამალად';

  @override
  String get tapToReveal => 'შეეხეთ გამოსაჩენად';

  @override
  String get themeDark => 'მუქი თემა';

  @override
  String get themeHeader => 'თემა';

  @override
  String get themeLight => 'ღია თემა';

  @override
  String get thisWallet => '#ეს საფულე';

  @override
  String get to => 'რომ';

  @override
  String get toAddress => 'ამ მისამართზე';

  @override
  String get tooManyFailedAttempts => 'ზედმეტად ბევრი გახსნის მცდელობა.';

  @override
  String get totalValue => 'სრული ღირებულება';

  @override
  String get transactionId => 'ტრანზაქციის ID';

  @override
  String get transactionsUppercase => 'ტრანზაქციები';

  @override
  String get transfer => 'ტრანსფერი';

  @override
  String get transferClose => 'შეეხეთ ნებისმიერ ადგილას ფანჯრის დასახურად.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG წარმატებით გადავიდა თქვენ QuantumDAG Mobile-ის საფულეში.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'აღმოჩენილია საფულე $amount QDAG-ის ბალანსით.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'შეეხეთ დადასტურებას სახსრების გადასარიცხად.\n';

  @override
  String get transferConfirmInfoThird =>
      'ტრანსფერის დასრულებას შეიძლება დასჭირდეს რამოდენიმე წამი.';

  @override
  String get transferError =>
      'ტრანსფერისას მოხდა შეცდომა. გთხოვთ სცადოთ მოგვიანებით.';

  @override
  String get transferHeader => 'სახსრების ტრასფერი';

  @override
  String transferIntro(String button) {
    return 'ეს პროცესი გადაიტანს თანხებს ქაღალდის საფულედან თქვენს კასპიუმის საფულეში. \n\nშეეხეთ \"$button\" ღილაკს დასაწყებად.';
  }

  @override
  String get transferLoading => 'მიმდინარეობს ტრანსფერი';

  @override
  String get transferManualHint => 'გთხოვთ შეიყვანოთ seed';

  @override
  String get transferNoFunds => 'ამ seed-ს არ აქვს QDAG';

  @override
  String get transferQrScanError => 'ეს QR კოდი არ შეიცავს მოქმედ seed-ს.';

  @override
  String get transferQrScanHint =>
      'დაასკანირეთ QuantumDAG\nseed ან პირადი გასაღები';

  @override
  String get unconfirmed => 'დაუდასტურებელი';

  @override
  String get notAccepted => 'არ არის მიღებული';

  @override
  String get accepted => 'მიღებულია';

  @override
  String get unknown => 'უცნობი';

  @override
  String get unlock => 'გახსნა';

  @override
  String get unlockBiometrics => 'ავთენტიფიკაცია საფულის გასახსნელად';

  @override
  String get unlockPin => 'შეიყვანეთ PIN საფულის გასახსნელად';

  @override
  String get utxosUppercase => 'UTXO-ები';

  @override
  String get viewAddress => 'მისამართის ნახვა';

  @override
  String get viewTransaction => 'ტრანზაქციების ნახვა';

  @override
  String get walletAddresses => 'საფულის მისამართები';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'საფულის დასახელება';

  @override
  String get walletNameDescription => 'შეიყვანეთ დასახელება თქვენი საფულისთვის';

  @override
  String get walletNameHint => 'საფულის დასახელება';

  @override
  String get walletSetupAddressDiscovery =>
      'მიმდინარეობს მისამართიების აღმოჩენა';

  @override
  String get walletSetupMessage => 'საფულის დაყენება';

  @override
  String get walletsTitle => 'საფულეები';

  @override
  String get warning => 'გაფრთხილება';

  @override
  String welcomeMessage(String version) {
    return 'მოგესალმებით\n\nეს არის QuantumDAG Mobile-ის ვერსია $version - მობილური საფულე QuantumDAG-სთვის';
  }

  @override
  String get welcomeText =>
      'კეთილი იყოს თქვენი მობრძანება QuantumDAG Mobile-ში. დასაწყებათ, შეგიძლიათ შექმნათ ახალი საფულე ან დააიმპორტოთ არსებული.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString წუთი',
      one: '1 წუთი',
    );
    return 'შემდეგ $_temp0';
  }

  @override
  String get yes => 'დიახ';

  @override
  String get yesButton => 'დიახ';

  @override
  String get yesUppercase => 'დიახ';

  @override
  String get nodeNotSyncedException => 'ნოუდი არ არის სინქრონიზირებული';

  @override
  String get nodeNoUTXOIndexException => 'ნოუდს არ აქვს UTXO ინდექსი';

  @override
  String get nodeSecureConnection => 'დაცული კავშირი';

  @override
  String get qdagUriInvalid => 'არასწორი QuantumDAG URI';

  @override
  String get compoundUtxos => 'გაერთიანებული ტრანზაქციები';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'თქვენ გაქვთ ბევრი მცირე გამოუყენებელი გამომავალი (UTXO). კონსოლიდაცია მათ ნაკლებ, მაგრამ უფრო დიდ UTXO-ებად გააერთიანებს, რაც მომავალ გაგზავნებს დააჩქარებს და შესაძლოა საკომისიოც შეამციროს. ეს ქმნის ერთ ან რამდენიმე ტრანზაქციას და იწვევს ქსელის საკომისიოს.';

  @override
  String get compoundUtxosDescription => 'გააერთიანეთ რამდენიმე UTXO ერთში';

  @override
  String get compoundUtxosConfirmation => 'გაერთიანებული ტრანზაქციები?';

  @override
  String get compoundingUtxos => 'ტრანზაქციების გაერთიანება';

  @override
  String get compoundingMessage => 'გთხოვთ დაელოდოთ...';

  @override
  String get compoundSuccess => 'გაერთიანება წარმატებულია';

  @override
  String get compoundFailure => 'ვერ მოხერხდა ტრანზაქციების გაერთიანება';

  @override
  String get compoundTooFewUtxos => 'როგორც მინიმუმ ორი UTXO არის სავალდებულო';

  @override
  String get balance => 'ბალანსი';

  @override
  String get maxSend => 'მაქსიმალური გაგზავნა';

  @override
  String get compoundUppercased => 'გაერთიანება';

  @override
  String get closeUppercased => 'დახურვა';

  @override
  String get scanMoreAddresses => 'დაასკანირეთ მეტი მისამართებისათვის';

  @override
  String get addressDiscovery => 'მისამართების ძებნა';

  @override
  String get scanningTitle => 'სკანირება';

  @override
  String get scanningDescription => 'სკანირება ახალი მისამართებისთვის...';

  @override
  String get scanMore => 'მეტის სკანირება';

  @override
  String get scanFailedMessage =>
      'სკანირება ვერ მოხერხდა, გთხოვთ მოგვიანებით სცადოთ';

  @override
  String get indexHeader => 'ინდექსი';

  @override
  String get currentIndex => 'ამჟამინდელი';

  @override
  String get scannedIndex => 'სკანირებული';

  @override
  String get newIndex => 'ახალი';

  @override
  String get addressFilterDialogTitle => 'მისამართების ფილტრი';

  @override
  String get addressFilterDialogOptionAllAddresses => 'ყველა მისამართის ნახვა';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'ბალანსიანი მისამართების ნახვა';

  @override
  String get importOption24WordsTitle => '24 სიტყვიანი საიდუმლო ფრაზის იმპორტი';

  @override
  String get importOption24WordsDescription =>
      'თავსებადია Cli Wallet-თან და Ledger-თან';

  @override
  String get importOption12WordsTitle => '12 სიტყვიანი საიდუმლო ფრაზის იმპორტი';

  @override
  String get importOption12WordsDescription =>
      'თავსებადია Web Wallet-თან და KDX-თან';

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
  String get importOptionKpubTitle => 'Watch Only Wallet-ის იმპორტი';

  @override
  String get importOptionKpubDescription =>
      'აკონტროლეთ საფულის ბალანსი და ტრანზაქციები გაფართოებული საჯარო გასაღების გამოყენებით';

  @override
  String get importKpub => 'Watch Only Wallet-ის იმპორტი';

  @override
  String get importKpubHint =>
      'გთხოვთ, შეიყვანოთ თქვენი გაფართოებული საჯარო გასაღები.';

  @override
  String get importKpubClipboardError =>
      'ბუფერში არსებული კონტენტი არ არის სწორი გაფართოებული საჯარო გასაღები';

  @override
  String get importKpubQrCodeError =>
      'QR კოდი არ შეიცავს მოქმედ გაფართოებულ საჯარო გასაღებს';

  @override
  String get importKpubInvalidMessage =>
      'გთხოვთ, შეამოწმოთ, რომ თქვენი გაფართოებული საჯარო გასაღები სწორად არის შეყვანილი!';

  @override
  String get receiveAddressListEmpty => 'მიმღების მისამართების სია ცარიელია';

  @override
  String get changeAddressListEmpty => 'მისამართების შეცვლა ცარიელია';

  @override
  String get hintAddressListEmpty =>
      'შეამოწმეთ მისამართის ფილტრი ზედა მარჯვენა კუთხიდან';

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
