// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get account => 'Hesap';

  @override
  String get accounts => 'Hesaplar';

  @override
  String get ackBackedUp => 'Gizli cümlenizi yedeklediğinizden emin misiniz?';

  @override
  String get add => 'Ekle';

  @override
  String get addAccount => 'Hesap Ekle';

  @override
  String get addContact => 'Kişi Ekle';

  @override
  String get addNode => 'Node Ekle';

  @override
  String get addNodeFailed => 'QuantumDAG node\'u ekleme işlemi başarısız';

  @override
  String addNodeFailedMessage(String error) {
    return 'Başarısız: $error';
  }

  @override
  String get addNodeSuccess => 'Node Başarıyla Eklendi';

  @override
  String get addingNodeMessage =>
      'Node ile iletişim kurulurken lütfen bekleyin';

  @override
  String get addingNodeTitle => 'Node Ekleniyor';

  @override
  String get address => 'Adres';

  @override
  String get addressCopied => 'Adres Kopyalandı';

  @override
  String get addressCopiedFailed => 'Adres kopyalanamadı';

  @override
  String get addressHint => 'Adres Gir';

  @override
  String get addressMising => 'Lütfen Bir Adres Girin';

  @override
  String get addressShare => 'Adresi Paylaş';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Adresi Kopyalandı';

  @override
  String get qdagUriCopyFailed => 'QuantumDAG URI adresi kopyalanamadı';

  @override
  String get advancedHeader => 'Gelişmiş';

  @override
  String get amount => 'Miktar';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Miktar $amount $coin';
  }

  @override
  String get amountMissing => 'Lütfen Bir Miktar Girin';

  @override
  String get amountZero => 'Miktar, sıfır olamaz';

  @override
  String get areYouSure => 'Emin misiniz?';

  @override
  String get authBiometricMessage =>
      'Cüzdan Eklemek için Kimliğinizi Doğrulayın';

  @override
  String get authMethod => 'Doğrulama Metodu';

  @override
  String get authPinMessage => 'Cüzdan Eklemek için PIN kodunu girin';

  @override
  String get autoLockHeader => 'Otomatik Kilitle';

  @override
  String get available => 'Mevcut';

  @override
  String get backupConfirmButton => 'Yedekledim';

  @override
  String get backupSecretPhrase => 'Gizli Cümleyi Yedekle';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biyometrik';

  @override
  String get blockExplorer => 'Blok Tarayıcı';

  @override
  String get cancel => 'İptal';

  @override
  String get change => 'Para Üstü';

  @override
  String get changeAddress => 'Para Üstü Adresi';

  @override
  String get changeAddressCopied => 'Para üstü adresi kopyalandı';

  @override
  String get changeIndex => 'Para Üstü Dizini';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Para üstü $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Lütfen kamera izinlerini kontrol edin';

  @override
  String get clipboardEmpty => 'Pano boş';

  @override
  String get close => 'Kapat';

  @override
  String get confirm => 'Onayla';

  @override
  String get confirmPasswordHint => 'Şifreyi onayla';

  @override
  String confirmations(String confirmations) {
    return '$confirmations onay';
  }

  @override
  String get confirmed => 'onaylandı';

  @override
  String get confirming => 'onaylanıyor';

  @override
  String contactAdded(String contactName) {
    return '$contactName rehbere eklendi!';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address adresi kopyalandı';
  }

  @override
  String get contactExists => 'Bu Kişi Zaten Mevcut';

  @override
  String get contactHeader => 'Kişi';

  @override
  String get contactInvalid => 'Geçersiz Kişi İsmi';

  @override
  String get contactNameHint => 'Bir İsim Girin @';

  @override
  String get contactNameMissing => 'Bu Kişi için bir isim seçin';

  @override
  String contactRemoved(String contactName) {
    return '$contactName rehberden silindi!';
  }

  @override
  String get contactsHeader => 'Rehber';

  @override
  String get contactsImportErr => 'Rehberi içe aktarmada sorun oluştu';

  @override
  String contactsImportSuccess(String noContacts) {
    return '$noContacts kişi başarıyla içe aktarıldı';
  }

  @override
  String get copied => 'Kopyalandı';

  @override
  String get copy => 'Kopyala';

  @override
  String get copyAddress => 'Adresi Kopyala';

  @override
  String get copyErrorButton => 'Kopyalama Hatası';

  @override
  String get createAPasswordHeader => 'Bir şifre oluşturun.';

  @override
  String get createPasswordFirstParagraph =>
      'Cüzdanınızı daha güvenli hale getirmek için bir şifre oluşturabilirsiniz.';

  @override
  String get createPasswordHint => 'Şifre oluştur';

  @override
  String get createPasswordSecondParagraph =>
      'Şifre isteğe bağlıdır. Şifre belirlemeseniz de cüzdanınız PIN kodu veya biyometrik doğrulama ile korunur.';

  @override
  String get createPasswordSheetHeader => 'Oluştur';

  @override
  String get currency => 'Para Birimi';

  @override
  String get defaultAccountName => '1. Adres';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Al $addressIndex';
  }

  @override
  String get defaultWalletName => 'Cüzdanım';

  @override
  String get disablePasswordSheetHeader => 'Devre Dışı Bırak';

  @override
  String get disablePasswordSuccess => 'Şifre devre dışı bırakıldı';

  @override
  String get disableWalletPassword => 'Cüzdan Şifresini Devre Dışı Bırak';

  @override
  String get doContinue => 'Devam et';

  @override
  String get dontShowAgain => 'Tekrar gösterme';

  @override
  String get emptyCardIntroUtxos =>
      'Burası UTXO sekmesi. Cüzdanınızdaki tüm UTXO işlemleri burada gösterilir.';

  @override
  String get emptyResult => 'Boş Sonuç';

  @override
  String get emptyWalletName => 'Cüzdan İsmi boş bırakılamaz';

  @override
  String get encryptionFailedError =>
      'Cüzdan şifresi oluşturma işlemi başarısız';

  @override
  String get enterAddress => 'Adres Girin';

  @override
  String get enterAmount => 'Miktar Girin';

  @override
  String get enterNote => 'Not Gir';

  @override
  String get enterPasswordHint => 'Şifrenizi girin';

  @override
  String get errorMessageCopied => 'Hata mesajı panoya kopyalandı';

  @override
  String get exampleCardIntro =>
      'Burası işlemler sekmesi. Gönderilen ya da alınan bir işlem olduğunda işlemler burada gösterilir.';

  @override
  String get export => 'Dışa Aktar';

  @override
  String get fee => 'Ücret';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Ücret $amount $coin';
  }

  @override
  String get feeTitle => 'ÜCRET';

  @override
  String get fetchingTransactions => 'İşlemler Çekiliyor';

  @override
  String get fingerprintSeedBackup =>
      'Gizli Cümleyi Yedeklemek için Kimliğinizi Doğrulayın';

  @override
  String get goBackButton => 'Geri Git';

  @override
  String get gotItButton => 'Anladım!';

  @override
  String get import => 'İçe Aktar';

  @override
  String get importSecretPhrase => 'Gizli Cümle Aktar';

  @override
  String get importSecretPhraseHint =>
      'Lütfen 24 kelimelik gizli cümlenizi aşağıya girin.';

  @override
  String get importSecretPhraseHintCombo =>
      'Lütfen 12 veya 24 kelimelik gizli cümlenizi aşağıya girin.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Lütfen 12 kelimelik gizli cümlenizi aşağıya girin.';

  @override
  String get importWallet => 'Cüzdanı İçe Aktar';

  @override
  String get importWalletDescription => 'Lütfen aşağıdaki bir seçeneği seçin.';

  @override
  String get instantly => 'Hemen';

  @override
  String get insufficientBalance => 'Yetersiz Bakiye';

  @override
  String get insufficientBalanceDetails =>
      'Bu işlem için elinizde yeterince QDAG bulunmuyor';

  @override
  String get invalidAddress => 'Girilen adres geçerli değil';

  @override
  String get invalidAmount => 'Geçersiz Miktar';

  @override
  String get invalidChecksumMessage =>
      'Lütfen Gizli Cümlenizin doğru girildiğinden emin olun!';

  @override
  String get invalidKpubMessage =>
      'Lütfen genişletilmiş herkese açık anahtarınızın (public key) doğru girildiğinden emin olun!';

  @override
  String get invalidDestinationAddress => 'Hedef Adres Geçersiz';

  @override
  String get invalidPassword => 'Geçersiz Şifre';

  @override
  String get qdagMobile => 'QuantumDAG Mobile Wallet';

  @override
  String get language => 'Dil';

  @override
  String get loadingTransactions => 'İşlemler Yükleniyor...';

  @override
  String get lockAppSetting => 'Başlangıçta Kimlik Doğrula';

  @override
  String get locked => 'Kilitli';

  @override
  String get loggingOutMessage => 'Çıkış yapılıyor...';

  @override
  String get logout => 'Çıkış Yap';

  @override
  String get logoutDialogContent =>
      'Bu cüzdandan çıkış yapmak istediğinizden emin misiniz?';

  @override
  String get logoutOrSwitchWallet => 'Çıkış Yap / Cüzdan Değiştir';

  @override
  String get manage => 'Yönet';

  @override
  String get manualEntry => 'Manuel Giriş';

  @override
  String get networkHeader => 'Ağ';

  @override
  String get newAddress => 'Yeni Adres';

  @override
  String get newWallet => 'Yeni Cüzdan';

  @override
  String get nextButton => 'İleri';

  @override
  String get no => 'Hayır';

  @override
  String get noContactsExport => 'Dışa aktarılabilecek bir kişi bulunamadı';

  @override
  String get noContactsImport => 'İçe aktarılacak yeni bir kişi bulunamadı';

  @override
  String get noQrCodeFound => 'QR kod bulunamadı';

  @override
  String get noSkipButton => 'Hayır, Atla';

  @override
  String get noUppercase => 'HAYIR';

  @override
  String get nodeAddress => 'QuantumDAG Node\'u';

  @override
  String get nodeDeleteMessage => 'Silmek istediğinizden emin misiniz?';

  @override
  String get nodeDeleteTitle => 'QuantumDAG Node Ayarları Silinsin mi?';

  @override
  String get nodeNameEmpty => 'Node adı boş bırakılamaz';

  @override
  String get nodeNameHint => 'Node İsmi Girin';

  @override
  String get nodeUrlHint => 'Node Bağlantısı Girin';

  @override
  String get nodeUrlInvalid => 'Geçersiz node bağlantısı';

  @override
  String get nodesSheetTitle => 'QuantumDAG Node\'ları';

  @override
  String get off => 'Kapalı';

  @override
  String get on => 'Açık';

  @override
  String get paperWallet => 'Kağıt Cüzdan';

  @override
  String get passwordBlank => 'Şifre alanı boş olamaz';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Bu cüzdanı açmak için bir şifreye ihtiyacınız olmayacak.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Bu şifre, bu cüzdanı açmak için gerekecek.';

  @override
  String get passwordsDontMatch => 'Şifreler eşleşmiyor';

  @override
  String get pasteMnemonicError =>
      'Panodaki içerik geçerli bir gizli cümle değil';

  @override
  String get pending => 'beklemede';

  @override
  String get pinConfirmError => 'PIN kodları uyuşmuyor';

  @override
  String get pinConfirmTitle => 'PIN kodunuzu onaylayın';

  @override
  String get pinCreateTitle => '6 haneli bir PIN kodu oluşturun';

  @override
  String get pinEnterTitle => 'PIN kodunu girin';

  @override
  String get pinInvalid => 'Geçersiz bir PIN kodu girdiniz';

  @override
  String get pinMethod => 'PIN Kodu';

  @override
  String get pinSeedBackup => 'Gizli Cümleyi Yedeklemek için PIN Kodunu Girin';

  @override
  String get preferences => 'Tercihler';

  @override
  String get qrInvalidAddress => 'QR kodu geçerli bir adres içermiyor';

  @override
  String get qrInvalidSeed =>
      'QR kodu geçerli bir anahtar cümle (seed) ya da özel anahtar içermiyor';

  @override
  String get qrMnemonicError => 'QR kodu geçerli bir gizli cümle içermiyor';

  @override
  String get receive => 'İste';

  @override
  String get receiveAddress => 'Alma Adresi';

  @override
  String get receiveAddressCopied => 'Alma adresi kopyalandı';

  @override
  String get receiveIndex => 'Alma Dizini';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Al $addressIndex';
  }

  @override
  String get received => 'Alındı';

  @override
  String get removeContact => 'Kişiyi Sil';

  @override
  String removeContactConfirmation(String contactName) {
    return '$contactName kişisini silmek istediğinizden emin misiniz?';
  }

  @override
  String get removeWalletAction => 'Cüzdanı Kaldır';

  @override
  String get removeWalletBiometricsMessage =>
      'Cüzdanı Kaldırmak için Kimliğinizi Doğrulayın';

  @override
  String get removeWalletDetail =>
      'Bu cüzdanı kaldırdığınızda Gizli Cümle ve bu cihazdaki cüzdanla ilgili tüm veriler silinir. Gizli Cümlenizi yedeklemediyseniz bu cüzdandaki varlıklarınıza bir daha asla erişemezsiniz.';

  @override
  String get removeWalletPinMessage =>
      'Cüzdanı Kaldırmak için PIN Kodunu Girin';

  @override
  String get removeWalletReassurance =>
      'Gizli Cümlenizi yedeklediğiniz sürece endişelenmeniz gereken hiçbir şey yoktur.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Bu cüzdan açılırken bir şifre sorulsun mu?';

  @override
  String get restartSetupButton => 'Kurulumu Yeniden Başlat';

  @override
  String get scanQrCode => 'QR Kodu Tara';

  @override
  String get scanQrCodeError => 'QR kodu okuma başarısız';

  @override
  String get secretInfo =>
      'Bir sonraki ekranda gizli cümlenizi göreceksiniz. Gizli cümle, cüzdanınıza ve bakiyenize erişmenizi sağlayan bir çeşit şifredir. Gizli cümlenizi güvenli bir yerde yedeklemeniz ve kimseyle paylaşmamanız çok önemlidir.';

  @override
  String get secretInfoHeader => 'Önce Güvenlik!';

  @override
  String get secretPhrase => 'Gizli Cümle';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Cihazınızı kaybederseniz ya da uygulamayı kaldırırsanız bakiyenize erişmek için gizli cümlenize ihtiyacınız olacak!';

  @override
  String get securityHeader => 'Güvenlik';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to Access Security Settings';

  @override
  String get securitySettingsPin => 'Enter PIN to Access Security Settings';

  @override
  String get seed => 'Anahtar Cümle (Seed)';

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
  String get seedInvalid => 'Anahtar cümle (seed) geçersiz';

  @override
  String get send => 'Gönder';

  @override
  String get sendConfirm => 'Gönder';

  @override
  String get sendError => 'Bir hata oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get sendNote => 'NOT';

  @override
  String get sendToAddressTitle => 'Kime';

  @override
  String get sendTxProgressDescription => 'İşlem gönderilirken lütfen bekleyin';

  @override
  String get sendTxProgressTitle => 'İşlem Gönderiliyor';

  @override
  String get sending => 'Gönder';

  @override
  String get sent => 'Gönderildi';

  @override
  String get sentTo => 'Şu adrese gönderildi:';

  @override
  String get setPassword => 'Şifre Belirle';

  @override
  String get setPasswordSuccess => 'Cüzdan şifresi belirlendi';

  @override
  String get setWalletPassword => 'Cüzdan Şifresi Belirle';

  @override
  String get settingsHeader => 'Ayarlar';

  @override
  String get settingsTransfer => 'Kağıt Cüzdandan Yükle';

  @override
  String get setupFailedMessage => 'Bir hata oluştu';

  @override
  String get shareQdagMobile => 'QuantumDAG Mobile\'u Paylaş';

  @override
  String get shareQdagMobileSubject => 'QuantumDAG Mobile Wallet\'a göz at';

  @override
  String get shareQdagMobileText =>
      'QuantumDAG Mobile - QuantumDAG Mobil Cüzdana göz atın.\nWeb sitesi - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Bir hata oluştu';

  @override
  String get systemDefault => 'Sistem Varsayılanı';

  @override
  String get tapToHide => 'Gizlemek için dokunun';

  @override
  String get tapToReveal => 'Göstermek için dokunun';

  @override
  String get themeDark => 'Karanlık Tema';

  @override
  String get themeHeader => 'Tema';

  @override
  String get themeLight => 'Aydınlık Tema';

  @override
  String get thisWallet => '#Bu Cüzdan';

  @override
  String get to => 'Adres';

  @override
  String get toAddress => 'Hedef Adres';

  @override
  String get tooManyFailedAttempts =>
      'Çok fazla kilit açma denemesi başarız oldu.';

  @override
  String get totalValue => 'Toplam Değer';

  @override
  String get transactionId => 'İşlem ID\'si';

  @override
  String get transactionsUppercase => 'İŞLEMLER';

  @override
  String get transfer => 'Transfer Et';

  @override
  String get transferClose =>
      'Pencereyi kapatmak için herhangi bir yere dokunun.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG başarıyla QuantumDAG Mobile Cüzdanınıza transfer edildi.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return '$amount QDAG bakiyesine sahip bir cüzdan tespit edildi.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Transfer işlemini başlatmak için onayla düğmesine dokunun.\n';

  @override
  String get transferConfirmInfoThird =>
      'Transfer işleminin tamamlanması birkaç saniye sürebilir.';

  @override
  String get transferError =>
      'Transfer esnasında bir problem oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get transferHeader => 'Bakiye Transferi';

  @override
  String transferIntro(String button) {
    return 'Bu işlem bir kağıt cüzdanda bulunan bakiyeyi QuantumDAG Mobile cüzdanınıza transfer edecek.\n\nBaşlamak için \"$button\" düğmesine dokunun.';
  }

  @override
  String get transferLoading => 'Transfer Ediliyor';

  @override
  String get transferManualHint =>
      'Lütfen anahtar cümlesini (seed) aşağıya girin.';

  @override
  String get transferNoFunds => 'Bu anahtar cümlesinde (seed) hiç QDAG yok.';

  @override
  String get transferQrScanError =>
      'Bu QR kodu geçerli bir anahtar cümle (seed) içermiyor.';

  @override
  String get transferQrScanHint =>
      'Bir QuantumDAG anahtar\ncümlesi (seed) ya da özel anahtar tarayın';

  @override
  String get unconfirmed => 'onaylanmamış';

  @override
  String get notAccepted => 'kabul edilmedi';

  @override
  String get accepted => 'kabul edildi';

  @override
  String get unknown => 'bilinmiyor';

  @override
  String get unlock => 'Kilidi Aç';

  @override
  String get unlockBiometrics =>
      'Cüzdanın Kilidini Açmak için Kimliğinizi Doğrulayın';

  @override
  String get unlockPin => 'Cüzdanın Kilidini Açmak için PIN Kodunu Girin';

  @override
  String get utxosUppercase => 'UTXO\'lar';

  @override
  String get viewAddress => 'Adresi Göster';

  @override
  String get viewTransaction => 'İşlemi Göster';

  @override
  String get walletAddresses => 'Cüzdan Adresleri';

  @override
  String get walletAddress => 'Cüzdan Adresi';

  @override
  String get walletName => 'Cüzdan adı';

  @override
  String get walletNameDescription => 'Cüzdanınız için bir ad girin';

  @override
  String get walletNameHint => 'Cüzdan Adı';

  @override
  String get walletSetupAddressDiscovery => 'Adres Keşfi Çalıştırılıyor';

  @override
  String get walletSetupMessage => 'Cüzdan kuruluyor';

  @override
  String get walletsTitle => 'Cüzdanlar';

  @override
  String get warning => 'UYARI';

  @override
  String welcomeMessage(String version) {
    return 'Hoş geldiniz!\n\nBu, QuantumDAG mobil cüzdanı olan QuantumDAG Mobile\'un $version sürümü.';
  }

  @override
  String get welcomeText =>
      'QuantumDAG Mobile\'a hoş geldiniz. Başlamak için yeni bir cüzdan oluşturabilir veya var olan bir cüzdanı içe aktarabilirsiniz.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString dakika',
      one: '1 dakika',
    );
    return '$_temp0 sonra';
  }

  @override
  String get yes => 'Evet';

  @override
  String get yesButton => 'Evet';

  @override
  String get yesUppercase => 'EVET';

  @override
  String get nodeNotSyncedException => 'Node senkronize edilmedi';

  @override
  String get nodeNoUTXOIndexException => 'Node\'un UTXO dizini yok';

  @override
  String get nodeSecureConnection => 'Güvenli bağlantı';

  @override
  String get qdagUriInvalid => 'Geçersiz QuantumDAG URI Adresi';

  @override
  String get compoundUtxos => 'İşlemleri birleştir';

  @override
  String get compoundRequired => 'Birleştirme Gerekli';

  @override
  String get compoundRequiredDescription =>
      'Birçok küçük harcanmamış çıktınız var. Birleştirme, bunları daha az sayıda ve daha büyük UTXO\'larda toplayarak gelecekteki gönderimlerin daha hızlı ve muhtemelen daha düşük ücretli olmasını sağlar. Bu işlem bir veya daha fazla işlem oluşturur ve ağ ücretleri doğurur.';

  @override
  String get compoundUtxosDescription =>
      'Birden çok UTXO\'yu tek bir UTXO\'da birleştir';

  @override
  String get compoundUtxosConfirmation => 'İşlemler birleştirilsin mi?';

  @override
  String get compoundingUtxos => 'İşlemler birleştiriliyor';

  @override
  String get compoundingMessage => 'Lütfen bekleyin...';

  @override
  String get compoundSuccess => 'Birleştirme işlemi başarılı';

  @override
  String get compoundFailure => 'İşlemler birleştirilemedi';

  @override
  String get compoundTooFewUtxos => 'En az iki UTXO gerekiyor';

  @override
  String get balance => 'Bakiye';

  @override
  String get maxSend => 'Maks. Gönderim Miktarı';

  @override
  String get compoundUppercased => 'BİRLEŞTİR';

  @override
  String get closeUppercased => 'KAPAT';

  @override
  String get scanMoreAddresses => 'Daha Fazla Adresi Tara';

  @override
  String get addressDiscovery => 'Adres Keşfi';

  @override
  String get scanningTitle => 'Taranıyor';

  @override
  String get scanningDescription => 'Yeni adresler taranıyor...';

  @override
  String get scanMore => 'DAHA FAZLASINI TARA';

  @override
  String get scanFailedMessage =>
      'Tarama başarısız, lütfen daha sonra tekrar deneyin';

  @override
  String get indexHeader => 'Dizin';

  @override
  String get currentIndex => 'Mevcut';

  @override
  String get scannedIndex => 'Tarandı';

  @override
  String get newIndex => 'Yeni';

  @override
  String get addressFilterDialogTitle => 'Adres Filtresi';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Tüm Adresleri Göster';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Bakiyesi Olan Adresleri Göster';

  @override
  String get importOption24WordsTitle => '24 Kelimelik Gizli Cümleyi Aktar';

  @override
  String get importOption24WordsDescription =>
      'Cli Cüzdan ve Ledger ile uyumlu';

  @override
  String get importOption12WordsTitle => '12 Kelimelik Gizli Cümleyi Aktar';

  @override
  String get importOption12WordsDescription => 'Web Cüzdan ve KDX ile uyumlu';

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
  String get importOptionKpubTitle => 'Sadece İzlemek için Cüzdan Aktar';

  @override
  String get importOptionKpubDescription =>
      'Bir genişletilmiş herkese açık anahtar (public key) kullanarak bir cüzdanın bakiyesini ve işlemlerini gözlemleyin';

  @override
  String get importKpub => 'Sadece İzlemek için Cüzdan Aktar';

  @override
  String get importKpubHint =>
      'Lütfen genişletilmiş herkese açık anahtarınızı (public key) girin.';

  @override
  String get importKpubClipboardError =>
      'Panodaki içerik geçerli bir genişletilmiş herkese açık anahtar (public key) değil';

  @override
  String get importKpubQrCodeError =>
      'QR kodu geçerli bir genişletilmiş herkese açık anahtar (public key) içermiyor';

  @override
  String get importKpubInvalidMessage =>
      'Lütfen genişletilmiş herkese açık anahtarınızın (public key) doğru girildiğinden emin olun!';

  @override
  String get receiveAddressListEmpty => 'Alma adres listesi boş';

  @override
  String get changeAddressListEmpty => 'Para üstü adres listesi boş';

  @override
  String get hintAddressListEmpty =>
      'Sağ üst köşedeki adres filtresini kontrol edin';

  @override
  String get invalidSecretPhrase => 'Yanlış Gizli Cümle';

  @override
  String get invalidSecretPhraseDetails =>
      'Girdiğin Gizli Cümlenin sağlama toplamı geçersiz.';

  @override
  String get invalidSecretPhraseConfirmation => 'Ne yaptığımı biliyorum';

  @override
  String get contactSupport => 'Destek ile iletişime geç';

  @override
  String emailAction(String email) {
    return 'E-posta $email';
  }

  @override
  String get noteLabel => 'Not:';

  @override
  String get optionalLabel => '(İsteğe Bağlı)';

  @override
  String get getStarted => 'Hemen Başlayın';

  @override
  String get selectAddress => 'Adres Seç';

  @override
  String get chooseReceiveAddress => 'Choose address';

  @override
  String get kpubTitle => 'Genişletilmiş Herkese Açık Anahtar';

  @override
  String get kpubAuth => 'Genişletilmiş Herkese Açık Anahtarı Görüntüle';

  @override
  String get kpubDescription =>
      'Genişletilmiş herkese açık anahtar (public key), cüzdanınızı \'yalnızca izleme\' cüzdanı olarak içe aktarmak için kullanılabilir.';

  @override
  String get copyKpub => 'Kpub\'ı Kopyala';

  @override
  String get kpubCopied => 'Genişletilmiş Herkese Açık Anahtar Kopyalandı';

  @override
  String get kpubCopyFailed =>
      'Genişletilmiş Herkese Açık Anahtar kopyalanamadı';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Cüzdan $addressType Adresleri Panoya Kopyalandı';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Cüzdan $addressType Adresleri Kopyalanamadı';
  }

  @override
  String get txReport => 'İşlem Raporu';

  @override
  String get txReportSubtitle =>
      'İşlem geçmişini CSV dosyası olarak dışarı aktar';

  @override
  String get txReportDetails =>
      'Cüzdanın tüm işlem geçmişini içeren CSV formatında bir işlem raporu oluşturun.';

  @override
  String get txReportOptionIgnoreCompound => 'Birleştirme işlemlerini yok say';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'Kendine gönderdiğin işlemleri yok say';

  @override
  String get txReportOptionRefreshTxs => 'İşlemleri yenile';

  @override
  String get txReportGenerate => 'Oluştur';

  @override
  String get txReportStatusRefreshing => 'İşlemler yenileniyor';

  @override
  String get txReportStatusLoading => 'İşlemler yükleniyor';

  @override
  String get txReportStatusReady => 'İşlem raporu hazır!';

  @override
  String get txReportGetReport => 'Raporu Al';

  @override
  String get txReportDate => 'Tarih';

  @override
  String get txReportSentAmount => 'Gönderilen Miktar';

  @override
  String get txReportSentCurrency => 'Gönderilen Para Birimi';

  @override
  String get txReportReceivedAmount => 'Alınan Miktar';

  @override
  String get txReportReceivedCurrency => 'Alınan Para Birimi';

  @override
  String get txReportFeeAmount => 'Ücret Miktarı';

  @override
  String get txReportFeeCurrency => 'Ücret Para Birimi';

  @override
  String get txReportLabel => 'Etiket';

  @override
  String get txReportDescription => 'Açıklama';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Not';

  @override
  String get txReportLabelCost => 'maliyet';

  @override
  String get txReportFeeForCompound => 'Birleştirme İşlemi Ücreti';

  @override
  String get txReportFeeForSelfSend => 'Kendi adreslerine gönderme ücreti';

  @override
  String get txReportError => 'Rapor oluşturulurken bir hata meydana geldi';

  @override
  String txReportNoTxs(int numberOf) {
    return '$numberOf işlem bulundu.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs / $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'İşlem Filtresi';

  @override
  String get txFilterDialogOptionAllTxs => 'Tüm İşlemleri Göster';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Kabul Edilmeyen Coinbase İşlemlerini Gizle';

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
