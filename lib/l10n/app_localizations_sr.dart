// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get account => 'Налог';

  @override
  String get accounts => 'Налози';

  @override
  String get ackBackedUp =>
      'Да ли сте сигурни да сте направили резервну копију ваше тајне фразе?';

  @override
  String get add => 'Додај';

  @override
  String get addAccount => 'Додај Налог';

  @override
  String get addContact => 'Додај Контакт';

  @override
  String get addNode => 'Додај Белешку';

  @override
  String get addNodeFailed => 'Додавање QuantumDAG чвора није успело';

  @override
  String addNodeFailedMessage(String error) {
    return 'Неуспешно: $error';
  }

  @override
  String get addNodeSuccess => 'Чвор Успешно Додат';

  @override
  String get addingNodeMessage => 'Молимо сачекајте док се контактира чвор';

  @override
  String get addingNodeTitle => 'Додавање Чвора';

  @override
  String get address => 'Адреса';

  @override
  String get addressCopied => 'Адреса Копирана';

  @override
  String get addressCopiedFailed => 'Failed to copy address';

  @override
  String get addressHint => 'Унесите Адресу';

  @override
  String get addressMising => 'Молимо Вас Унесите Адресу';

  @override
  String get addressShare => 'Подели Адресу';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Напредно';

  @override
  String get amount => 'Износ';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Износ $amount $coin';
  }

  @override
  String get amountMissing => 'Молимо Вас Унесите Износ';

  @override
  String get amountZero => 'Износ не може бити нула';

  @override
  String get areYouSure => 'Да ли сте сигурни?';

  @override
  String get authBiometricMessage =>
      'Аутентификујте се да Бисте Додали Новчаник';

  @override
  String get authMethod => 'Метода Аутентификације';

  @override
  String get authPinMessage => 'Унесите ПИН да Бисте Додали Новчаник';

  @override
  String get autoLockHeader => 'Аутоматски Закључај';

  @override
  String get available => 'Доступно';

  @override
  String get backupConfirmButton => 'Направавио/ла сам Резервну Копију';

  @override
  String get backupSecretPhrase => 'Направите Резервну Копију Тајне Фразе';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Биометрика';

  @override
  String get blockExplorer => 'Претраживач Блокова';

  @override
  String get cancel => 'Откажи';

  @override
  String get change => 'Измени';

  @override
  String get changeAddress => 'Промени Адресу';

  @override
  String get changeAddressCopied => 'Промени Копирану Адресу';

  @override
  String get changeIndex => 'Промени Индекс';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Промени $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Проверите дозволе за камеру';

  @override
  String get clipboardEmpty => 'Клипбоард је празан';

  @override
  String get close => 'Затвори';

  @override
  String get confirm => 'Потврди';

  @override
  String get confirmPasswordHint => 'Потврди шифру';

  @override
  String confirmations(String confirmations) {
    return '$confirmations потврда';
  }

  @override
  String get confirmed => 'потврђено';

  @override
  String get confirming => 'потврђује се';

  @override
  String contactAdded(String contactName) {
    return '$contactName је додат у контакте';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address адреса копирана';
  }

  @override
  String get contactExists => 'Контакт Већ Постоји';

  @override
  String get contactHeader => 'Контакт';

  @override
  String get contactInvalid => 'Име Контакта Није Валидно';

  @override
  String get contactNameHint => 'Унесите име';

  @override
  String get contactNameMissing => 'Изаберите Име за Овај Контакт';

  @override
  String contactRemoved(String contactName) {
    return '$contactName је уклоњен из контаката!';
  }

  @override
  String get contactsHeader => 'Контакти';

  @override
  String get contactsImportErr => 'Увоз контаката није успео';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Успешно увезено $noContacts контаката';
  }

  @override
  String get copied => 'Копирано';

  @override
  String get copy => 'Копирај';

  @override
  String get copyAddress => 'Копирај Адресу';

  @override
  String get copyErrorButton => 'Грешка при Копирању';

  @override
  String get createAPasswordHeader => 'Креирај шифру.';

  @override
  String get createPasswordFirstParagraph =>
      'Можеш креирати шифру ради додатног обезбеђења новчаника';

  @override
  String get createPasswordHint => 'Креирај шифру.';

  @override
  String get createPasswordSecondParagraph =>
      'Шифра је опционална, и ваш новчаник ће бити заштићен са ПИНом или Биометриком без обзира на шифру.';

  @override
  String get createPasswordSheetHeader => 'Креирај';

  @override
  String get currency => 'Валута';

  @override
  String get defaultAccountName => 'Адреса 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Примите $addressIndex';
  }

  @override
  String get defaultWalletName => 'Мој Новчаник';

  @override
  String get disablePasswordSheetHeader => 'Онемогући';

  @override
  String get disablePasswordSuccess => 'Шифра је успешно онемогућена';

  @override
  String get disableWalletPassword => 'Онемогући Шифру Новчаника';

  @override
  String get doContinue => 'Настави';

  @override
  String get dontShowAgain => 'Не приказуј поново';

  @override
  String get emptyCardIntroUtxos =>
      'Ово је УТИКСО таб. Сви УТИКСОс у вашем новчанику ће бити приказани овде.';

  @override
  String get emptyResult => 'Празан Резултат';

  @override
  String get emptyWalletName => 'Име Новчаника не може бити празно';

  @override
  String get encryptionFailedError => 'Неуспело постављање шифре новчаника';

  @override
  String get enterAddress => 'Унесите Адресу';

  @override
  String get enterAmount => 'Унесите износ';

  @override
  String get enterNote => 'Унесите белешку';

  @override
  String get enterPasswordHint => 'Унесите шифру';

  @override
  String get errorMessageCopied => 'Порука грешке је копирана у тастатуру';

  @override
  String get exampleCardIntro =>
      'Ово је таб за трансакције, Када пошаљете или примите трансакцију, приказађе се овде.';

  @override
  String get export => 'Извези';

  @override
  String get fee => 'Провизија';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Провизија  $amount $coin';
  }

  @override
  String get feeTitle => 'ПРОВИЗИЈА';

  @override
  String get fetchingTransactions => 'Преузимање Трансакција';

  @override
  String get fingerprintSeedBackup =>
      'Аутентификујте се да Бисте направили резервну копију тајне фразе.';

  @override
  String get goBackButton => 'Назад';

  @override
  String get gotItButton => 'Разумем!';

  @override
  String get import => 'Увези';

  @override
  String get importSecretPhrase => 'Увези Тајну Фразу';

  @override
  String get importSecretPhraseHint =>
      'Унесите ваше 24 речи тајне фразе испод.';

  @override
  String get importSecretPhraseHintCombo =>
      'Please enter your 12 or 24 word secret phrase below.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Please enter your 12 word secret phrase below.';

  @override
  String get importWallet => 'Увези Новчаник';

  @override
  String get importWalletDescription => 'Please select an option below.';

  @override
  String get instantly => 'Инстант';

  @override
  String get insufficientBalance => 'Недовољно Средстава';

  @override
  String get insufficientBalanceDetails =>
      'Немате довољно QDAG за ову трансакцију';

  @override
  String get invalidAddress => 'Унета адреса није валидна';

  @override
  String get invalidAmount => 'Неважећи Износ';

  @override
  String get invalidChecksumMessage =>
      ' Молимо проверите да ли је ваша Тајна Фраза унета исправно!';

  @override
  String get invalidKpubMessage =>
      'Please check that your extended public key is entered correctly!';

  @override
  String get invalidDestinationAddress => 'Одредишна Адреса није Важеђа';

  @override
  String get invalidPassword => 'Неисправна Лозинка';

  @override
  String get qdagMobile => 'Каспиум Новчаник';

  @override
  String get language => 'Језик';

  @override
  String get loadingTransactions => 'Учитавање трансакција...';

  @override
  String get lockAppSetting => 'Аутентификујте при покретању';

  @override
  String get locked => 'Закључано';

  @override
  String get loggingOutMessage => 'Одјављивање...';

  @override
  String get logout => 'Одјави се';

  @override
  String get logoutDialogContent =>
      'Да ли сте сигурни да желите да се одјавите са новчаника?';

  @override
  String get logoutOrSwitchWallet => 'Одјавите се / промените новчаник';

  @override
  String get manage => 'Управљај';

  @override
  String get manualEntry => 'Ручни Унос';

  @override
  String get networkHeader => 'Мрежа';

  @override
  String get newAddress => 'Нова Адреса';

  @override
  String get newWallet => 'Нови Новчаник';

  @override
  String get nextButton => 'Следеће';

  @override
  String get no => 'Не';

  @override
  String get noContactsExport => 'Нема контаката за извоз';

  @override
  String get noContactsImport => 'Нема нових контаката за увоз';

  @override
  String get noQrCodeFound => 'КЈУ-АР код није пронађен';

  @override
  String get noSkipButton => 'Не, Прескочи';

  @override
  String get noUppercase => 'НЕ';

  @override
  String get nodeAddress => 'Каспа Чвор';

  @override
  String get nodeDeleteMessage => 'Да ли сте сигурни да желите обрисати? ';

  @override
  String get nodeDeleteTitle => 'Обриши Конфигурације Каспа Чвора?';

  @override
  String get nodeNameEmpty => 'Име чвора не мозе бити празно';

  @override
  String get nodeNameHint => 'Унеси Име Чвора';

  @override
  String get nodeUrlHint => 'Унеси УРЛ Чвора';

  @override
  String get nodeUrlInvalid => 'УРЛ Чвора није валидан';

  @override
  String get nodesSheetTitle => 'Каспа Чворови';

  @override
  String get off => 'Искључено';

  @override
  String get on => 'Укључено';

  @override
  String get paperWallet => 'Папирни Новчаник';

  @override
  String get passwordBlank => 'Поље за шифру не може бити празно';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Више вам неће требати шифра како би отворили новчаник.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Ова шифра ће бити потребна за откључавање новчаника.';

  @override
  String get passwordsDontMatch => 'Шифре се не подударају';

  @override
  String get pasteMnemonicError =>
      'Садржај клипбоарда није валидна тајна фраза';

  @override
  String get pending => 'На чекању';

  @override
  String get pinConfirmError => 'Пинови се не подударају';

  @override
  String get pinConfirmTitle => 'Потврдите ваш ПИН';

  @override
  String get pinCreateTitle => 'Креирај ПИН са 6 цифара';

  @override
  String get pinEnterTitle => 'Унесите ПИН';

  @override
  String get pinInvalid => 'ПИН који сте унели није валидан';

  @override
  String get pinMethod => 'ПИН';

  @override
  String get pinSeedBackup => 'Унесите ПИН да Креирате Копију Тајне Фразе';

  @override
  String get preferences => 'Преференције';

  @override
  String get qrInvalidAddress => 'КЈУ-АР код не садржи валидну адресу';

  @override
  String get qrInvalidSeed =>
      'КЈУ-АР код не садржи валидно семе или приватан кључ';

  @override
  String get qrMnemonicError => 'КЈУ-АР код не садржи валидну тајну фразу';

  @override
  String get receive => 'Прими';

  @override
  String get receiveAddress => 'Адреса Примања';

  @override
  String get receiveAddressCopied => 'Адреса Примања Копирана';

  @override
  String get receiveIndex => 'Индекс Примања';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Прими $addressIndex';
  }

  @override
  String get received => 'Примљено';

  @override
  String get removeContact => 'Обриши Контакт';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Да ли сте сигурни да желите обрисати $contactName?';
  }

  @override
  String get removeWalletAction => 'Обриши Новчаник';

  @override
  String get removeWalletBiometricsMessage =>
      'Аутентификујте се Ради Брисања Новчаника';

  @override
  String get removeWalletDetail =>
      'Брисање овог новчаника ће обрисати Тајну Фразу и све податке везане за новчаник са овог уређаја. Уколико не постоји резевна копија Тајне Фразе нећете моћи поново приступити вашим средствима.';

  @override
  String get removeWalletPinMessage => 'Унеси ПИН да Обришеш Новчаник';

  @override
  String get removeWalletReassurance =>
      'Ако сте направили тачну резервну копију Тајне Фразе немате о чему да бринете.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Захтевај шифру при отварању овог новчаника?';

  @override
  String get restartSetupButton => 'Подешавање Поновног Покретања';

  @override
  String get scanQrCode => 'Скенирај КЈУ-АР Код';

  @override
  String get scanQrCodeError => 'Неуспело рашчлањавање КЈУ-АР кода';

  @override
  String get secretInfo =>
      'На следећем екрану, видећете вашу тајну фразу. Она је шифра за приступ вашим средствима. Од пресудног је значаја да направите резервну копију и да је никада не поделите нисаким.';

  @override
  String get secretInfoHeader => 'Безбедност на Првом Месту!';

  @override
  String get secretPhrase => 'Тајна Фраза';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Уколико изгубите овај уређај или деинсталирате апликацију, биће вам потребна ваша тајна фраза да повратите приступ средствима!';

  @override
  String get securityHeader => 'Безбедност';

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
  String get seedInvalid => 'Семе није валидно';

  @override
  String get send => 'Пошаљи';

  @override
  String get sendConfirm => 'Пошаљи';

  @override
  String get sendError => 'Дошло је до грешке. Молимо покушајте касније';

  @override
  String get sendNote => 'БЕЛЕШКА';

  @override
  String get sendToAddressTitle => 'До';

  @override
  String get sendTxProgressDescription =>
      'Молимо сачекајте док се трансакција шаље';

  @override
  String get sendTxProgressTitle => 'Трансакција се Шаље';

  @override
  String get sending => 'Пошаљи';

  @override
  String get sent => 'Послато';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Подеси Шифру';

  @override
  String get setPasswordSuccess => 'Шифра новчаника је успешно подешена';

  @override
  String get setWalletPassword => 'Подеси Шифру Новчаника';

  @override
  String get settingsHeader => 'Подешавања';

  @override
  String get settingsTransfer => 'Учитај са Папирног Новчаника';

  @override
  String get setupFailedMessage => 'Негде је дошло до грешке';

  @override
  String get shareQdagMobile => 'Подели Каспиум';

  @override
  String get shareQdagMobileSubject => 'Погледај Каспиум Новчаник';

  @override
  String get shareQdagMobileText =>
      'Погледај Каспиум - Каспа Мобилни Новчаник.\nВебсајт - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Негде је дошло до грешке';

  @override
  String get systemDefault => 'Системски Подразумевано';

  @override
  String get tapToHide => 'Кликни да сакријеш';

  @override
  String get tapToReveal => 'Кликни да откријеш';

  @override
  String get themeDark => 'Тамна Тема';

  @override
  String get themeHeader => 'Тема';

  @override
  String get themeLight => 'Светла Тема';

  @override
  String get thisWallet => '#Овај Новчаник';

  @override
  String get to => 'До';

  @override
  String get toAddress => 'До Адресе';

  @override
  String get tooManyFailedAttempts => 'Превише неуспелих покушаја откључавања.';

  @override
  String get totalValue => 'Укупна Вредност';

  @override
  String get transactionId => 'ИД Трансакције';

  @override
  String get transactionsUppercase => 'ТРАНСАКЦИЈЕ';

  @override
  String get transfer => 'Траснфер';

  @override
  String get transferClose => 'Кликните било где да затворите прозор.';

  @override
  String transferComplete(String amount) {
    return '$amount КАС је успешно пребачено у ваш Каспиум Новчаник.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Новчаник са сумом од $amount КАС је детектован.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Кликни да потврдиш слање средстава.\n';

  @override
  String get transferConfirmInfoThird => 'Пренос може трајати више секунди.';

  @override
  String get transferError =>
      'Дошло је до грешке приликом трансфера. Молимо покушајте касније.';

  @override
  String get transferHeader => 'Трансфер Средстава';

  @override
  String transferIntro(String button) {
    return 'Овај процес ће послати средства са папирног новчаника у ваш Каспиум новчаник\n\nПритисни \"$button\" да започнеш.';
  }

  @override
  String get transferLoading => 'Пребацивање';

  @override
  String get transferManualHint => 'Унесите семе испод.';

  @override
  String get transferNoFunds => 'Ово семе нема КАС на себи';

  @override
  String get transferQrScanError => 'Овај КЈУ-АР код не садржи валидно семе.';

  @override
  String get transferQrScanHint => 'Скенирај Каспа семе или приватни кључ';

  @override
  String get unconfirmed => 'непотврђено';

  @override
  String get notAccepted => 'not accepted';

  @override
  String get accepted => 'accepted';

  @override
  String get unknown => 'непознато';

  @override
  String get unlock => 'Откључај';

  @override
  String get unlockBiometrics => 'Аутентификуј се Ради Откључавања Новчаника';

  @override
  String get unlockPin => 'Унеси ПИН да Откључаш Новчаник';

  @override
  String get utxosUppercase => 'УТКСОс';

  @override
  String get viewAddress => 'Види Адресу';

  @override
  String get viewTransaction => 'Види Трансакцију';

  @override
  String get walletAddresses => 'Адреса Новчаника';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Име новчаника';

  @override
  String get walletNameDescription => 'Унесите име за ваш новчаник';

  @override
  String get walletNameHint => 'Име Новчаника';

  @override
  String get walletSetupAddressDiscovery => 'Покренуто Откривање Адреса';

  @override
  String get walletSetupMessage => 'Иницално подешавање новчаника';

  @override
  String get walletsTitle => 'Новчаници';

  @override
  String get warning => 'Упозорење';

  @override
  String welcomeMessage(String version) {
    return 'Добродошли! \n\nОво је верзија $version Каспиума - мобилног новчаника за Каспу';
  }

  @override
  String get welcomeText =>
      'Добродошли у Каспиум. Да започнете, можете креирати нов новчаник или увезти већ постојеђи.';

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
    return 'Након $_temp0';
  }

  @override
  String get yes => 'Да';

  @override
  String get yesButton => 'Да';

  @override
  String get yesUppercase => 'ДА';

  @override
  String get nodeNotSyncedException => 'Чвор није синхронизован';

  @override
  String get nodeNoUTXOIndexException => 'Чвор нема УТИКСО индекс';

  @override
  String get nodeSecureConnection => 'Безбедна веза';

  @override
  String get qdagUriInvalid => 'Invalid QuantumDAG URI';

  @override
  String get compoundUtxos => 'Compound transactions';

  @override
  String get compoundRequired => 'Compound required';

  @override
  String get compoundRequiredDescription =>
      'Imate mnogo malih neiskorišćenih izlaza (UTXO). Konsolidacija će ih spojiti u manji broj većih UTXO-a, pa će buduća slanja biti brža i možda sa nižim naknadama. Ovo kreira jednu ili više transakcija i podrazumeva mrežne naknade.';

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
