// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get account => 'الحساب';

  @override
  String get accounts => 'الحسابات';

  @override
  String get ackBackedUp =>
      'هل أنت متأكد من أنك قمت بنسخ نسخة احتياطية من العبارة السرية أو مفتاحك الخاص؟';

  @override
  String get add => 'Add';

  @override
  String get addAccount => 'إضافة حساب';

  @override
  String get addContact => 'إضافة جهة الاتصال';

  @override
  String get addNode => 'Add Node';

  @override
  String get addNodeFailed => 'Failed to add QuantumDAG node';

  @override
  String addNodeFailedMessage(String error) {
    return 'Failed: $error';
  }

  @override
  String get addNodeSuccess => 'Node Added Successfully';

  @override
  String get addingNodeMessage => 'Please wait while contacting node';

  @override
  String get addingNodeTitle => 'Adding Node';

  @override
  String get address => 'Address';

  @override
  String get addressCopied => 'تم نسخ العنوان';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'أدخل العنوان\n';

  @override
  String get addressMising => 'يرجى إدخال العنوان';

  @override
  String get addressShare => 'أنشر العنوان';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Advanced';

  @override
  String get amount => 'Amount';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Amount $amount $coin';
  }

  @override
  String get amountMissing => 'يرجى إدخال المبلغ';

  @override
  String get amountZero => 'Amount can\'t be zero';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get authBiometricMessage => 'Authenticate to Add Wallet';

  @override
  String get authMethod => 'طريقة المصادقة';

  @override
  String get authPinMessage => 'Enter PIN to Add Wallet';

  @override
  String get autoLockHeader => 'قفل آليً';

  @override
  String get available => 'Available';

  @override
  String get backupConfirmButton => 'لقد حفظت العبارة السرية';

  @override
  String get backupSecretPhrase => 'حفظ العبارة السرية الخاصة بك\n';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'القياسات الحيوية';

  @override
  String get blockExplorer => 'Block Explorer';

  @override
  String get cancel => 'إلغاء';

  @override
  String get change => 'Change';

  @override
  String get changeAddress => 'Change Address';

  @override
  String get changeAddressCopied => 'Change address copied';

  @override
  String get changeIndex => 'Change Index';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Change $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Please check camera permissions';

  @override
  String get clipboardEmpty => 'Clipboard is empty';

  @override
  String get close => 'إغلاق';

  @override
  String get confirm => 'تأكيد';

  @override
  String get confirmPasswordHint => 'تأكيد كلمة المرور\n';

  @override
  String confirmations(String confirmations) {
    return '$confirmations confirmations';
  }

  @override
  String get confirmed => 'confirmed';

  @override
  String get confirming => 'confirming';

  @override
  String contactAdded(String contactName) {
    return 'تم إضافة $contactName إلى جهات الاتصال.';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address address copied';
  }

  @override
  String get contactExists => 'جهة الاتصال موجودة مسبقا';

  @override
  String get contactHeader => 'جهة الاتصال';

  @override
  String get contactInvalid => 'اسم جهة الاتصال خاطيء';

  @override
  String get contactNameHint => 'أدخل اسم @';

  @override
  String get contactNameMissing => 'إختر إسم جهة الاتصال';

  @override
  String contactRemoved(String contactName) {
    return 'تم حذف $contactName من جهة الاتصال !';
  }

  @override
  String get contactsHeader => 'جهات الاتصال';

  @override
  String get contactsImportErr => 'فشل استيراد جهات الاتصال';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'تم جلب جهات اتصال $noContacts بنجاح.';
  }

  @override
  String get copied => 'تم نسخ';

  @override
  String get copy => 'نسخ';

  @override
  String get copyAddress => 'نسخ العنوان';

  @override
  String get copyErrorButton => 'Copy Error';

  @override
  String get createAPasswordHeader => 'أنشئ كلمة مرور.';

  @override
  String get createPasswordFirstParagraph =>
      'يمكنك إنشاء كلمة مرور لإضافة أمان إلى محفظتك.\n';

  @override
  String get createPasswordHint => 'أنشئ كلمة مرور\n';

  @override
  String get createPasswordSecondParagraph =>
      'كلمة المرور اختيارية ، وسيتم حماية محفظتك برقم التعريف الشخصي أو القياسات الحيوية بغض النظر.\n';

  @override
  String get createPasswordSheetHeader => 'خلق';

  @override
  String get currency => 'عملة';

  @override
  String get defaultAccountName => 'الحساب الرئيسي';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'الحساب $addressIndex';
  }

  @override
  String get defaultWalletName => 'My Wallet';

  @override
  String get disablePasswordSheetHeader => 'تعطيل';

  @override
  String get disablePasswordSuccess => 'تم تعطيل كلمة المرور\n';

  @override
  String get disableWalletPassword => 'تعطيل كلمة مرور المحفظة\n';

  @override
  String get doContinue => 'Continue';

  @override
  String get dontShowAgain => 'Don\'t show again';

  @override
  String get emptyCardIntroUtxos =>
      'This is the UTXOs tab. All UTXOs in your wallet will appear here';

  @override
  String get emptyResult => 'Empty Result';

  @override
  String get emptyWalletName => 'Wallet Name cannot be empty';

  @override
  String get encryptionFailedError => 'أخفق إنشاء كلمة مرور المحفظة\n';

  @override
  String get enterAddress => 'أدخل العنوان';

  @override
  String get enterAmount => 'أدخل المبلغ';

  @override
  String get enterNote => 'Enter Note';

  @override
  String get enterPasswordHint => 'ادخل رقمك ادخل رقمك\n';

  @override
  String get errorMessageCopied => 'Error message copied to clipboard';

  @override
  String get exampleCardIntro =>
      'مرحبا بكم في نتريوم. بمجرد تلقي QDAG ، ستظهر المعاملات كما يلي:';

  @override
  String get export => 'Export';

  @override
  String get fee => 'Fee';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Fee $amount $coin';
  }

  @override
  String get feeTitle => 'FEE';

  @override
  String get fetchingTransactions => 'Fetching Transactions';

  @override
  String get fingerprintSeedBackup => 'المصادقة على نسخ المفتاح الخاص.';

  @override
  String get goBackButton => 'عد\n';

  @override
  String get gotItButton => 'موافق!';

  @override
  String get import => 'استيراد';

  @override
  String get importSecretPhrase => 'استيراد العبارة السرية';

  @override
  String get importSecretPhraseHint =>
      'الرجاء إدخال عبارة سرية مكونة من 24 كلمة. يجب فصل كل كلمة بمسافة.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'إجلب محفظة';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'فوراً';

  @override
  String get insufficientBalance => 'لرصيد غير كافي';

  @override
  String get insufficientBalanceDetails =>
      'You don\'t have enough QDAG for this transaction';

  @override
  String get invalidAddress => 'العنوان المدخل غير صحيح';

  @override
  String get invalidAmount => 'Invalid Amount';

  @override
  String get invalidChecksumMessage =>
      'Please check that your Secret Phrase\n is entered correctly!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Invalid Destination Address';

  @override
  String get invalidPassword => 'كلمة المرور خاطئ\n';

  @override
  String get qdagMobile => 'QuantumDAG Mobile Wallet';

  @override
  String get language => 'اللغة';

  @override
  String get loadingTransactions => 'Loading Transactions...';

  @override
  String get lockAppSetting => 'المصادقة في الاطلاق';

  @override
  String get locked => 'مقفل';

  @override
  String get loggingOutMessage => 'Logging out...';

  @override
  String get logout => 'خروج';

  @override
  String get logoutDialogContent =>
      'Are you sure you want to logout from this wallet?';

  @override
  String get logoutOrSwitchWallet => 'Logout / Switch Wallet';

  @override
  String get manage => 'إدارة';

  @override
  String get manualEntry => 'إدخال يدوي';

  @override
  String get networkHeader => 'Network';

  @override
  String get newAddress => 'New Address';

  @override
  String get newWallet => 'محفظة جديدة';

  @override
  String get nextButton => 'التالى';

  @override
  String get no => 'لا';

  @override
  String get noContactsExport => 'لا توجد جهات الاتصال للنقل';

  @override
  String get noContactsImport => 'لا توجد جهات اتصال جديدة للجلب.';

  @override
  String get noQrCodeFound => 'No QR code found';

  @override
  String get noSkipButton => 'لا ، تخطي\n';

  @override
  String get noUppercase => 'NO';

  @override
  String get nodeAddress => 'QuantumDAG Node';

  @override
  String get nodeDeleteMessage => 'Are you sure you want to delete?';

  @override
  String get nodeDeleteTitle => 'Delete QuantumDAG Node Config?';

  @override
  String get nodeNameEmpty => 'Node name cannot be empty';

  @override
  String get nodeNameHint => 'Enter Node Name';

  @override
  String get nodeUrlHint => 'Enter Node URL';

  @override
  String get nodeUrlInvalid => 'Invalid node URL';

  @override
  String get nodesSheetTitle => 'QuantumDAG Nodes';

  @override
  String get off => 'غلق';

  @override
  String get on => 'فتح';

  @override
  String get paperWallet => 'المحفظة الورقية';

  @override
  String get passwordBlank => 'لا يمكن أن تكون كلمة المرور فارغة\n';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'لن تحتاج إلى كلمة مرور لفتح  نتريم بعد الآن.\n';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'هناك حاجة إلى كلمة المرور لفتح نتريم';

  @override
  String get passwordsDontMatch => 'كلمة المرور غير مطابقة\n';

  @override
  String get pasteMnemonicError =>
      'Clipboard content is not a valid secret phrase';

  @override
  String get pending => 'pending';

  @override
  String get pinConfirmError => 'رمز الPIN غير مطابق';

  @override
  String get pinConfirmTitle => 'تأكيد رمز الPIN';

  @override
  String get pinCreateTitle => 'ضع 6 أرقام رمز الPIN';

  @override
  String get pinEnterTitle => 'أدخل رمز الPIN';

  @override
  String get pinInvalid => 'رمز الPIN غير صحيح';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'أدخل الPIN للنسخ المفتاح الخاص';

  @override
  String get preferences => 'الاختيارات';

  @override
  String get qrInvalidAddress =>
      'لا يحتوي رمز الاستجابة السريعة على وجهة صالحة\n';

  @override
  String get qrInvalidSeed =>
      'رمز الاستجابة السريعة لا يحتوي على مفتاح خاص صحيح';

  @override
  String get qrMnemonicError =>
      'لا يحتوي رمز الاستجابة السريعة على عبارة سرية صالحة';

  @override
  String get receive => 'إستلام';

  @override
  String get receiveAddress => 'Receive Address';

  @override
  String get receiveAddressCopied => 'Receive address copied';

  @override
  String get receiveIndex => 'Receive Index';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Receive $addressIndex';
  }

  @override
  String get received => 'تم الإستلام';

  @override
  String get removeContact => 'حذف بيانات جهة الاتصال';

  @override
  String removeContactConfirmation(String contactName) {
    return 'هل تريد حذف $contactName؟';
  }

  @override
  String get removeWalletAction => 'Remove Wallet';

  @override
  String get removeWalletBiometricsMessage => 'Authenticate to Remove Wallet';

  @override
  String get removeWalletDetail =>
      'Removing this wallet will remove the Secret Phrase and all wallet-related data from this device. If the Secret Phrase is not backed up, you will never be able to access your funds again.';

  @override
  String get removeWalletPinMessage => 'Enter PIN to Remove Wallet';

  @override
  String get removeWalletReassurance =>
      'As long as you\'ve backed up the Secret Phrase you have nothing to worry about.';

  @override
  String get requireAPasswordToOpenHeader => 'مطالبة كلمة مرور لفتح نتريم ؟';

  @override
  String get restartSetupButton => 'Restart Setup';

  @override
  String get scanQrCode => 'مسح رمز الاستجابة السريعة';

  @override
  String get scanQrCodeError => 'Failed to parse qr code';

  @override
  String get secretInfo =>
      'في الشاشة التالية ، سترى العبارة السرية الخاصة بك. إنها كلمة مرور للوصول إلى أموالك. من الأهمية أن تقوم بنسخه احتياطيًا وأن لا تشاركه أبدًا مع أي شخص.';

  @override
  String get secretInfoHeader => 'السلامة اولا!';

  @override
  String get secretPhrase => 'العبارة السرية';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'إذا فقدت جهازك أو قمت بحذف التطبيق ، فستحتاج إلى عباراتك السرية أو بمفتاح سري لاسترداد أموالك!';

  @override
  String get securityHeader => 'تأمين';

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
  String get seedInvalid => 'مفتاح خاص غير صحيح';

  @override
  String get send => 'إرسال';

  @override
  String get sendConfirm => 'Send';

  @override
  String get sendError => 'يوجد خطأ. حاول لاحقاً.';

  @override
  String get sendNote => 'NOTE';

  @override
  String get sendToAddressTitle => 'To';

  @override
  String get sendTxProgressDescription =>
      'Please wait while the transaction is sent';

  @override
  String get sendTxProgressTitle => 'Sending Transaction';

  @override
  String get sending => 'إرسال';

  @override
  String get sent => 'تم الارسال';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'إنشاء كلمة مرور\n';

  @override
  String get setPasswordSuccess => 'تم إنشاء كلمة مرور المحفظة بنجاح\n';

  @override
  String get setWalletPassword => 'إنشاء كلمة مرور المحفظة\n';

  @override
  String get settingsHeader => 'الإعدادات';

  @override
  String get settingsTransfer => 'تحميل من المحفظة الورقية';

  @override
  String get setupFailedMessage => 'Something went wrong';

  @override
  String get shareQdagMobile => 'Share QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Check out QuantumDAG Mobile Wallet';

  @override
  String get shareQdagMobileText =>
      'Check out QuantumDAG Mobile - QuantumDAG Mobile Wallet.\nWebsite - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get systemDefault => 'النظام الافتراضي';

  @override
  String get tapToHide => 'إضغط للاخفاء';

  @override
  String get tapToReveal => 'اضغط للكشف';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get themeHeader => 'مظهر';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get thisWallet => '#This Wallet';

  @override
  String get to => 'إلى';

  @override
  String get toAddress => 'To Address';

  @override
  String get tooManyFailedAttempts => 'العديد من محاولات الفتح الفاشلة.';

  @override
  String get totalValue => 'Total Value';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get transactionsUppercase => 'TRANSACTIONS';

  @override
  String get transfer => 'تحويل';

  @override
  String get transferClose => 'اضغط في أي مكان لغلق النافذة.';

  @override
  String transferComplete(String amount) {
    return 'تم تحويل $amount QDAG إلى محفظة نتريوم.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'تم كشف محفظة برصيد $amount QDAG.\n';
  }

  @override
  String get transferConfirmInfoSecond => 'إضغط لتأكيد تحويل الرصيد.\n';

  @override
  String get transferConfirmInfoThird => 'قد يستغرق النقل عدة ثوانيٍ.';

  @override
  String get transferError =>
      'لقد حدث خطأ أثناء النقل. الرجاء إعادة المحاولة في وقت لاحق.';

  @override
  String get transferHeader => 'تحويل الرصيد';

  @override
  String transferIntro(String button) {
    return 'ستقوم هذه العملية بتحويل الرصيد من المحفظة الورقية إلى محفظة نتريوم الخاصة بك. \n\n اضغط على الزر \"$button\" للبدء.';
  }

  @override
  String get transferLoading => 'بصدد التحويل';

  @override
  String get transferManualHint => 'الرجاء إدخال المفتاح الخاص.';

  @override
  String get transferNoFunds => 'هذا المفتاح الخاص لا يحتوي على QDAG';

  @override
  String get transferQrScanError =>
      'لا يحتوي رمز الاستجابة السريعة على مفتاح خاص صحيح.';

  @override
  String get transferQrScanHint => 'مسح\n المفتاح الخاص';

  @override
  String get unconfirmed => 'unconfirmed';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'unknown';

  @override
  String get unlock => 'فتح';

  @override
  String get unlockBiometrics => 'مصادقة لفتح نتريوم';

  @override
  String get unlockPin => 'أدخل الPIN لفتح نتريوم';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'View Address';

  @override
  String get viewTransaction => 'View Transaction';

  @override
  String get walletAddresses => 'Wallet Addresses';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Wallet name';

  @override
  String get walletNameDescription => 'Enter a name for your wallet';

  @override
  String get walletNameHint => 'Wallet Name';

  @override
  String get walletSetupAddressDiscovery => 'Running Address Discovery';

  @override
  String get walletSetupMessage => 'Setting up wallet';

  @override
  String get walletsTitle => 'Wallets';

  @override
  String get warning => 'تحذير';

  @override
  String welcomeMessage(String version) {
    return 'Welcome!\n\nThis is version $version of QuantumDAG Mobile - the mobile wallet for QuantumDAG';
  }

  @override
  String get welcomeText =>
      'أهلا بك في نتريوم. لتبدأ، إحدث محفظة أو إجلب محفظة موجودة.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString دقائق',
      one: '1 دقيقة',
    );
    return 'بعد $_temp0';
  }

  @override
  String get yes => 'نعم';

  @override
  String get yesButton => 'Yes';

  @override
  String get yesUppercase => 'YES';

  @override
  String get nodeNotSyncedException => 'Node is not synced';

  @override
  String get nodeNoUTXOIndexException => 'Node does not have UTXO index';

  @override
  String get nodeSecureConnection => 'Secure connection';

  @override
  String get qdagUriInvalid => 'Invalid QuantumDAG URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'لديك العديد من المخرجات غير المنفقة الصغيرة (UTXO). سيؤدي الدمج إلى ضمّها في عدد أقل من UTXO أكبر حجماً، مما يجعل التحويلات المستقبلية أسرع وقد يتطلب رسوماً أقل. هذا ينشئ معاملة واحدة أو أكثر ويستتبع رسوم شبكة.';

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
