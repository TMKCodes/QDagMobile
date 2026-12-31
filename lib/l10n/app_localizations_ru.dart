// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get account => 'Счёт';

  @override
  String get accounts => 'Счета';

  @override
  String get ackBackedUp =>
      'Вы уверены, что вы сохранили резервную копию вашей seed-фразы?';

  @override
  String get add => 'Добавить';

  @override
  String get addAccount => 'Добавить аккаунт';

  @override
  String get addContact => 'Добавить контакт';

  @override
  String get addNode => 'Добавить ноду';

  @override
  String get addNodeFailed => 'Не удалось добавить ноду QuantumDAG';

  @override
  String addNodeFailedMessage(String error) {
    return 'Не удалось: $error';
  }

  @override
  String get addNodeSuccess => 'Нода добавлена успешно';

  @override
  String get addingNodeMessage =>
      'Дождитесь, пожалуйста, установления связи с нодой';

  @override
  String get addingNodeTitle => 'Добавление ноды';

  @override
  String get address => 'Адрес';

  @override
  String get addressCopied => 'Адрес скопирован';

  @override
  String get addressCopiedFailed => 'Не удалось скопировать адрес';

  @override
  String get addressHint => 'Введите адрес';

  @override
  String get addressMising => 'Пожалуйста, введите адрес';

  @override
  String get addressShare => 'Поделиться адресом';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Copied';

  @override
  String get qdagUriCopyFailed => 'Failed to copy QuantumDAG URI';

  @override
  String get advancedHeader => 'Дополнительно';

  @override
  String get amount => 'Количество';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Количество $amount $coin';
  }

  @override
  String get amountMissing => 'Пожалуйста, введите сумму';

  @override
  String get amountZero => 'Сумма не может быть нулевой';

  @override
  String get areYouSure => 'Вы уверены?';

  @override
  String get authBiometricMessage =>
      'Аутентифицируйтесь, чтобы добавить кошелек';

  @override
  String get authMethod => 'Метод аутентификации';

  @override
  String get authPinMessage => 'Введите PIN-код, чтобы добавить кошелек';

  @override
  String get autoLockHeader => 'Блокировать автоматически';

  @override
  String get available => 'Доступно';

  @override
  String get backupConfirmButton => 'Я сделал резервную копию';

  @override
  String get backupSecretPhrase => 'Сделать резервную копию seed-фразы';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Биометрия';

  @override
  String get blockExplorer => 'Обозреватель блоков';

  @override
  String get cancel => 'Отмена';

  @override
  String get change => 'Сдача';

  @override
  String get changeAddress => 'Адрес сдачи';

  @override
  String get changeAddressCopied => 'Адрес сдачи скопирован';

  @override
  String get changeIndex => 'Индекс сдачи';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Адрес сдачи $addressIndex';
  }

  @override
  String get checkCameraPermission =>
      'Проверьте, пожалуйста, права на использование камеры';

  @override
  String get clipboardEmpty => 'Буфер обмена пуст';

  @override
  String get close => 'Закрыть';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get confirmPasswordHint => 'Подтвердите пароль';

  @override
  String confirmations(String confirmations) {
    return '$confirmations подтверждений';
  }

  @override
  String get confirmed => 'подтверждено';

  @override
  String get confirming => 'подтверждается';

  @override
  String contactAdded(String contactName) {
    return '$contactName добавлен в контакты';
  }

  @override
  String contactAddressCopied(String address) {
    return 'Адрес $address скопирован';
  }

  @override
  String get contactExists => 'Контакт уже существует';

  @override
  String get contactHeader => 'Контакт';

  @override
  String get contactInvalid => 'Недопустимое имя контакта';

  @override
  String get contactNameHint => 'Введите имя @';

  @override
  String get contactNameMissing => 'Выберите имя для контакта';

  @override
  String contactRemoved(String contactName) {
    return '$contactName удален из контактов!';
  }

  @override
  String get contactsHeader => 'Контакты';

  @override
  String get contactsImportErr => 'Не удалось импортировать контакты';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Успешно импортировано контактов: $noContacts';
  }

  @override
  String get copied => 'Скопировано';

  @override
  String get copy => 'Копировать';

  @override
  String get copyAddress => 'Копировать адрес';

  @override
  String get copyErrorButton => 'Ошибка копирования';

  @override
  String get createAPasswordHeader => 'Создать пароль.';

  @override
  String get createPasswordFirstParagraph =>
      'Вы можете создать пароль для дополнительной безопасности кошелька.';

  @override
  String get createPasswordHint => 'Создать пароль';

  @override
  String get createPasswordSecondParagraph =>
      'Пароль не является обязательным, ваш кошелек будет защищен PIN-кодом или биометрической информацией и без пароля.';

  @override
  String get createPasswordSheetHeader => 'Создать';

  @override
  String get currency => 'Валюта';

  @override
  String get defaultAccountName => 'Адрес 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Адрес получения $addressIndex';
  }

  @override
  String get defaultWalletName => 'Мой кошелек';

  @override
  String get disablePasswordSheetHeader => 'Отключить';

  @override
  String get disablePasswordSuccess => 'Пароль был отключен';

  @override
  String get disableWalletPassword => 'Отключить пароль';

  @override
  String get doContinue => 'Продолжить';

  @override
  String get dontShowAgain => 'Не показывать снова';

  @override
  String get emptyCardIntroUtxos =>
      'Это вкладка с выходом неизрасходованных транзакций - UTXO. Здесь будут отображаться все UTXO вашего кошелька.';

  @override
  String get emptyResult => 'Пустой результат';

  @override
  String get emptyWalletName => 'Имя кошелька не может быть пустым';

  @override
  String get encryptionFailedError => 'Не удалось установить пароль к кошельку';

  @override
  String get enterAddress => 'Введите адрес';

  @override
  String get enterAmount => 'Введите сумму';

  @override
  String get enterNote => 'Введите примечание';

  @override
  String get enterPasswordHint => 'Введите свой пароль';

  @override
  String get errorMessageCopied =>
      'Сообщение об ошибке скопировано в буфер обмена';

  @override
  String get exampleCardIntro =>
      'Это - вкладка с транзакциями. При получении или отправке транзакции она будет отображаться здесь.';

  @override
  String get export => 'Экспорт';

  @override
  String get fee => 'Комиссия';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Комиссия $amount $coin';
  }

  @override
  String get feeTitle => 'КОМИССИЯ';

  @override
  String get fetchingTransactions => 'Получение списка транзакций';

  @override
  String get fingerprintSeedBackup =>
      'Аутентификация для резервного копирования seed-фразы.';

  @override
  String get goBackButton => 'Назад';

  @override
  String get gotItButton => 'Готово!';

  @override
  String get import => 'Импорт';

  @override
  String get importSecretPhrase => 'Импортировать секретную фразу';

  @override
  String get importSecretPhraseHint =>
      'Пожалуйста, введите вашу секретную фразу из 24 слов ниже. Каждое слово должно быть разделено пробелом.';

  @override
  String get importSecretPhraseHintCombo =>
      'Пожалуйста, введите свою секретную фразу из 12 или 24 слов ниже.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Пожалуйста, введите свою секретную фразу из 12 слов ниже.';

  @override
  String get importWallet => 'Импортировать';

  @override
  String get importWalletDescription => 'Пожалуйста, выберите вариант ниже.';

  @override
  String get instantly => 'Мгновенно';

  @override
  String get insufficientBalance => 'Недостаточный баланс';

  @override
  String get insufficientBalanceDetails =>
      'У вас не хватает QDAG для этой транзакции';

  @override
  String get invalidAddress => 'Введен неверный адрес';

  @override
  String get invalidAmount => 'Недопустимое количество';

  @override
  String get invalidChecksumMessage =>
      'Удостоверьтесь, пожалуйста, что секретная фраза\nвведена корректно!';

  @override
  String get invalidKpubMessage =>
      'Проверьте, пожалуйста, правильность ввода расширенного публичного ключа!';

  @override
  String get invalidDestinationAddress => 'Неверный адрес назначения';

  @override
  String get invalidPassword => 'Неправильный пароль';

  @override
  String get qdagMobile => 'Кошелёк QuantumDAG Mobile';

  @override
  String get language => 'Язык';

  @override
  String get loadingTransactions => 'Загрузка переводов...';

  @override
  String get lockAppSetting => 'Аутентификация при запуске';

  @override
  String get locked => 'Заблокировано';

  @override
  String get loggingOutMessage => 'Выход из аккаунта...';

  @override
  String get logout => 'Выход';

  @override
  String get logoutDialogContent => 'Вы уверены, что хотите выйти из кошелька?';

  @override
  String get logoutOrSwitchWallet => 'Выйти / Сменить кошелёк';

  @override
  String get manage => 'Управление';

  @override
  String get manualEntry => 'Ручной ввод';

  @override
  String get networkHeader => 'Сеть';

  @override
  String get newAddress => 'Новый адрес';

  @override
  String get newWallet => 'Новый кошелёк';

  @override
  String get nextButton => 'Далее';

  @override
  String get no => 'Нет';

  @override
  String get noContactsExport => 'Нет контактов для экспорта';

  @override
  String get noContactsImport => 'Нет контактов для импорта';

  @override
  String get noQrCodeFound => 'QR-код не обнаружен';

  @override
  String get noSkipButton => 'Нет, пропустить';

  @override
  String get noUppercase => 'Нет';

  @override
  String get nodeAddress => 'Нода QuantumDAG';

  @override
  String get nodeDeleteMessage => 'Вы уверены, что хотите удалить?';

  @override
  String get nodeDeleteTitle => 'Удалить конфигурацию ноды QuantumDAG?';

  @override
  String get nodeNameEmpty => 'Имя ноды не может быть пустым';

  @override
  String get nodeNameHint => 'Введите имя ноды';

  @override
  String get nodeUrlHint => 'Введите URL-адрес ноды';

  @override
  String get nodeUrlInvalid => 'Неверный URL-адрес ноды';

  @override
  String get nodesSheetTitle => 'Ноды QuantumDAG';

  @override
  String get off => 'Выкл.';

  @override
  String get on => 'Вкл.';

  @override
  String get paperWallet => 'Бумажный кошелёк';

  @override
  String get passwordBlank => 'Пароль не может быть пустым';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Вам больше не понадобится пароль, чтобы открыть этот кошелек.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Этот пароль будет нужен, чтобы открыть даный кошелёк.';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get pasteMnemonicError =>
      'Содержимое буфера обмена не является корректной seed-фразой';

  @override
  String get pending => 'в ожидании';

  @override
  String get pinConfirmError => 'PIN-коды не совпадают';

  @override
  String get pinConfirmTitle => 'Подтвердите PIN-код';

  @override
  String get pinCreateTitle => 'Создайте 6-значный PIN-код';

  @override
  String get pinEnterTitle => 'Введите PIN-код';

  @override
  String get pinInvalid => 'Введён неверный PIN-код';

  @override
  String get pinMethod => 'PIN-код';

  @override
  String get pinSeedBackup =>
      'Введите PIN-код, чтобы выполнить резервное копирование seed-фразы';

  @override
  String get preferences => 'Предпочтения';

  @override
  String get qrInvalidAddress => 'QR-код не содержит корректного адреса';

  @override
  String get qrInvalidSeed =>
      'QR-код не содержит корректной seed-фразы или приватного ключа';

  @override
  String get qrMnemonicError => 'QR-код не содержит корректной seed-фразы';

  @override
  String get receive => 'Получить';

  @override
  String get receiveAddress => 'Адрес получения';

  @override
  String get receiveAddressCopied => 'Адрес получения скопирован';

  @override
  String get receiveIndex => 'Индекс адреса получения';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Адрес получения $addressIndex';
  }

  @override
  String get received => 'Получено';

  @override
  String get removeContact => 'Удалить контакт';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Вы уверены, что хотите удалить $contactName?';
  }

  @override
  String get removeWalletAction => 'Удалить кошелек';

  @override
  String get removeWalletBiometricsMessage =>
      'Аутентифицируйтесь, чтобы удалить кошелек';

  @override
  String get removeWalletDetail =>
      'Удаление кошелька удалит с этого устройства seed-фразу кошелька и все относящиеся к нему данные. Если вы не создали и сохранили резервную копию seed-фразы в надежном месте - вы больше никогда не сможете получить доступ к своим средствам.';

  @override
  String get removeWalletPinMessage => 'Введите PIN-код, чтобы удалить кошелек';

  @override
  String get removeWalletReassurance =>
      'Если вы сохранили seed-фразу в безопасном месте - вам не о чем беспокоиться.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Требовать пароль для открытия кошелька?';

  @override
  String get restartSetupButton => 'Перезапустить установку';

  @override
  String get scanQrCode => 'Сканировать QR-код';

  @override
  String get scanQrCodeError => 'Не удалось распознать содержимое QR-кода';

  @override
  String get secretInfo =>
      'На следующем экране вы увидите свою seed-фразу. Она - ключ для управления вашими средствами. Крайне важно, чтобы вы создали ее резервную копию и никогда никому ee не передавали.';

  @override
  String get secretInfoHeader => 'Безопасность прежде всего!';

  @override
  String get secretPhrase => 'Секретная фраза';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Если вы потеряете свое устройство или удалите приложение, вам понадобится ваша секретная seed фраза - чтобы вернуть свои средства!';

  @override
  String get securityHeader => 'Безопасность';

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
  String get seedInvalid => 'Некорректная seed-фраза';

  @override
  String get send => 'Отправить';

  @override
  String get sendConfirm => 'Отправить';

  @override
  String get sendError => 'Произошла ошибка. Попробуйте позже.';

  @override
  String get sendNote => 'ЗАМЕТКА';

  @override
  String get sendToAddressTitle => 'На';

  @override
  String get sendTxProgressDescription =>
      'Пожалуйста, подождите, пока транзакция будет отправлена';

  @override
  String get sendTxProgressTitle => 'Отправка транзакции';

  @override
  String get sending => 'Отправить';

  @override
  String get sent => 'Отправлено';

  @override
  String get sentTo => 'Sent to';

  @override
  String get setPassword => 'Установить пароль';

  @override
  String get setPasswordSuccess => 'Пароль был успешно установлен';

  @override
  String get setWalletPassword => 'Установить пароль кошелька';

  @override
  String get settingsHeader => 'Настройки';

  @override
  String get settingsTransfer => 'Загрузить с бумажного кошелька';

  @override
  String get setupFailedMessage => 'Что-то пошло не так';

  @override
  String get shareQdagMobile => 'Поделиться QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Попробуйте кошелёк QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Попробуйте QuantumDAG Mobile - мобильный кошелёк QuantumDAG.\nВеб-сайт - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Что-то пошло не так';

  @override
  String get systemDefault => 'По умолчанию';

  @override
  String get tapToHide => 'Нажмите, чтобы скрыть';

  @override
  String get tapToReveal => 'Нажмите, чтобы показать';

  @override
  String get themeDark => 'Темная тема';

  @override
  String get themeHeader => 'Тема';

  @override
  String get themeLight => 'Светлая тема';

  @override
  String get thisWallet => '#Этот кошелек';

  @override
  String get to => 'На';

  @override
  String get toAddress => 'На адрес';

  @override
  String get tooManyFailedAttempts => 'Много неудачных попыток разблокировки.';

  @override
  String get totalValue => 'Общая сумма';

  @override
  String get transactionId => 'Идентификатор транзакции';

  @override
  String get transactionsUppercase => 'ТРАНЗАКЦИИ';

  @override
  String get transfer => 'Отправить';

  @override
  String get transferClose => 'Нажмите в любом месте, чтобы закрыть окно.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG успешно переведено в кошелёк QuantumDAG Mobile.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Обнаружен кошелёк с балансом $amount QDAG.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Для перевода средств нажмите кнопку \'подтвердить\'.\n';

  @override
  String get transferConfirmInfoThird =>
      'Перевод может занять несколько секунд.';

  @override
  String get transferError =>
      'Во время передачи произошла ошибка. Пожалуйста, попробуйте позже.';

  @override
  String get transferHeader => 'Перевод средств';

  @override
  String transferIntro(String button) {
    return 'Этот процесс переведёт средства с бумажного кошелька на ваш кошелёк QuantumDAG Mobile.\n\nНажмите кнопку \"$button\" чтобы начать.';
  }

  @override
  String get transferLoading => 'Переводиться';

  @override
  String get transferManualHint => 'Пожалуйста, введите вашу seed-фразу ниже.';

  @override
  String get transferNoFunds => 'Эта seed-фраза не имеет QDAG.';

  @override
  String get transferQrScanError =>
      'Этот QR-код не содержит достоверной seed-фразы.';

  @override
  String get transferQrScanHint =>
      'Сканировать seed-фразу \nQdag или приватный ключ';

  @override
  String get unconfirmed => 'неподтверждено';

  @override
  String get notAccepted => 'не принято';

  @override
  String get accepted => 'принято';

  @override
  String get unknown => 'неизвестно';

  @override
  String get unlock => 'Разблокировать';

  @override
  String get unlockBiometrics =>
      'Аутентифицируйтесь для разблокировки кошелька';

  @override
  String get unlockPin => 'Введите PIN-код для разблокировки кошелька';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Посмотреть адрес';

  @override
  String get viewTransaction => 'Посмотреть транзакцию';

  @override
  String get walletAddresses => 'Адреса кошелька';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get walletName => 'Имя кошелька';

  @override
  String get walletNameDescription => 'Введите имя своего кошелька';

  @override
  String get walletNameHint => 'Имя кошелька';

  @override
  String get walletSetupAddressDiscovery => 'Выполняется обнаружение адресов';

  @override
  String get walletSetupMessage => 'Создание кошелька';

  @override
  String get walletsTitle => 'Кошельки';

  @override
  String get warning => 'Предупреждение';

  @override
  String welcomeMessage(String version) {
    return 'Добро пожаловать!\n\nЭто версия $version QuantumDAG Mobile - мобильного кошелька QuantumDAG';
  }

  @override
  String get welcomeText =>
      'Добро пожаловать в QuantumDAG Mobile. Вы можете создать новый кошелек или импортировать уже существующий.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString минут',
      one: '1 минуту',
    );
    return 'Через $_temp0.';
  }

  @override
  String get yes => 'Да';

  @override
  String get yesButton => 'Да';

  @override
  String get yesUppercase => 'ДА';

  @override
  String get nodeNotSyncedException => 'Нода не синхронизирована';

  @override
  String get nodeNoUTXOIndexException => 'Нода не имеет индекса UTXO ';

  @override
  String get nodeSecureConnection => 'Безопасное соединение';

  @override
  String get qdagUriInvalid => 'Недействительный URI QuantumDAG';

  @override
  String get compoundUtxos => 'Сложить транзакции';

  @override
  String get compoundRequired => 'Консолидация мелких UTXO';

  @override
  String get compoundRequiredDescription =>
      'У вас много небольших непотраченных выходов (UTXO). Консолидация объединит их в меньшее количество крупных UTXO, чтобы будущие переводы выполнялись быстрее и, возможно, стоили дешевле. Это создаст одну или несколько транзакций и повлечёт сетевые комиссии.';

  @override
  String get compoundUtxosDescription => 'Сложить несколько UTXO в один';

  @override
  String get compoundUtxosConfirmation => 'Сложить транзакции?';

  @override
  String get compoundingUtxos => 'Сложение транзакций';

  @override
  String get compoundingMessage => 'Пожалуйста, подождите...';

  @override
  String get compoundSuccess => 'Сложение успешно';

  @override
  String get compoundFailure => 'Не удалось сложить транзакции';

  @override
  String get compoundTooFewUtxos => 'Необходимо наличие не менее двух UTXO';

  @override
  String get balance => 'Баланс';

  @override
  String get maxSend => 'Отправить максимум';

  @override
  String get compoundUppercased => 'СЛОЖИТЬ';

  @override
  String get closeUppercased => 'ЗАКРЫТЬ';

  @override
  String get scanMoreAddresses => 'Сканировать дополнительные адреса';

  @override
  String get addressDiscovery => 'Обнаружение адресов';

  @override
  String get scanningTitle => 'Сканирование';

  @override
  String get scanningDescription => 'Сканирование для поиска новых адресов...';

  @override
  String get scanMore => 'СКАНИРОВАТЬ БОЛЬШЕ';

  @override
  String get scanFailedMessage =>
      'Сканирование не удалось, повторите попытку позже';

  @override
  String get indexHeader => 'Индекс';

  @override
  String get currentIndex => 'Текущий';

  @override
  String get scannedIndex => 'Отсканировано';

  @override
  String get newIndex => 'Новый';

  @override
  String get addressFilterDialogTitle => 'Фильтр адресов';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Просмотреть все адреса';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Просмотреть адреса с балансом';

  @override
  String get importOption24WordsTitle =>
      'Импортировать секретную фразу из 24 слов';

  @override
  String get importOption24WordsDescription =>
      'Совместим с кошельком командной строки CLI и Ledger';

  @override
  String get importOption12WordsTitle =>
      'Импортировать секретную фразу из 12 слов';

  @override
  String get importOption12WordsDescription =>
      'Совместим с кошельком командной строки CLI и Ledger';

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
      'Импортировать кошелек только для просмотра';

  @override
  String get importOptionKpubDescription =>
      'Наблюдать за балансом и транзакциями кошелька с помощью расширенного публичного ключа';

  @override
  String get importKpub => 'Импортировать кошелек только для просмотра';

  @override
  String get importKpubHint =>
      'Пожалуйста, введите свой расширенный публичный ключ.';

  @override
  String get importKpubClipboardError =>
      'Содержимое буфера обмена не является действительным расширенным публичным ключом';

  @override
  String get importKpubQrCodeError =>
      'QR-код не содержит действительного расширенного публичного ключа';

  @override
  String get importKpubInvalidMessage =>
      'Проверьте, пожалуйста, правильность ввода расширенного публичного ключа!';

  @override
  String get receiveAddressListEmpty => 'Список адресов для получения пуст';

  @override
  String get changeAddressListEmpty => 'Список адресов для сдачи пуст';

  @override
  String get hintAddressListEmpty =>
      'Проверьте фильтр адресов в правом верхнем углу';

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
