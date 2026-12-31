// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get account => 'Akun';

  @override
  String get accounts => 'Semua Akun';

  @override
  String get ackBackedUp =>
      'Anda yakin sudah menyimpan benih / Kalimat Rahasia anda?';

  @override
  String get add => 'Tambah';

  @override
  String get addAccount => 'Tambah Akun';

  @override
  String get addContact => 'Tambah Kontak';

  @override
  String get addNode => 'Tambah Node';

  @override
  String get addNodeFailed => 'Gagal menambahkan node QuantumDAG';

  @override
  String addNodeFailedMessage(String error) {
    return 'Gagal: $error';
  }

  @override
  String get addNodeSuccess => 'Node Berhasil Ditambahkan';

  @override
  String get addingNodeMessage => 'Harap tunggu saat menghubungkan node';

  @override
  String get addingNodeTitle => 'Menambahkan Node';

  @override
  String get address => 'Alamat';

  @override
  String get addressCopied => 'Alamat berhasil disalin.';

  @override
  String get addressCopiedFailed => 'Gagal menyalin alamat';

  @override
  String get addressHint => 'Masukkan Alamat';

  @override
  String get addressMising => 'Harap Masukkan Alamat';

  @override
  String get addressShare => 'Bagikan Alamat';

  @override
  String get qdagUriCopied => 'QuantumDAG URI Tersalin';

  @override
  String get qdagUriCopyFailed => 'Gagal menyalin QuantumDAG URI ';

  @override
  String get advancedHeader => 'Lanjutan';

  @override
  String get amount => 'Jumlah';

  @override
  String amountConfirm(String amount, String coin) {
    return 'Jumlah $amount $coin';
  }

  @override
  String get amountMissing => 'Masukkan jumlah';

  @override
  String get amountZero => 'Jumlah tidak boleh nol';

  @override
  String get areYouSure => 'Apa Anda yakin?';

  @override
  String get authBiometricMessage => 'Autentikasi untuk Menambahkan Dompet';

  @override
  String get authMethod => 'Metode Otentikasi';

  @override
  String get authPinMessage => 'Masukkan PIN untuk Menambahkan Dompet';

  @override
  String get autoLockHeader => 'Mengunci Secara Otomatis';

  @override
  String get available => 'Tersedia';

  @override
  String get backupConfirmButton => 'Saya Sudah Mencadangkannya';

  @override
  String get backupSecretPhrase => 'Cadangkan Frase Rahasia';

  @override
  String get missingSecretPhrase => 'Missing Secret Phrase';

  @override
  String get biometricsMethod => 'Biometrik';

  @override
  String get blockExplorer => 'Penjelajah Blok';

  @override
  String get cancel => 'Batal';

  @override
  String get change => 'Ganti';

  @override
  String get changeAddress => 'Ganti Alamat';

  @override
  String get changeAddressCopied => 'Ganti alamat disalin';

  @override
  String get changeIndex => 'Ganti Indeks';

  @override
  String changeIndexParam(String addressIndex) {
    return 'Ganti $addressIndex';
  }

  @override
  String get checkCameraPermission => 'Silakan periksa izin kamera';

  @override
  String get clipboardEmpty => 'Papan klip kosong';

  @override
  String get close => 'Tutup';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get confirmPasswordHint => 'Konfirmasi kata sandi';

  @override
  String confirmations(String confirmations) {
    return '$confirmations konfirmasi';
  }

  @override
  String get confirmed => 'dikonfirmasi';

  @override
  String get confirming => 'Mengonfirmasi';

  @override
  String contactAdded(String contactName) {
    return '$contactName ditambahkan ke kontak!';
  }

  @override
  String contactAddressCopied(String address) {
    return '$address alamat telah disalin';
  }

  @override
  String get contactExists => 'Kontak Sudah Ada';

  @override
  String get contactHeader => 'Kontak';

  @override
  String get contactInvalid => 'Kontak Tidak Valid';

  @override
  String get contactNameHint => 'Masukkan Nama @';

  @override
  String get contactNameMissing => 'Pilih Nama untuk Kontak ini';

  @override
  String contactRemoved(String contactName) {
    return '$contactName telah dihapus dari kontak!';
  }

  @override
  String get contactsHeader => 'Kontak';

  @override
  String get contactsImportErr => 'Gagal mengimpor kontak';

  @override
  String contactsImportSuccess(String noContacts) {
    return 'Kontak $noContacts telah berhasil diimpor';
  }

  @override
  String get copied => 'Disalin';

  @override
  String get copy => 'Salin';

  @override
  String get copyAddress => 'Salin Alamat';

  @override
  String get copyErrorButton => 'Gagal Menyalin';

  @override
  String get createAPasswordHeader => 'Buat sebuah kata sandi';

  @override
  String get createPasswordFirstParagraph =>
      'Anda dapat membuat kata sandi untuk menambahkan keamanan tambahan ke dompet Anda.';

  @override
  String get createPasswordHint => 'Buat kata sandi';

  @override
  String get createPasswordSecondParagraph =>
      'Kata sandi adalah opsional, dan dompet Anda akan dilindungi dengan PIN atau biometrik Anda.';

  @override
  String get createPasswordSheetHeader => 'Membuat';

  @override
  String get currency => 'Mata Uang';

  @override
  String get defaultAccountName => 'Alamat 1';

  @override
  String defaultNewAccountName(int addressIndex) {
    return 'Terima $addressIndex';
  }

  @override
  String get defaultWalletName => 'Dompetku';

  @override
  String get disablePasswordSheetHeader => 'Nonaktifkan';

  @override
  String get disablePasswordSuccess => 'Kata sandi telah dinonaktifkan';

  @override
  String get disableWalletPassword => 'Nonaktifkan Kata Sandi Dompet';

  @override
  String get doContinue => 'Lanjutkan';

  @override
  String get dontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get emptyCardIntroUtxos =>
      'Ini adalah tab UTXO. Semua UTXO di dompet Anda akan muncul di sini';

  @override
  String get emptyResult => 'Hasilnya Kosong';

  @override
  String get emptyWalletName => 'Nama Dompet tidak boleh kosong';

  @override
  String get encryptionFailedError => 'Gagal menetapkan kata sandi dompet';

  @override
  String get enterAddress => 'Masukkan Alamat';

  @override
  String get enterAmount => 'Masukkan Jumlah';

  @override
  String get enterNote => 'Masukan Catatan';

  @override
  String get enterPasswordHint => 'Masukkan kata sandi Anda';

  @override
  String get errorMessageCopied =>
      'Pesan kesalahan telah disalin ke papan klip';

  @override
  String get exampleCardIntro =>
      'Ini adalah tab transaksi. Setelah Anda mengirim atau menerima transaksi, itu akan muncul di sini.';

  @override
  String get export => 'Ekspor';

  @override
  String get fee => 'Biaya';

  @override
  String feeConfirm(String amount, String coin) {
    return 'Biaya $amount $coin';
  }

  @override
  String get feeTitle => 'BIAYA';

  @override
  String get fetchingTransactions => 'Mengambil Transaksi';

  @override
  String get fingerprintSeedBackup => 'Otentikasi ke Cadangan Frasa Rahasia.';

  @override
  String get goBackButton => 'Kembali';

  @override
  String get gotItButton => 'Mengerti!';

  @override
  String get import => 'Impor';

  @override
  String get importSecretPhrase => 'Impor Frasa Rahasia';

  @override
  String get importSecretPhraseHint =>
      'Masukkan 24 frasa rahasia dibawah ini . Setiap frasa harus dipisahkan dengan spasi';

  @override
  String get importSecretPhraseHintCombo =>
      'Silahkan masukkan frasa rahasia 12 atau 24 kata di bawah ini.';

  @override
  String get importSecretPhraseHintLegacy =>
      'Silahkan masukan 12 kata frasa rahasia Anda di bawah ini.';

  @override
  String get importWallet => 'Impor Dompet';

  @override
  String get importWalletDescription => 'Pilih salah satu opsi di bawah ini.';

  @override
  String get instantly => 'Segera';

  @override
  String get insufficientBalance => 'Saldo Tidak mencukupi';

  @override
  String get insufficientBalanceDetails =>
      'Anda tidak memiliki cukup QDAG untuk transaksi ini';

  @override
  String get invalidAddress => 'Alamat yang dimasukkan tidak valid';

  @override
  String get invalidAmount => 'Jumlah Tidak Valid';

  @override
  String get invalidChecksumMessage =>
      'Harap periksa Frasa Rahasia Anda\n telah diketikan dengan benar!';

  @override
  String get invalidKpubMessage =>
      'Periksa apakah kunci publik milik Anda yang diperpanjang telah dimasukkan dengan benar!';

  @override
  String get invalidDestinationAddress => 'Alamat Tujuan Tidak Valid';

  @override
  String get invalidPassword => 'Kata sandi tidak valid';

  @override
  String get qdagMobile => 'Dompet QuantumDAG Mobile';

  @override
  String get language => 'Bahasa';

  @override
  String get loadingTransactions => 'Memuat Transaksi...';

  @override
  String get lockAppSetting => 'Otentikasi saat diluncurkan.';

  @override
  String get locked => 'Terkunci';

  @override
  String get loggingOutMessage => 'Mengeluarkan...';

  @override
  String get logout => 'Keluar';

  @override
  String get logoutDialogContent =>
      'Apakah Anda sudah yakin ingin keluar dari dompet ini?';

  @override
  String get logoutOrSwitchWallet => 'Keluar / Beralih Dompet';

  @override
  String get manage => 'Kelola';

  @override
  String get manualEntry => 'Entri Manual';

  @override
  String get networkHeader => 'Jaringan';

  @override
  String get newAddress => 'Alamat Baru';

  @override
  String get newWallet => 'Dompet Baru';

  @override
  String get nextButton => 'Berikutnya';

  @override
  String get no => 'Tidak';

  @override
  String get noContactsExport => 'Tidak ada kontak untuk diekspor';

  @override
  String get noContactsImport => 'Tidak ada kontak baru untuk diimpor';

  @override
  String get noQrCodeFound => 'Kode QR tidak ditemukan';

  @override
  String get noSkipButton => 'Tidak, Lewati';

  @override
  String get noUppercase => 'TIDAK';

  @override
  String get nodeAddress => 'Node QuantumDAG';

  @override
  String get nodeDeleteMessage => 'Apakah Anda sudah yakin ingin menghapus?';

  @override
  String get nodeDeleteTitle => 'Hapus Konfigurasi Node QuantumDAG?';

  @override
  String get nodeNameEmpty => 'Nama node tidak boleh kosong';

  @override
  String get nodeNameHint => 'Ketiklah Nama Node';

  @override
  String get nodeUrlHint => 'Ketiklah URL Node';

  @override
  String get nodeUrlInvalid => 'URL node tidak valid';

  @override
  String get nodesSheetTitle => 'Node QuantumDAG';

  @override
  String get off => 'Mati';

  @override
  String get on => 'Hidup';

  @override
  String get paperWallet => 'Dompet Kertas';

  @override
  String get passwordBlank => 'Kata sandi tidak boleh kosong';

  @override
  String get passwordNoLongerRequiredToOpenParagraph =>
      'Anda tidak memerlukan kata sandi untuk membuka dompet ini.';

  @override
  String get passwordWillBeRequiredToOpenParagraph =>
      'Kata sandi ini akan diperlukan untuk membuka dompet ini.';

  @override
  String get passwordsDontMatch => 'Kata sandi tidak cocok';

  @override
  String get pasteMnemonicError =>
      'Konten pada papan klip bukan frasa rahasia yang valid';

  @override
  String get pending => 'tertunda';

  @override
  String get pinConfirmError => 'PIN tidak cocok';

  @override
  String get pinConfirmTitle => 'Konfirmasi PIN Anda';

  @override
  String get pinCreateTitle => 'Buat sebuah PIN 6 digit';

  @override
  String get pinEnterTitle => 'Masukan PIN';

  @override
  String get pinInvalid => 'PIN yang dimasukkan salah';

  @override
  String get pinMethod => 'PIN';

  @override
  String get pinSeedBackup => 'Masukkan PIN kedalam Cadangan Frasa Rahasia';

  @override
  String get preferences => 'Preferensi';

  @override
  String get qrInvalidAddress => 'Kode QR tidak berisi alamat yang valid';

  @override
  String get qrInvalidSeed =>
      'Kode QR tidak mengandung benih atau kunci pribadi yang valid';

  @override
  String get qrMnemonicError =>
      'Kode QR tidak mengandung frasa rahasia yang valid';

  @override
  String get receive => 'Terima';

  @override
  String get receiveAddress => 'Alamat Untuk Menerima';

  @override
  String get receiveAddressCopied => 'Alamat untuk menerima telah disalin';

  @override
  String get receiveIndex => 'Terima Indeks';

  @override
  String receiveIndexParam(String addressIndex) {
    return 'Terima $addressIndex';
  }

  @override
  String get received => 'Diterima';

  @override
  String get removeContact => 'Hapus Kontak';

  @override
  String removeContactConfirmation(String contactName) {
    return 'Apakah Anda sudah yakin ingin menghapus $contactName?';
  }

  @override
  String get removeWalletAction => 'Hapus Dompet';

  @override
  String get removeWalletBiometricsMessage =>
      'Otentikasi untuk Menghapus Dompet';

  @override
  String get removeWalletDetail =>
      'Menghapus dompet ini akan menghapus Frasa Rahasia dan semua data terkait dompet dari perangkat ini. Jika Frasa Rahasia tidak dicadangkan, Anda tidak akan dapat mengakses dana Anda lagi.';

  @override
  String get removeWalletPinMessage => 'Masukkan PIN untuk Menghapus Dompet';

  @override
  String get removeWalletReassurance =>
      'Selama Anda telah mencadangkan Frasa Rahasia, Anda tidak perlu khawatir.';

  @override
  String get requireAPasswordToOpenHeader =>
      'Memerlukan kata sandi untuk membuka dompet ini?';

  @override
  String get restartSetupButton => 'Mengulang Susunan';

  @override
  String get scanQrCode => 'Pindai Kode QR';

  @override
  String get scanQrCodeError => 'Gagal mengurai kode QR';

  @override
  String get secretInfo =>
      'Pada layar berikutnya, Anda akan melihat frasa rahasia Anda. Ini adalah kata sandi untuk mengakses dana Anda. Sangat penting bagi Anda untuk mencadangkannya dan tidak pernah membaginya dengan siapa pun.';

  @override
  String get secretInfoHeader => 'Keselamatan Utama!';

  @override
  String get secretPhrase => 'Frasa Rahasia';

  @override
  String get secretPhrase12Words => '12 WORDS';

  @override
  String get secretPhrase24Words => '24 WORDS';

  @override
  String get secretWarning =>
      'Jika Anda kehilangan perangkat atau mencopot pemasangan aplikasi, Anda memerlukan frasa rahasia untuk memulihkan dana Anda!';

  @override
  String get securityHeader => 'Keamanan';

  @override
  String get securitySettingsBiometrics =>
      'Authenticate to Access Security Settings';

  @override
  String get securitySettingsPin => 'Enter PIN to Access Security Settings';

  @override
  String get seed => 'Benih';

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
  String get seedInvalid => 'Benih tidak valid';

  @override
  String get send => 'Kirim';

  @override
  String get sendConfirm => 'Kirim';

  @override
  String get sendError => 'Terjadi kesalahan. Coba lagi nanti.';

  @override
  String get sendNote => 'CATATAN';

  @override
  String get sendToAddressTitle => 'Kepada';

  @override
  String get sendTxProgressDescription =>
      'Harap tunggu sementara transaksi dikirim';

  @override
  String get sendTxProgressTitle => 'Mengirim Transaksi';

  @override
  String get sending => 'Kirim';

  @override
  String get sent => 'Terkirim';

  @override
  String get sentTo => 'Terkirim Ke';

  @override
  String get setPassword => 'Atur Kata Sandi';

  @override
  String get setPasswordSuccess =>
      'Kata Sandi dompet telah berhasil ditetapkan';

  @override
  String get setWalletPassword => 'Atur Kata Sandi Dompet';

  @override
  String get settingsHeader => 'Pengaturan';

  @override
  String get settingsTransfer => 'Memuat dari Dompet Kertas';

  @override
  String get setupFailedMessage => 'Ada yang salah';

  @override
  String get shareQdagMobile => 'Bagikan QuantumDAG Mobile';

  @override
  String get shareQdagMobileSubject => 'Periksa Dompet QuantumDAG Mobile';

  @override
  String get shareQdagMobileText =>
      'Periksa QuantumDAG Mobile - Dompet Seluler QuantumDAG.\nSitus Web - mobile.quantumdag.fi';

  @override
  String get somethingWentWrong => 'Ada yang salah';

  @override
  String get systemDefault => 'Sistem Bawaan';

  @override
  String get tapToHide => 'Ketuk untuk menyembunyikan';

  @override
  String get tapToReveal => 'Ketuk untuk mengungkapkan';

  @override
  String get themeDark => 'Tema Gelap ';

  @override
  String get themeHeader => 'Tema';

  @override
  String get themeLight => 'Tema Terang';

  @override
  String get thisWallet => '#Dompet Ini';

  @override
  String get to => 'Kepada';

  @override
  String get toAddress => 'Kepada Alamat';

  @override
  String get tooManyFailedAttempts =>
      'Terlalu banyak upaya membuka kunci yang gagal.';

  @override
  String get totalValue => 'Jumlah Nilai Keseluruhan';

  @override
  String get transactionId => 'ID Transaksi';

  @override
  String get transactionsUppercase => 'TRANSAKSI';

  @override
  String get transfer => 'Transfer';

  @override
  String get transferClose => 'Ketuk di mana saja untuk menutup jendela.';

  @override
  String transferComplete(String amount) {
    return '$amount QDAG berhasil ditransfer ke Dompet QuantumDAG Mobile Anda.\n';
  }

  @override
  String transferConfirmInfo(String amount) {
    return 'Dompet dengan saldo $amount QDAG telah terdeteksi.';
  }

  @override
  String get transferConfirmInfoSecond =>
      'Ketuk konfirmasi untuk mentransfer dana.\n';

  @override
  String get transferConfirmInfoThird =>
      'Transfer mungkin memakan waktu beberapa detik untuk dapat selesai.';

  @override
  String get transferError =>
      'Terjadi kesalahan selama transfer. Coba lagi nanti.';

  @override
  String get transferHeader => 'Transfer Dana';

  @override
  String transferIntro(String button) {
    return 'Proses ini akan mentransfer dana dari dompet kertas ke dompet QuantumDAG Mobile Anda.\n\nKetuk tombol \"$button\" untuk memulai.';
  }

  @override
  String get transferLoading => 'Mentransfer';

  @override
  String get transferManualHint => 'Harap masukkan benih di bawah ini.';

  @override
  String get transferNoFunds => 'Benih ini tidak memiliki QDAG di dalamnya';

  @override
  String get transferQrScanError =>
      'Kode QR ini tidak mengandung benih yang valid.';

  @override
  String get transferQrScanHint =>
      'Pindai QuantumDAG\nbenih atau kunci pribadi';

  @override
  String get unconfirmed => 'belum dikonfirmasi';

  @override
  String get notAccepted => 'tidak diterima';

  @override
  String get accepted => 'diterima';

  @override
  String get unknown => 'tidak diketahui';

  @override
  String get unlock => 'Buka Kunci';

  @override
  String get unlockBiometrics => 'Otentikasi untuk Membuka Kunci Dompet';

  @override
  String get unlockPin => 'Masukkan PIN untuk Membuka Kunci Dompet';

  @override
  String get utxosUppercase => 'UTXOs';

  @override
  String get viewAddress => 'Lihat Alamat';

  @override
  String get viewTransaction => 'Lihat Transaksi';

  @override
  String get walletAddresses => 'Alamat Dompet';

  @override
  String get walletAddress => 'Alamat Dompet';

  @override
  String get walletName => 'Nama dompet';

  @override
  String get walletNameDescription => 'Masukkan nama untuk dompet Anda';

  @override
  String get walletNameHint => 'Nama Dompet';

  @override
  String get walletSetupAddressDiscovery => 'Jalankan Penemuan Alamat';

  @override
  String get walletSetupMessage => 'Menyiapkan dompet';

  @override
  String get walletsTitle => 'Dompet-dompet';

  @override
  String get warning => 'Peringatan';

  @override
  String welcomeMessage(String version) {
    return 'Selamat Datang\n\nIni adalah versi $version QuantumDAG Mobile - dompet seluler untuk QuantumDAG';
  }

  @override
  String get welcomeText =>
      'Selamat datang di QuantumDAG Mobile. Untuk memulai, Anda dapat membuat dompet baru atau mengimpor yang sudah ada.';

  @override
  String xMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString menit',
      one: '1 menit',
    );
    return 'Setelah $_temp0';
  }

  @override
  String get yes => 'Ya';

  @override
  String get yesButton => 'Ya';

  @override
  String get yesUppercase => 'YA';

  @override
  String get nodeNotSyncedException => 'Node tidak disinkronkan';

  @override
  String get nodeNoUTXOIndexException => 'Node tidak memiliki indeks UTXO';

  @override
  String get nodeSecureConnection => 'Koneksi Aman';

  @override
  String get qdagUriInvalid => 'URI QuantumDAG tidak valid';

  @override
  String get compoundUtxos => 'Gabungkan transaksi';

  @override
  String get compoundRequired => 'Konsolidasikan UTXO kecil';

  @override
  String get compoundRequiredDescription =>
      'Anda memiliki banyak keluaran tak-terpakai kecil (UTXO). Konsolidasi akan menggabungkannya menjadi lebih sedikit UTXO yang lebih besar sehingga pengiriman berikutnya lebih cepat dan mungkin berbiaya lebih rendah. Ini membuat satu atau lebih transaksi dan akan menimbulkan biaya jaringan.';

  @override
  String get compoundUtxosDescription =>
      'Menggabungkan beberapa UTXO menjadi satu';

  @override
  String get compoundUtxosConfirmation => 'Gabungkan transaksi?';

  @override
  String get compoundingUtxos => 'Menggabungkan transaksi';

  @override
  String get compoundingMessage => 'Mohon tunggu...';

  @override
  String get compoundSuccess => 'Penggabungan berhasil';

  @override
  String get compoundFailure => 'Gagal menggabungkan transaksi';

  @override
  String get compoundTooFewUtxos => 'Setidaknya diperlukan dua UTXO';

  @override
  String get balance => 'Saldo';

  @override
  String get maxSend => 'Kirim Maks';

  @override
  String get compoundUppercased => 'GABUNGKAN';

  @override
  String get closeUppercased => 'TUTUP';

  @override
  String get scanMoreAddresses => 'Memindai Lebih Banyak Alamat';

  @override
  String get addressDiscovery => 'Penemuan Alamat';

  @override
  String get scanningTitle => 'Pemindaian';

  @override
  String get scanningDescription => 'Memindai alamat baru...';

  @override
  String get scanMore => 'PINDAI LEBIH BANYAK';

  @override
  String get scanFailedMessage => 'Pemindaian gagal, silahkan coba lagi nanti';

  @override
  String get indexHeader => 'Indeks';

  @override
  String get currentIndex => 'Terkini';

  @override
  String get scannedIndex => 'Dipindai';

  @override
  String get newIndex => 'Baru';

  @override
  String get addressFilterDialogTitle => 'Filter Alamat';

  @override
  String get addressFilterDialogOptionAllAddresses => 'Lihat Semua Alamat';

  @override
  String get addressFilterDialogOptionNonZeroBalances =>
      'Lihat Alamat Dengan Saldo';

  @override
  String get importOption24WordsTitle => 'Impor 24 Kata Frasa Rahasia';

  @override
  String get importOption24WordsDescription =>
      'Kompatibel dengan Dompet Cli dan Ledger';

  @override
  String get importOption12WordsTitle => 'Impor 12 Kata Frasa Rahasia';

  @override
  String get importOption12WordsDescription =>
      'Kompatibel dengan Dompet Web dan KDX';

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
  String get importOptionKpubTitle => 'Impor Dompet Khusus Hanya Lihat Saja';

  @override
  String get importOptionKpubDescription =>
      'Memantau saldo dan transaksi dompet menggunakan kunci publik yang diperpanjang';

  @override
  String get importKpub => 'Impor Dompet Khusus Hanya Lihat Saja';

  @override
  String get importKpubHint =>
      'Masukkan kunci publik Anda yang telah diperpanjang.';

  @override
  String get importKpubClipboardError =>
      'Konten di papan klip bukan merupakan kunci publik yang diperpanjang yang valid';

  @override
  String get importKpubQrCodeError =>
      'Kode QR tidak mengandung kunci publik yang diperpanjang yang valid';

  @override
  String get importKpubInvalidMessage =>
      'Periksa apakah kunci publik yang diperpanjang telah dimasukkan dengan benar!';

  @override
  String get receiveAddressListEmpty => 'Daftar alamat penerima kosong';

  @override
  String get changeAddressListEmpty => 'Daftar perubahan alamat kosong';

  @override
  String get hintAddressListEmpty =>
      'Periksa filter alamat dari sudut kanan atas';

  @override
  String get invalidSecretPhrase => 'Frasa Rahasia Tidak Valid';

  @override
  String get invalidSecretPhraseDetails =>
      'Frasa Rahasia yang Anda masukkan memiliki checksum yang tidak valid.';

  @override
  String get invalidSecretPhraseConfirmation =>
      'Aku tahu apa yang saya lakukan';

  @override
  String get contactSupport => 'Hubungi Dukungan';

  @override
  String emailAction(String email) {
    return 'Email $email';
  }

  @override
  String get noteLabel => 'Catatan:';

  @override
  String get optionalLabel => '(Opsional)';

  @override
  String get getStarted => 'Memulai';

  @override
  String get selectAddress => 'Pilih Alamat';

  @override
  String get chooseReceiveAddress => 'Choose address';

  @override
  String get kpubTitle => 'Kunci Publik yang Diperluas';

  @override
  String get kpubAuth => 'Lihat Kunci Publik yang Diperluas';

  @override
  String get kpubDescription =>
      'Kunci publik yang diperluas dapat digunakan untuk mengimpor dompet Anda sebagai dompet \'hanya lihat saja\'.';

  @override
  String get copyKpub => 'Salin Kpub';

  @override
  String get kpubCopied => 'Kunci Publik yang Diperluas Disalin';

  @override
  String get kpubCopyFailed => 'Gagal menyalin Kunci Publik yang Diperluas';

  @override
  String walletAddressesCopied(String addressType) {
    return 'Alamat $addressType dompet yang Disalin ke Papan klip';
  }

  @override
  String walletAddressesCopyFailed(String addressType) {
    return 'Gagal Menyalin Alamat $addressType dompet';
  }

  @override
  String get txReport => 'Laporan Transaksi';

  @override
  String get txReportSubtitle => 'Dapatkan file CSV dengan riwayat transaksi';

  @override
  String get txReportDetails =>
      'Hasilkan laporan transaksi, dalam format CSV, yang berisi semua riwayat transaksi dompet.';

  @override
  String get txReportOptionIgnoreCompound => 'Abaikan transaksi gabungan';

  @override
  String get txReportOptionIgnoreSelfTxs =>
      'Abaikan transaksi yang dikirim ke diri sendiri';

  @override
  String get txReportOptionRefreshTxs => 'Segrakan transaksi';

  @override
  String get txReportGenerate => 'Hasilkan';

  @override
  String get txReportStatusRefreshing => 'Menyegarkan transaksi';

  @override
  String get txReportStatusLoading => 'Memuat transaksi';

  @override
  String get txReportStatusReady => 'Laporan transaksi sudah siap!';

  @override
  String get txReportGetReport => 'Dapatkan Laporan';

  @override
  String get txReportDate => 'Tanggal';

  @override
  String get txReportSentAmount => 'Jumlah Terkirim';

  @override
  String get txReportSentCurrency => 'Mata Uang yang Dikirim';

  @override
  String get txReportReceivedAmount => 'Jumlah yang Diterima';

  @override
  String get txReportReceivedCurrency => 'Mata Uang yang Diterima';

  @override
  String get txReportFeeAmount => 'Jumlah Biaya';

  @override
  String get txReportFeeCurrency => 'Biaya Mata Uang';

  @override
  String get txReportLabel => 'Label';

  @override
  String get txReportDescription => 'Deskripsi';

  @override
  String get txReportTxHash => 'TxHash';

  @override
  String get txReportNote => 'Catatan';

  @override
  String get txReportLabelCost => 'biaya';

  @override
  String get txReportFeeForCompound => 'Biaya Transaksi Majemuk';

  @override
  String get txReportFeeForSelfSend => 'Biaya untuk mengirim ke alamat sendiri';

  @override
  String get txReportError => 'Kesalahan saat membuat laporan';

  @override
  String txReportNoTxs(int numberOf) {
    return 'Transaksi $numberOf ditemukan.';
  }

  @override
  String txReportNoLoadedTxs(int loadedTxs, int totalTxs) {
    return '($loadedTxs dari $totalTxs)';
  }

  @override
  String get txFilterDialogTitle => 'Filter Transaksi';

  @override
  String get txFilterDialogOptionAllTxs => 'Tampilkan Semua Transaksi';

  @override
  String get txFilterDialogOptionHideNotAcceptedCoinbase =>
      'Sembunyikan Transaksi Coinbase yang Tidak Diterima';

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
