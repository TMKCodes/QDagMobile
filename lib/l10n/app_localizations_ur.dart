// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get account => 'اکاؤنٹ';

  @override
  String get accounts => 'اکاؤنٹس';

  @override
  String get ackBackedUp =>
      'کیا آپ کو یقین ہے کہ آپ نے اپنے خفیہ جملے کا بیک اپ لیا ہے؟';

  @override
  String get add => 'شامل کریں';

  @override
  String get addAccount => 'اکاؤنٹ شامل کریں';

  @override
  String get addContact => 'رابطہ شامل کریں';

  @override
  String get addNode => 'نوڈ شامل کریں';

  @override
  String get addNodeFailed => 'کیسپا نوڈ شامل کرنے میں ناکام';

  @override
  String addNodeFailedMessage(String error) {
    return 'ناکام: $error';
  }

  @override
  String get addNodeSuccess => 'نوڈ کامیابی کے ساتھ شامل ہو گیا';

  @override
  String get addingNodeMessage => 'براہ کرم نوڈ سے رابطہ کرتے وقت انتظار کریں';

  @override
  String get addingNodeTitle => 'نوڈ شامل کیا جا رہا ہے';

  @override
  String get address => 'پتہ';

  @override
  String get addressCopied => 'پتہ کاپی کر دیا گیا ہے';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'پتہ درج کریں';

  @override
  String get addressMising => 'براہ کرم ایک پتہ درج کریں';

  @override
  String get addressShare => 'پتہ شیئر کریں';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'اعلی درجے';

  @override
  String get amount => 'رقم';

  @override
  String amountConfirm(String amount, String coin) {
    return 'رقم $amount $coin';
  }

  @override
  String get amountMissing => 'براہ کرم ایک رقم درج کریں';

  @override
  String get amountZero => 'رقم صفر نہیں ہو سکتی';

  @override
  String get areYouSure => 'کیا آپ کو یقین ہے؟';

  @override
  String get authBiometricMessage => 'والیٹ شامل کرنے کے لیے تصدیق کریں';

  @override
  String get authMethod => 'تصدیق کا طریقہ';

  @override
  String get authPinMessage => 'والیٹ شامل کرنے کے لیے PIN درج کریں';

  @override
  String get autoLockHeader => 'خودکار طور پر لاک';

  @override
  String get available => 'دستیاب';

  @override
  String get backupConfirmButton => 'میں نے اس کا بیک اپ لیا ہے';

  @override
  String get backupSecretPhrase => 'بیک اپ خفیہ جملہ';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'بایومیٹرکس';

  @override
  String get blockExplorer => 'بلاک ایکسپلورر';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get change => ' تبدیل کریں';

  @override
  String get changeAddress => 'پتہ تبدیل کریں';

  @override
  String get changeAddressCopied => 'پتہ تبدیلی کا کاپی کیا گیا ہے';

  @override
  String get changeIndex => 'انڈیکس کو تبدیل کریں';

  @override
  String changeIndexParam(String addressIndex) {
    return '$addressIndex کو تبدیل کریں';
  }

  @override
  String get checkCameraPermission => 'براہ کرم کیمرے کی اجازتیں چیک کریں';

  @override
  String get clipboardEmpty => 'کلپ بورڈ خالی ہے';

  @override
  String get close => 'بند کریں';

  @override
  String get confirm => 'تصدیق کریں';

  @override
  String get confirmPasswordHint => 'پاس ورڈ کی تصدیق کریں';

  @override
  String confirmations(String confirmations) {
    return '$confirmations تصدیقات';
  }

  @override
  String get confirmed => 'تصدیق شدہ';

  @override
  String get confirming => 'تصدیق کی جا رہی ہے';

  @override
  String contactAdded(String contactName) {
    return '$contactName کو رابطوں میں شامل کیا گیا';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address پتہ کاپی ہو گیا';
  }

  @override
  String get contactExists => 'رابطہ پہلے سے موجود ہے';

  @override
  String get contactHeader => 'رابطہ';

  @override
  String get contactInvalid => 'غلط رابطہ نام';

  @override
  String get contactNameHint => 'ایک نام درج کریں @';

  @override
  String get contactNameMissing => 'اس رابطہ کے لیے ایک نام منتخب کریں';

  @override
  String contactRemoved(String contactName) {
    return '$contactName کو رابطوں سے ہٹا دیا گیا ہے!';
  }

  @override
  String get contactsHeader => 'رابطے';

  @override
  String get contactsImportErr => 'رابطے درآمد کرنے میں ناکام';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts رابطے کامیابی کے ساتھ درآمد کیے گئے';
  }

  @override
  String get copied => 'کاپی ہو گئی';

  @override
  String get copy => 'کاپی';

  @override
  String get copyAddress => 'ایڈریس کاپی کریں';

  @override
  String get copyErrorButton => 'کاپی کی خرابی';

  @override
  String get createAPasswordHeader => 'پاس ورڈ بنائیں';

  @override
  String get createPasswordFirstParagraph =>
      'آپ اپنے بٹوے میں اضافی سیکیورٹی شامل کرنے کے لیے پاس ورڈ بنا سکتے ہیں۔';

  @override
  String get createPasswordHint => 'پاس ورڈ بنائیں';

  @override
  String get createPasswordSecondParagraph =>
      'پاس ورڈ اختیاری ہے، اور آپ کے بٹوے کو آپ کے PIN یا بایومیٹرکس سے قطع نظر محفوظ رکھا جائے گا۔';

  @override
  String get createPasswordSheetHeader => 'بنائیں';

  @override
  String get currency => 'کرنسی';

  @override
  String get defaultAccountName => 'پتہ 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'وصول کریں $addressIndex';
  }

  @override
  String get defaultWalletName => 'میرا بٹوہ';

  @override
  String get disablePasswordSheetHeader => 'غیر فعال کریں';

  @override
  String get disablePasswordSuccess => 'پاس ورڈ کو غیر فعال کر دیا گیا ہے';

  @override
  String get disableWalletPassword => 'بٹوا پاس ورڈ کو غیر فعال کریں';

  @override
  String get doContinue => 'جاری رہے';

  @override
  String get dontShowAgain => 'دوبارہ مت دکھانا';

  @override
  String get emptyCardIntroUtxos =>
      'یہ UTXOs ٹیب ہے۔ آپ کے بٹوے میں موجود تمام UTXO یہاں ظاہر ہوں گے۔';

  @override
  String get emptyResult => 'خالی نتیجہ';

  @override
  String get emptyWalletName => 'بٹوا نام خالی نہیں ہو سکتا';

  @override
  String get encryptionFailedError => 'بٹوا پاس ورڈ سیٹ کرنے میں ناکام';

  @override
  String get enterAddress => 'پتہ درج کریں';

  @override
  String get enterAmount => 'رقم درج کریں';

  @override
  String get enterNote => 'نوٹ درج کریں';

  @override
  String get enterPasswordHint => 'اپنا پاس ورڈ درج کریں';

  @override
  String get errorMessageCopied => 'خرابی کا پیغام کلپ بورڈ پر کاپی ہو گیا';

  @override
  String get exampleCardIntro =>
      'یہ لین دین کا ٹیب ہے۔ ایک بار جب آپ کوئی لین دین بھیجتے یا وصول کرتے ہیں، تو یہ یہاں ظاہر ہوگا۔';

  @override
  String get export => 'برآمد کریں';

  @override
  String get fee => 'فیس';

  @override
  String feeConfirm(String amount, String coin) {
    return 'فیس $amount $coin';
  }

  @override
  String get feeTitle => 'فیس';

  @override
  String get fetchingTransactions => 'لین دین کی بازیافت';

  @override
  String get fingerprintSeedBackup => 'بیک اپ خفیہ جملے کی توثیق کریں۔';

  @override
  String get goBackButton => 'واپس جاو';

  @override
  String get gotItButton => 'سمجھ گیا!';

  @override
  String get import => 'درآمد کریں';

  @override
  String get importSecretPhrase => 'خفیہ جملہ درآمد کریں';

  @override
  String get importSecretPhraseHint =>
      'براہ کرم ذیل میں اپنا 24 الفاظ کا خفیہ جملہ درج کریں۔';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'بٹوا درآمد کریں';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'فوری طور پر';

  @override
  String get insufficientBalance => 'ناکافی بیلنس';

  @override
  String get insufficientBalanceDetails =>
      'آپ کے پاس اس لین دین کے لیے کافی QDAG نہیں ہے';

  @override
  String get invalidAddress => 'درج کردہ پتہ غلط تھا';

  @override
  String get invalidAmount => 'غلط رقم';

  @override
  String get invalidChecksumMessage =>
      'براہ کرم چیک کریں کہ آپ کا خفیہ جملہ   درست درج کیا گیا ہے!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'غلط منزل کا پتہ';

  @override
  String get invalidPassword => 'غلط پاسورڈ';

  @override
  String get qdagMobile => 'کاسپیم بٹوا ';

  @override
  String get language => 'زبان';

  @override
  String get loadingTransactions => 'لین دین لوڈ ہو رہا ہے...';

  @override
  String get lockAppSetting => 'لانچ پر تصدیق کریں۔';

  @override
  String get locked => 'مقفل';

  @override
  String get loggingOutMessage => 'لاگ آؤٹ ہو رہا ہے...';

  @override
  String get logout => 'لاگ آوٹ';

  @override
  String get logoutDialogContent =>
      'کیا آپ واقعی اس بٹوے سے لاگ آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get logoutOrSwitchWallet => 'لاگ آؤٹ / سوئچ بٹوا';

  @override
  String get manage => 'انتظام کریں';

  @override
  String get manualEntry => 'دستی اندراج';

  @override
  String get networkHeader => 'نیٹ ورک';

  @override
  String get newAddress => 'نیا پتہ';

  @override
  String get newWallet => 'نیا بٹوا';

  @override
  String get nextButton => 'اگلے';

  @override
  String get no => 'نہیں';

  @override
  String get noContactsExport => 'برآمد کرنے کے لیے کوئی رابطہ نہیں ہے';

  @override
  String get noContactsImport => 'درآمد کرنے کے لیے کوئی نیا رابطہ نہیں ہے';

  @override
  String get noQrCodeFound => 'کوئی QR کوڈ نہیں ملا';

  @override
  String get noSkipButton => 'نہیں، چھوڑیں';

  @override
  String get noUppercase => 'نہیں';

  @override
  String get nodeAddress => 'کاسپا نوڈ';

  @override
  String get nodeDeleteMessage => 'کیا آپ واقعی حذف کرنا چاہتے ہیں؟';

  @override
  String get nodeDeleteTitle => 'QuantumDAG Node Config کو حذف کریں؟';

  @override
  String get nodeNameEmpty => 'نوڈ کا نام خالی نہیں ہو سکتا';

  @override
  String get nodeNameHint => 'نوڈ کا نام درج کریں';

  @override
  String get nodeUrlHint => 'نوڈ URL درج کریں';

  @override
  String get nodeUrlInvalid => 'غلط نوڈ URL';

  @override
  String get nodesSheetTitle => 'کاسپا نوڈس';

  @override
  String get off => 'بند';

  @override
  String get on => 'آن';

  @override
  String get paperWallet => 'کاغذی بٹوا';

  @override
  String get passwordBlank => 'پاس ورڈ خالی نہیں ہو سکتا';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'اس بٹوے کو کھولنے کے لیے آپ کو پاس ورڈ کی ضرورت نہیں ہوگی۔';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'اس بٹوا کو کھولنے کے لیے اس پاس ورڈ کی ضرورت ہوگی۔';

  @override
  String get passwordsDontMatch => 'پاس ورڈ میچ نہیں کرتے';

  @override
  String get pasteMnemonicError => 'کلپ بورڈ مواد ایک درست خفیہ جملہ نہیں ہے';

  @override
  String get pending => 'زیر التواء';

  @override
  String get pinConfirmError => 'پن میچ نہیں کرتے';

  @override
  String get pinConfirmTitle => 'اپنے PIN کی تصدیق کریں';

  @override
  String get pinCreateTitle => '6 ہندسوں کا پن بنائیں';

  @override
  String get pinEnterTitle => 'PIN درج کریں۔';

  @override
  String get pinInvalid => 'غلط PIN درج کیا گیا۔';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'خفیہ جملہ کو بیک اپ کرنے کے لیے PIN درج کریں۔';

  @override
  String get preferences => 'ترجیحات';

  @override
  String get qrInvalidAddress => 'QR کوڈ میں درست پتہ نہیں ہے۔';

  @override
  String get qrInvalidSeed => 'QR کوڈ میں درست سیڈ یا نجی کلید نہیں ہے۔';

  @override
  String get qrMnemonicError => 'QR کوڈ میں ایک درست خفیہ جملہ نہیں ہے۔';

  @override
  String get receive => 'وصول کریں';

  @override
  String get receiveAddress => 'ایڈریس وصول کریں';

  @override
  String get receiveAddressCopied => 'کاپی شدہ ایڈریس وصول کریں۔';

  @override
  String get receiveIndex => 'انڈیکس وصول کریں';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'وصول کریں $addressIndex';
  }

  @override
  String get received => 'موصول ہوا';

  @override
  String get removeContact => 'رابطہ کو ہٹا دیں';

  @override
  String removeContactConfirmation(String contactName) {
    return 'کیا آپ واقعی $contactName کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get removeWalletAction => 'بٹوے کو ہٹا دیں';

  @override
  String get removeWalletBiometricsMessage =>
      'بٹوا کو ہٹانے کے لیے تصدیق کریں۔';

  @override
  String get removeWalletDetail =>
      'اس بٹوے کو ہٹانے سے اس ڈیوائس سے خفیہ جملہ اور بٹوے سے متعلق تمام ڈیٹا ہٹ جائے گا۔ اگر خفیہ جملے کا بیک اپ نہیں لیا جاتا ہے، تو آپ دوبارہ کبھی بھی اپنے فنڈز تک رسائی حاصل نہیں کر پائیں گے۔';

  @override
  String get removeWalletPinMessage => 'بٹوا کو ہٹانے کے لیے پن درج کریں۔';

  @override
  String get removeWalletReassurance =>
      'جب تک آپ نے خفیہ جملے کا بیک اپ لیا ہے آپ کو فکر کرنے کی کوئی ضرورت نہیں ہے۔';

  @override
  String get requireAPasswordToOpenHeader =>
      'اس بٹوا کو کھولنے کے لیے پاس ورڈ کی ضرورت ہے؟';

  @override
  String get restartSetupButton => 'سیٹ اپ دوبارہ شروع کریں۔';

  @override
  String get scanQrCode => 'کیو آر کوڈ اسکین کریں۔';

  @override
  String get scanQrCodeError => 'کیو آر کوڈ کو پارس کرنے میں ناکام';

  @override
  String get secretInfo =>
      'اگلی اسکرین میں، آپ کو اپنا خفیہ جملہ نظر آئے گا۔ یہ آپ کے فنڈز تک رسائی کا پاس ورڈ ہے۔ یہ بہت ضروری ہے کہ آپ اس کا بیک اپ لیں اور اسے کبھی کسی کے ساتھ شیئر نہ کریں۔';

  @override
  String get secretInfoHeader => 'پہلے حفاظت!';

  @override
  String get secretPhrase => 'خفیہ جملہ';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'اگر آپ اپنا آلہ کھو دیتے ہیں یا ایپلیکیشن ان انسٹال کرتے ہیں، تو آپ کو اپنے فنڈز کی وصولی کے لیے اپنے خفیہ جملے کی ضرورت ہوگی!';

  @override
  String get securityHeader => 'سیکورٹی';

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
  String get seedInvalid => 'سیڈ غلط ہے';

  @override
  String get send => 'بھیجیں';

  @override
  String get sendConfirm => 'بھیجیں';

  @override
  String get sendError => 'ایک خرابی آگئی. دوبارہ کوشش کریں';

  @override
  String get sendNote => 'نوٹ';

  @override
  String get sendToAddressTitle => 'کو';

  @override
  String get sendTxProgressDescription =>
      'براہ کرم ٹرانزیکشن بھیجے جانے تک انتظار کریں۔';

  @override
  String get sendTxProgressTitle => 'لین دین بھیجنا';

  @override
  String get sending => 'بھیجیں';

  @override
  String get sent => 'بھیجا';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'پاس ورڈ رکھیں';

  @override
  String get setPasswordSuccess => 'والیٹ پاس ورڈ سیٹ کر دیا گیا ہے۔';

  @override
  String get setWalletPassword => 'والیٹ پاس ورڈ سیٹ کریں۔';

  @override
  String get settingsHeader => 'ترتیبات';

  @override
  String get settingsTransfer => 'کاغذی بٹوے سے لوڈ کریں۔';

  @override
  String get setupFailedMessage => 'کچھ غلط ہو گیا';

  @override
  String get shareQdagMobile => 'QuantumDAG Mobile کا اشتراک کریں۔';

  @override
  String get shareQdagMobileSubject => 'QuantumDAG Mobile Wallet چیک کریں۔';

  @override
  String get shareQdagMobileText =>
      'QuantumDAG Mobile - QuantumDAG Mobile Wallet  ویب سائٹ - mobile.quantumdag.fi چیک کریں۔';

  @override
  String get somethingWentWrong => 'کچھ غلط ہو گیا';

  @override
  String get systemDefault => 'سسٹم ڈیفالٹ';

  @override
  String get tapToHide => 'چھپانے کے لئے ٹیپ';

  @override
  String get tapToReveal => 'ظاہر کرنے کے لئے ٹیپ کریں۔';

  @override
  String get themeDark => 'ڈارک تھیم';

  @override
  String get themeHeader => 'تھیم';

  @override
  String get themeLight => 'ہلکی تھیم';

  @override
  String get thisWallet => '#یہ بٹوا';

  @override
  String get to => 'کو';

  @override
  String get toAddress => 'وہ پتہ';

  @override
  String get tooManyFailedAttempts => 'غیر مقفل کرنے کی بہت ساری ناکام کوششیں۔';

  @override
  String get totalValue => 'کل قیمت';

  @override
  String get transactionId => 'ٹرانزیکشن ID';

  @override
  String get transactionsUppercase => 'لین دین';

  @override
  String get transfer => 'منتقلی';

  @override
  String get transferClose => 'کھڑکی کو بند کرنے کے لیے کہیں بھی ٹیپ کریں۔';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG کامیابی کے ساتھ آپ کے QuantumDAG Mobile Wallet میں منتقل ہو گیا۔\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '$amount QDAG کے بیلنس والے پرس کا پتہ چلا ہے۔';
  }

  @override
  String get transferConfirmInfoSecond =>
      'رقوم کی منتقلی کے لیے تصدیق پر ٹیپ کریں۔\n';

  @override
  String get transferConfirmInfoThird =>
      'منتقلی مکمل ہونے میں کئی سیکنڈ لگ سکتے ہیں۔';

  @override
  String get transferError =>
      'منتقلی کے دوران ایک خرابی پیش آگئی ہے۔ براہ کرم کچھ دیر بعد کوشش کریں.';

  @override
  String get transferHeader => 'فنڈز کی منتقلی';

  @override
  String transferIntro(String button) {
    return 'یہ عمل کاغذی بٹوے سے آپ کے QuantumDAG Mobile والیٹ میں رقم منتقل کر دے گا۔\n\n شروع کرنے کے لیے \"$button\" بٹن کو تھپتھپائیں  ۔';
  }

  @override
  String get transferLoading => 'منتقلی';

  @override
  String get transferManualHint => 'براہ کرم ذیل میں بیج درج کریں۔';

  @override
  String get transferNoFunds => 'اس سیڈ پر کوئی QDAG نہیں ہے۔';

  @override
  String get transferQrScanError => 'اس QR کوڈ میں درست سیڈ نہیں ہے۔';

  @override
  String get transferQrScanHint => 'QuantumDAG سیڈ یا نجی کلید اسکین کریں۔';

  @override
  String get unconfirmed => 'غیر تصدیق شدہ';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'غیر تصدیق شدہ';

  @override
  String get unlock => 'غیر مقفل کریں۔';

  @override
  String get unlockBiometrics => 'بٹوا کو غیر مقفل کرنے کے لیے تصدیق کریں۔';

  @override
  String get unlockPin => 'بٹوا کو غیر مقفل کرنے کے لیے پن درج کریں۔';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'پتہ دیکھیں';

  @override
  String get viewTransaction => 'لین دین دیکھیں';

  @override
  String get walletAddresses => 'بٹوے کے پتے';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'بٹوے کا نام';

  @override
  String get walletNameDescription => 'اپنے بٹوے کے لیے ایک نام درج کریں۔';

  @override
  String get walletNameHint => 'بٹوے کا نام';

  @override
  String get walletSetupAddressDiscovery => 'ایڈریس ڈسکوری چل رہا ہے۔';

  @override
  String get walletSetupMessage => 'بٹوا لگانا';

  @override
  String get walletsTitle => 'بٹوے';

  @override
  String get warning => 'وارننگ';

  @override
  String welcomeMessage(String version) {
    return 'خوش آمدید!یہ \n\n  QuantumDAG Mobile کا ورژن $version ہے - QuantumDAG کے لیے موبائل والیٹ';
  }

  @override
  String get welcomeText =>
      'QuantumDAG Mobile میں خوش آمدید۔ شروع کرنے کے لیے، آپ ایک نیا پرس بنا سکتے ہیں یا پہلے سے موجود کو درآمد کر سکتے ہیں۔';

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
    return 'کے بعد $_temp0';
  }

  @override
  String get yes => 'جی ہاں';

  @override
  String get yesButton => 'جی ہاں';

  @override
  String get yesUppercase => 'جی ہاں';

  @override
  String get nodeNotSyncedException => 'نوڈ مطابقت پذیر نہیں ہے';

  @override
  String get nodeNoUTXOIndexException => 'نوڈ میں UTXO انڈیکس نہیں ہے';

  @override
  String get nodeSecureConnection => 'محفوظ کنکشن';

  @override
  String get qdagUriInvalid => 'Invalid QuantumDAG URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'آپ کے پاس بہت سے چھوٹے غیر خرچ شدہ آؤٹ پٹس (UTXO) ہیں۔ یکجائی انہیں کم، بڑے UTXO میں ضم کر دے گی تاکہ آئندہ بھیجنا تیز ہو اور ممکنہ طور پر کم فیس درکار ہو۔ اس سے ایک یا زیادہ ٹرانزیکشنز بنتی ہیں اور نیٹ ورک فیس لاگو ہوتی ہے۔';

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
