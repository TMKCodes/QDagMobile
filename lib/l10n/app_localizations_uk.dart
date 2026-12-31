// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get account => 'Рахунок';

  @override
  String get accounts => 'Рахунки';

  @override
  String get ackBackedUp =>
      'Ви впевнені, що зробили резервну копію вашої секретної seed-фрази ?';

  @override
  String get add => 'Додати';

  @override
  String get addAccount => 'Додати рахунок';

  @override
  String get addContact => 'Додати контакт';

  @override
  String get addNode => 'Додати ноду';

  @override
  String get addNodeFailed => 'Помилка додавання ноди QuantumDAG';

  @override
  String addNodeFailedMessage(String error) {
    return 'Невдало: $error';
  }

  @override
  String get addNodeSuccess => 'Нода додана успішно';

  @override
  String get addingNodeMessage =>
      'Будь-ласка, зачекайте, доки ми встановимо з\'єднання з нодою';

  @override
  String get addingNodeTitle => 'Додавання ноди';

  @override
  String get address => 'Адреса';

  @override
  String get addressCopied => 'Адресу скопійовано';

  @override
  String get addressCopiedFailed => 'Не вдалося скопіювати адресу';

  @override
  String get addressHint => 'Введіть адресу';

  @override
  String get addressMising => 'Будь-ласка, введіть адресу';

  @override
  String get addressShare => 'Поділитися адресою';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Додаткові налаштування';

  @override
  String get amount => 'Сума';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Сума $amount $coin';
  }

  @override
  String get amountMissing => 'Будь-ласка, введіть суму';

  @override
  String get amountZero => 'Сума не може бути рівна нулю';

  @override
  String get areYouSure => 'Ви впевнені?';

  @override
  String get authBiometricMessage => 'Авторизуйтесь, щоб додати гаманець';

  @override
  String get authMethod => 'Метод автентифікації';

  @override
  String get authPinMessage => 'Введіть PIN-код, щоб додати гаманець.';

  @override
  String get autoLockHeader => 'Автоматично блокувати';

  @override
  String get available => 'Доступно';

  @override
  String get backupConfirmButton => 'Резервну копію створено';

  @override
  String get backupSecretPhrase => 'Резервна копія секретної фрази';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Біометрія';

  @override
  String get blockExplorer => 'Дослідник блокчейну';

  @override
  String get cancel => 'Скасувати';

  @override
  String get change => 'Решта';

  @override
  String get changeAddress => 'Адреса решти';

  @override
  String get changeAddressCopied => 'Адресу решти скопійовано';

  @override
  String get changeIndex => 'Індекс решти';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Решта $addressIndex';
  }

  @override
  String get checkCameraPermission =>
      'Будь-ласка, перевірте права доступу до камери';

  @override
  String get clipboardEmpty => 'Буфер обміну порожній';

  @override
  String get close => 'Закрити';

  @override
  String get confirm => 'Підтвердити';

  @override
  String get confirmPasswordHint => 'Підтвердити пароль';

  @override
  String confirmations(String confirmations) {
    return '$confirmations підтведжень';
  }

  @override
  String get confirmed => 'підтверджено';

  @override
  String get confirming => 'підтверджується';

  @override
  String contactAdded(String contactName) {
    return '$contactName додано до контактів';
  }

  @override
  String contactAddressCopied(String address) {
    return 'адресу $address скопійовано';
  }

  @override
  String get contactExists => 'Такий контакт вже існує';

  @override
  String get contactHeader => 'Контакт';

  @override
  String get contactInvalid => 'Невірне ім\'я контакта';

  @override
  String get contactNameHint => 'Введіть ім\'я @';

  @override
  String get contactNameMissing => 'Введіть ім\'я контакта';

  @override
  String contactRemoved(String contactName) {
    return '$contactName було видалено з контактів!';
  }

  @override
  String get contactsHeader => 'Контакти';

  @override
  String get contactsImportErr => 'Не вдалося імпортувати контакти';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Успішно імпортовано $noContacts контактів';
  }

  @override
  String get copied => 'Скопійовано';

  @override
  String get copy => 'Копіювати';

  @override
  String get copyAddress => 'Копіювати адресу';

  @override
  String get copyErrorButton => 'Помилка копіювання';

  @override
  String get createAPasswordHeader => 'Встановити пароль.';

  @override
  String get createPasswordFirstParagraph =>
      'Ви можете встановити пароль для додаткового захисту вашого гаманця.';

  @override
  String get createPasswordHint => 'Встановити пароль';

  @override
  String get createPasswordSecondParagraph =>
      'Пароль є опціональним, в будь-якому разі ваш гаманець буде захищений вашим PIN-кодом або біометричними даними.';

  @override
  String get createPasswordSheetHeader => 'Створити';

  @override
  String get currency => 'Валюта';

  @override
  String get defaultAccountName => 'Адреса 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Отримання $addressIndex';
  }

  @override
  String get defaultWalletName => 'Мій гаманець';

  @override
  String get disablePasswordSheetHeader => 'Вимкнути';

  @override
  String get disablePasswordSuccess => 'Пароль було вимкнено';

  @override
  String get disableWalletPassword => 'Вимкнути пароль гаманця';

  @override
  String get doContinue => 'Продовжити';

  @override
  String get dontShowAgain => 'Не показувати знову';

  @override
  String get emptyCardIntroUtxos =>
      'Це вкладка невитраченого результату транзакції - UTXO. Усі UTXOs у вашому гаманці з\'являтимуться тут.';

  @override
  String get emptyResult => 'Порожній результат';

  @override
  String get emptyWalletName => 'Назва гаманця не може бути порожньою';

  @override
  String get encryptionFailedError => 'Не вдалося встановити пароль гаманця';

  @override
  String get enterAddress => 'Введіть адресу';

  @override
  String get enterAmount => 'Введіть суму';

  @override
  String get enterNote => 'Введіть примітку';

  @override
  String get enterPasswordHint => 'Введіть пароль';

  @override
  String get errorMessageCopied =>
      'Повідомлення про помилку скопійовано в буфер обміну';

  @override
  String get exampleCardIntro =>
      'Це вкладка транзакцій. Як тільки ви надішлете або отримаєте транзакцію - вона з\'явиться тут.';

  @override
  String get export => 'Експорт';

  @override
  String get fee => 'Комісія';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Комісія $amount $coin';
  }

  @override
  String get feeTitle => 'КОМІСІЯ';

  @override
  String get fetchingTransactions => 'Завантаження транзакцій';

  @override
  String get fingerprintSeedBackup =>
      'Автентифікуйтесь, щоб зробити резервну копію секретної seed-фрази.';

  @override
  String get goBackButton => 'Назад';

  @override
  String get gotItButton => 'Зрозуміло!';

  @override
  String get import => 'Імпортувати';

  @override
  String get importSecretPhrase => 'Імпортувати секретну фразу';

  @override
  String get importSecretPhraseHint =>
      'Будь-ласка, введіть вашу секретну seed фразу з 24-ох слів нижче.';

  @override
  String get importSecretPhraseHintCombo =>
      'Будь ласка, введіть свою секретну фразу з 12 або 24 слів нижче.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Будь ласка, введіть свою секретну фразу з 12 слів нижче.';

  @override
  String get importWallet => 'Імпортувати гаманець';

  @override
  String get importWalletDescription => 'Будь ласка, оберіть варіант нижче.';

  @override
  String get instantly => 'Миттєво';

  @override
  String get insufficientBalance => 'Недостатній баланс';

  @override
  String get insufficientBalanceDetails =>
      'У вас недостатньо QDAG для даної транзакції';

  @override
  String get invalidAddress => 'Введено неправильну адресу';

  @override
  String get invalidAmount => 'Неправильна сума';

  @override
  String get invalidChecksumMessage =>
      'Будь-ласка, перевірте правильність введення вашої \nсекретної seed-фрази!';

  @override
  String get invalidKpubMessage =>
      'Будь ласка, перевірте правильність введення вашого розширеного публічного ключа!';

  @override
  String get invalidDestinationAddress => 'Неправильна адреса призначення';

  @override
  String get invalidPassword => 'Невірний пароль';

  @override
  String get qdagMobile => 'Гаманець QuantumDAG Mobile';

  @override
  String get language => 'Мова';

  @override
  String get loadingTransactions => 'Завантаження транзакцій...';

  @override
  String get lockAppSetting => 'Аутентифікуватися при вході';

  @override
  String get locked => 'Заблоковано';

  @override
  String get loggingOutMessage => 'Вихід з системи...';

  @override
  String get logout => 'Вийти';

  @override
  String get logoutDialogContent =>
      'Ви впевнені, що хочете вийти з цього гаманця?';

  @override
  String get logoutOrSwitchWallet => 'Вийти / Змінити гаманець';

  @override
  String get manage => 'Управління';

  @override
  String get manualEntry => 'Ручне введення';

  @override
  String get networkHeader => 'Мережа';

  @override
  String get newAddress => 'Нова адреса';

  @override
  String get newWallet => 'Новий гаманець';

  @override
  String get nextButton => 'Далі';

  @override
  String get no => 'Ні';

  @override
  String get noContactsExport => 'Немає контактів для експорту';

  @override
  String get noContactsImport => 'Немає нових контактів для імпорту';

  @override
  String get noQrCodeFound => 'QR-Код не знайдено';

  @override
  String get noSkipButton => 'Ні, пропустити';

  @override
  String get noUppercase => 'НІ';

  @override
  String get nodeAddress => 'Нода QuantumDAG';

  @override
  String get nodeDeleteMessage => 'Ви впевнені, що бажаєте видалити?';

  @override
  String get nodeDeleteTitle => 'Видалити конфігурацію ноди QuantumDAG?';

  @override
  String get nodeNameEmpty => 'Назва ноди не може бути порожньою';

  @override
  String get nodeNameHint => 'Введіть назву ноди';

  @override
  String get nodeUrlHint => 'Введіть URL-адресу Ноди';

  @override
  String get nodeUrlInvalid => 'Невірна URL-адреса ноди';

  @override
  String get nodesSheetTitle => 'Ноди QuantumDAG';

  @override
  String get off => 'Вимкнено';

  @override
  String get on => 'Увімкнено';

  @override
  String get paperWallet => 'Паперовий гаманець';

  @override
  String get passwordBlank => 'Пароль не може бути порожнім';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Вам більше не знадобиться пароль, щоб відкрити цей гаманець.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Цей пароль буде необхідним, щоб відкрити даний гаманець.';

  @override
  String get passwordsDontMatch => 'Паролі не співпадають';

  @override
  String get pasteMnemonicError =>
      'Вміст буфера обміну не є дійсною секретною seed-фразою';

  @override
  String get pending => 'очікується';

  @override
  String get pinConfirmError => 'PIN-коди не співпадають';

  @override
  String get pinConfirmTitle => 'Підтвердіть ваш PIN-код';

  @override
  String get pinCreateTitle => 'Створіть PIN-код з 6-ти цифр';

  @override
  String get pinEnterTitle => 'Введіть PIN-код';

  @override
  String get pinInvalid => 'Введено невірний PIN-код';

  @override
  String get pinMethod => 'PIN-Код';

  @override
  String get pinSeedBackup =>
      'Введіть PIN-код, щоб створити резервну копію секретної seed-фрази';

  @override
  String get preferences => 'Налаштування';

  @override
  String get qrInvalidAddress => 'QR-Код не містить дійсну адресу';

  @override
  String get qrInvalidSeed =>
      'QR-код не містить правильної секретної seed-фрази або приватного ключа';

  @override
  String get qrMnemonicError =>
      'QR-код не містить правильної секретної seed-фрази';

  @override
  String get receive => 'Отримати';

  @override
  String get receiveAddress => 'Адреса отримання';

  @override
  String get receiveAddressCopied => 'Адресу отримання скопійовано';

  @override
  String get receiveIndex => 'Індекс отримання';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Отримання $addressIndex';
  }

  @override
  String get received => 'Отримано';

  @override
  String get removeContact => 'Видалити контакт';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Ви впевнені, що хочете видалити $contactName?';
  }

  @override
  String get removeWalletAction => 'Видалити гаманець';

  @override
  String get removeWalletBiometricsMessage =>
      'Авторизуйтесь, щоб видалити гаманець';

  @override
  String get removeWalletDetail =>
      'Видалення цього гаманця призведе до видалення секретної seed-фрази та всіх даних, пов\'язаних з гаманцем, з цього пристрою. Якщо ви не збережете резервну копію секретної seed-фрази - ви більше ніколи не зможете отримати доступ до своїх коштів.';

  @override
  String get removeWalletPinMessage => 'Введіть PIN-код для видалення гаманця';

  @override
  String get removeWalletReassurance =>
      'До тих пір, допоки ви створили та зберігаєте резервну копію секретної seed-фрази у безпечному місці - вам немає про що хвилюватися.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Вимагати пароль, щоб відкрити цей гаманець?';

  @override
  String get restartSetupButton => 'Перезапуск налаштувань';

  @override
  String get scanQrCode => 'Сканувати QR-код';

  @override
  String get scanQrCodeError => 'Не вдалося розпізнати QR-код';

  @override
  String get secretInfo =>
      'На наступному екрані ви побачите свою секретну seed-фразу. Це пароль для доступу до ваших коштів. Надзвичайно важливо, щоб ви створили його резервну копію і ніколи нікому її не повідомляли.';

  @override
  String get secretInfoHeader => 'Перш за все - безпека!';

  @override
  String get secretPhrase => 'Секретна seed-фраза';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Якщо ви втратите ваш пристрій або видалите додаток, вам обов\'язково та неминуче знадобиться ваша секретна seed-фраза, щоб відновити кошти!';

  @override
  String get securityHeader => 'Безпека';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to Access Security Settings';

  @override
  String get securitySettingsPin => 'Enter PIN to Access Security Settings';

  @override
  String get seed => 'Seed-фраза';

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
  String get seedInvalid => 'Невірна seed-фраза';

  @override
  String get send => 'Надіслати';

  @override
  String get sendConfirm => 'Надіслати';

  @override
  String get sendError => 'Виникла помилка. Будь-ласка, спробуйте ще раз';

  @override
  String get sendNote => 'НОТАТКА';

  @override
  String get sendToAddressTitle => 'До';

  @override
  String get sendTxProgressDescription =>
      'Будь-ласка, зачекайте, поки транзакція буде надіслана';

  @override
  String get sendTxProgressTitle => 'Надсилаємо транзакцію';

  @override
  String get sending => 'Надіслати';

  @override
  String get sent => 'Надіслано';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Встановити пароль';

  @override
  String get setPasswordSuccess => 'Пароль було успішно встановлено';

  @override
  String get setWalletPassword => 'Встановити пароль гаманця';

  @override
  String get settingsHeader => 'Налаштування';

  @override
  String get settingsTransfer => 'Завантажити з паперового гаманця';

  @override
  String get setupFailedMessage => 'Щось пішло не так';

  @override
  String get shareQdagMobile => 'Поділитися QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Спробуйте гаманець QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Спробуйте QuantumDAG Mobile - мобільний гаманець QuantumDAG.\nВебсайт - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Щось пішло не так';

  @override
  String get systemDefault => 'Системна за замовчуванням';

  @override
  String get tapToHide => 'Натисніть, щоб приховати';

  @override
  String get tapToReveal => 'Натисність, щоб показати';

  @override
  String get themeDark => 'Темна тема';

  @override
  String get themeHeader => 'Тема';

  @override
  String get themeLight => 'Світла тема';

  @override
  String get thisWallet => '#Цей гаманець';

  @override
  String get to => 'До';

  @override
  String get toAddress => 'На адресу';

  @override
  String get tooManyFailedAttempts =>
      'Занадто багато невдалих спроб розблокування.';

  @override
  String get totalValue => 'Загальна сума';

  @override
  String get transactionId => 'Ідентифікатор транзакції';

  @override
  String get transactionsUppercase => 'ТРАНЗАКЦІЇ';

  @override
  String get transfer => 'Переказ';

  @override
  String get transferClose => 'Натисніть будь-де, щоб закрити вікно.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG успішно перераховано до вашого гаманця QuantumDAG Mobile. \n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Виявлено гаманець з балансом $amount QDAG.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Натисніть \"Підтвердити\" для переказу коштів.\n';

  @override
  String get transferConfirmInfoThird =>
      'Виконання переказу може зайняти кілька секунд.';

  @override
  String get transferError =>
      'Під час переказу сталася помилка. Будь-ласка, спробуйте пізніше.';

  @override
  String get transferHeader => 'Переказати кошти';

  @override
  String transferIntro(String button) {
    return 'Цей процес перенесе кошти з паперового гаманця у ваш гаманець QuantumDAG Mobile.\n\nНатисніть кнопку \"$button\", щоб почати.';
  }

  @override
  String get transferLoading => 'Переказується';

  @override
  String get transferManualHint => 'Будь-ласка, введіть вашу seed-фразу нижче.';

  @override
  String get transferNoFunds => 'Ця seed-фраза не містить QDAG на балансі.';

  @override
  String get transferQrScanError =>
      'Цей QR-код не містить правильної seed-фрази.';

  @override
  String get transferQrScanHint =>
      'Сканувати seed-фразу \nQdag або приватний ключ';

  @override
  String get unconfirmed => 'непідтверджено';

  @override
  String get notAccepted => 'не прийнято';

  @override
  String get accepted => 'прийнято';

  @override
  String get unknown => 'невідомий';

  @override
  String get unlock => 'Розблокувати';

  @override
  String get unlockBiometrics => 'Автентифікуйтесь, щоб розблокувати гаманець';

  @override
  String get unlockPin => 'Введіть PIN-код, щоб розблокувати гаманець';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Переглянути адресу';

  @override
  String get viewTransaction => 'Переглянути транзакцію';

  @override
  String get walletAddresses => 'Адреси гаманця';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Назва гаманця';

  @override
  String get walletNameDescription => 'Введіть назву для вашого гаманця';

  @override
  String get walletNameHint => 'Назва гаманця';

  @override
  String get walletSetupAddressDiscovery => 'Запущено пошук адрес';

  @override
  String get walletSetupMessage => 'Створення гаманця';

  @override
  String get walletsTitle => 'Гаманці';

  @override
  String get warning => 'Попередження';

  @override
  String welcomeMessage(String version) {
    return 'Ласкаво просимо!\n\nЦе версія $version QuantumDAG Mobile - мобільного гаманця QuantumDAG.';
  }

  @override
  String get welcomeText =>
      'Вітаємо в QuantumDAG Mobile. Щоб розпочати, створіть новий гаманець або імпортуйте існуючий.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString хвилин',
      one: '1 хвилини',
    );
    return 'Після $_temp0';
  }

  @override
  String get yes => 'Так';

  @override
  String get yesButton => 'Так';

  @override
  String get yesUppercase => 'ТАК';

  @override
  String get nodeNotSyncedException => 'Нода не синхронізована';

  @override
  String get nodeNoUTXOIndexException => 'Нода не має індексу UTXO';

  @override
  String get nodeSecureConnection => 'Захищене з\'єднання';

  @override
  String get qdagUriInvalid => 'Невірний URI QuantumDAG';

  @override
  String get compoundUtxos => 'Об\'єднати транзакції';

  @override
  String get compoundRequired => 'Консолідувати дрібні UTXO';

  @override
  String get compoundRequiredDescription =>
      'У вас багато невеликих невитрачених виходів (UTXO). Консолідація об’єднає їх у меншу кількість більших UTXO, щоб майбутні перекази були швидшими та, можливо, із нижчими комісіями. Це створить одну або кілька транзакцій і спричинить мережеві комісії.';

  @override
  String get compoundUtxosDescription => 'Об\'єднати декілька UTXO в один';

  @override
  String get compoundUtxosConfirmation => 'Об\'єднати транзакції?';

  @override
  String get compoundingUtxos => 'Об\'єднування транзакцій';

  @override
  String get compoundingMessage => 'Будь ласка, зачекайте...';

  @override
  String get compoundSuccess => 'Об\'єднання завершено успішно';

  @override
  String get compoundFailure => 'Не вдалося об\'єднати транзакції';

  @override
  String get compoundTooFewUtxos => 'Потрібно принаймні два UTXO';

  @override
  String get balance => 'Баланс';

  @override
  String get maxSend => 'Надіслати максимум ';

  @override
  String get compoundUppercased => 'ОБ\'ЄДНАТИ';

  @override
  String get closeUppercased => 'ЗАКРИТИ';

  @override
  String get scanMoreAddresses => 'Сканувати більше адрес';

  @override
  String get addressDiscovery => 'Виявлення адрес';

  @override
  String get scanningTitle => 'Сканування';

  @override
  String get scanningDescription => 'Сканування нових адрес...';

  @override
  String get scanMore => 'СКАНУВАТИ БІЛЬШЕ';

  @override
  String get scanFailedMessage => 'Сканування не вдалося, спробуйте пізніше';

  @override
  String get indexHeader => 'Індекс';

  @override
  String get currentIndex => 'Поточний';

  @override
  String get scannedIndex => 'Відскановано';

  @override
  String get newIndex => 'Новий';

  @override
  String get addressFilterDialogTitle => 'Фільтр адрес';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Переглянути всі адреси';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Переглянути адреси з балансом';

  @override
  String get importOption24WordsTitle => 'Імпортувати секретну фразу з 24 слів';

  @override
  String get importOption24WordsDescription =>
      'Сумісний з консольним гаманцем CLI та Ledger';

  @override
  String get importOption12WordsTitle => 'Імпортувати секретну фразу з 12 слів';

  @override
  String get importOption12WordsDescription => 'Сумісний з веб-гаманцем та KDX';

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
      'Імпортувати гаманець тільки для перегладу';

  @override
  String get importOptionKpubDescription =>
      'Контролюйте баланс і транзакції гаманця за допомогою розширеного публічного ключа';

  @override
  String get importKpub => 'Імпортувати гаманець тільки для перегладу';

  @override
  String get importKpubHint =>
      'Будь ласка, введіть ваш розширений публічний ключ.';

  @override
  String get importKpubClipboardError =>
      'Вміст буфера обміну не є дійсним розширеним публічним ключем';

  @override
  String get importKpubQrCodeError =>
      'QR-код не містить дійсного розширеного публічного ключа';

  @override
  String get importKpubInvalidMessage =>
      'Будь ласка, перевірте, чи ваш розширений публічний ключ введено коректно!';

  @override
  String get receiveAddressListEmpty => 'Список адрес для отримування порожній';

  @override
  String get changeAddressListEmpty => 'Список адрес для решти порожній';

  @override
  String get hintAddressListEmpty =>
      'Перевірте фільтр адрес у верхньому правому кутку';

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
