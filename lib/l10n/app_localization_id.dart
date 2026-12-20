// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'Tentang';

  @override
  String get account => 'Akun';

  @override
  String get accountFrom => 'Dari Akun';

  @override
  String get accountHeadline => 'Akun';

  @override
  String get accountTo => 'Ke Akun';

  @override
  String get accountTooltip => 'Buka Akun';

  @override
  String get accountType => 'Jenis Akun';

  @override
  String get accountTypeTooltip => 'Pilih Jenis Akun';

  @override
  String get activate => 'Aktifkan';

  @override
  String get actualData => 'Data Historis';

  @override
  String get addAccountTooltip => 'Tambah Akun';

  @override
  String get addBudgetTooltip => 'Tambah Kategori Anggaran baru';

  @override
  String get addGoalTooltip => 'Tambah Target baru';

  @override
  String get addMainTooltip => 'Tambah Tagihan, Pemasukan, atau Transfer';

  @override
  String afterNDays(Object value) {
    return 'setelah $value hari';
  }

  @override
  String get akahuAppToken => 'Token App ID';

  @override
  String get akahuDescription =>
      'Impor saldo dan transaksi bank Selandia Baru yang terhubung ke Akahu dengan aplikasi pribadi gratis Anda sendiri. Akahu memperbarui data dari bank sesuai jadwalnya sendiri (harian), sehingga transaksi terbaru mungkin muncul lebih lambat. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Selandia Baru)';

  @override
  String get akahuInactive =>
      'Akahu telah kehilangan akses ke akun ini: hubungkan kembali di my.akahu.nz/connections';

  @override
  String get akahuIncomplete => 'Isi Token App ID dan Token Akses Pengguna';

  @override
  String get akahuRefresh => 'Segarkan Data';

  @override
  String get akahuRefreshed =>
      'Akahu telah diminta mengambil data baru dari bank: coba impor lagi dalam beberapa menit (paling banyak sekali per jam)';

  @override
  String get akahuSteps =>
      'Cara mendapatkan token:\n1. Daftar di my.akahu.nz dan hubungkan bank Anda\n2. Buka halaman \"Developers\", setujui ketentuan pengembang, dan atur autentikasi multifaktor\n3. Salin Token App ID dan Token Akses Pengguna\n4. Tempel di bawah dan tekan \"Hubungkan\"';

  @override
  String get akahuTokenTooltip =>
      'Ditampilkan di halaman \"Developers\" pada my.akahu.nz; disimpan terenkripsi';

  @override
  String get akahuUserToken => 'Token Akses Pengguna';

  @override
  String get amountFrom => 'Dari Jumlah';

  @override
  String get amountTo => 'Ke Jumlah';

  @override
  String appBuild(Object build) {
    return 'Build: $build';
  }

  @override
  String get appInitHeadline => 'Inisialisasi Proyek';

  @override
  String get appStartHeadline => 'Pengaturan Awal';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Versi: $version';
  }

  @override
  String get automationHeadline => 'Otomatisasi';

  @override
  String get automationTypeDays => 'setelah beberapa hari';

  @override
  String get backTooltip => 'Kembali';

  @override
  String get balance => 'Saldo Aktual';

  @override
  String get balanceDate => 'Tanggal Pembaruan Saldo';

  @override
  String get balanceDateTooltip =>
      'Pengeluaran dan Pemasukan sebelum tanggal ini tidak akan memengaruhi saldo';

  @override
  String get balanceTooltip => 'Atur Saldo';

  @override
  String get bankAccount => 'Rekening Bank';

  @override
  String get bill => 'Tagihan';

  @override
  String get billHeadline => 'Tagihan';

  @override
  String get billSetTooltip => 'Atur Jumlah';

  @override
  String billSum(Object value) {
    return 'Tagihan: $value';
  }

  @override
  String get billTooltip => 'Buka Tagihan';

  @override
  String get billTypeTooltip => '[Jenis] Tagihan, Pemasukan, atau Transfer';

  @override
  String get brightnessTheme => 'Tema Kecerahan';

  @override
  String get btnAdd => 'Tambah';

  @override
  String get btnCancel => 'Batal';

  @override
  String get btnConfirm => 'Konfirmasi';

  @override
  String get btnMore => 'Selengkapnya';

  @override
  String get budget => 'Kategori Anggaran';

  @override
  String get budgetHeadline => 'Anggaran';

  @override
  String get budgetLimit => 'Batas per Bulan';

  @override
  String get budgetLimitHeadline => 'Penyesuaian Batas';

  @override
  String get budgetPositive => 'Anggaran, Penanganan Ringkasan';

  @override
  String get budgetPositiveOff => 'Abaikan nilai negatif';

  @override
  String get budgetPositiveOn => 'Sertakan nilai negatif';

  @override
  String get budgetRelativeLimit => 'Koefisien Relatif per Bulan';

  @override
  String get budgetTooltip => 'Buka Jenis Anggaran';

  @override
  String get budgetType => 'Interval Penganggaran';

  @override
  String get budgetTypeAsIs => 'Tanpa batas';

  @override
  String get budgetTypeFixed => 'Tetap';

  @override
  String get budgetTypeMonth => 'bulanan';

  @override
  String get budgetTypeRelative => 'Relatif';

  @override
  String get budgetTypeWeek => 'mingguan';

  @override
  String get budgetTypeYear => 'tahunan';

  @override
  String get cash => 'Tunai';

  @override
  String get chartBarRace => 'Balapan Batang untuk Kategori';

  @override
  String get chartFlow =>
      'Diagram alir: pemasukan dan pengeluaran per kategori';

  @override
  String get chartFlowCarried => 'Dibawa';

  @override
  String get chartFlowDeficit => 'Kelebihan belanja';

  @override
  String get chartFlowOther => 'Lainnya';

  @override
  String get chartFlowUnspent => 'Tidak terpakai';

  @override
  String get chartForecast => 'Grafik Prakiraan';

  @override
  String get chartOHLC => 'Grafik Candlestick (OHLC)';

  @override
  String get chartYtdExpense => 'Pengeluaran YTD';

  @override
  String get clear => 'Hapus Nilai';

  @override
  String get closeTooltip => 'Tutup';

  @override
  String get closedAt => 'Selesai hingga Tanggal';

  @override
  String get cmpChart => 'Diagram';

  @override
  String get cmpRecent => 'Item Terbaru';

  @override
  String get cmpRecentCount => 'Ukuran Daftar';

  @override
  String get coAuthor => 'penulis';

  @override
  String get coConsult => 'penasihat';

  @override
  String get coDeveloper => 'pengembang';

  @override
  String get coNew => 'Bergabung';

  @override
  String get coPromoter => 'promotor';

  @override
  String get coTranslator => 'penerjemah';

  @override
  String get coef => 'koef.';

  @override
  String get collapse => 'Ciutkan (Pulihkan) Bagian';

  @override
  String get color => 'Warna';

  @override
  String get colorApp => 'Kustom';

  @override
  String get colorBackground => 'Latar Belakang';

  @override
  String get colorDark => 'Gelap';

  @override
  String get colorInversePrimary => 'Primer Terbalik';

  @override
  String get colorInverseSurface => 'Permukaan Terbalik';

  @override
  String get colorLight => 'Terang';

  @override
  String get colorOnInverseSurface => 'Di Atas Permukaan Terbalik';

  @override
  String get colorOnSecondary => 'Di Atas Sekunder';

  @override
  String get colorOnSecondaryContainer => 'Di Atas Kontainer';

  @override
  String get colorPrimary => 'Primer';

  @override
  String get colorRestore => 'Atur Ulang Palet';

  @override
  String get colorSecondary => 'Sekunder';

  @override
  String get colorSystem => 'Bawaan';

  @override
  String get colorTheme => 'Palet';

  @override
  String get colorTooltip => 'Pilih Warna';

  @override
  String get colorType => 'Jenis Warna';

  @override
  String get colorUser => 'Pribadi';

  @override
  String columnMap(Object value) {
    return 'Pemetaan untuk Kolom \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - Pilih Pemetaan Kolom';
  }

  @override
  String get completeGoalTooltip => 'Selesaikan Target';

  @override
  String get confirmHeader => 'Konfirmasi Tindakan';

  @override
  String get confirmTooltip =>
      'Apakah Anda yakin? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get contributors => 'Kontributor';

  @override
  String get conversion => 'Konversi';

  @override
  String conversionMessage(Object currency) {
    return 'Diambil dalam $currency';
  }

  @override
  String get copiedToClipboard => 'Disalin ke Papan Klip';

  @override
  String get createAccountHeader => 'Buat Akun baru';

  @override
  String get createAccountTooltip => 'Buat Akun baru';

  @override
  String get createBillHeader => 'Buat Transaksi baru';

  @override
  String get createBillTooltip => 'Tambah Tagihan baru';

  @override
  String get createBudgetHeader => 'Kategori Anggaran Baru';

  @override
  String get createBudgetTooltip => 'Buat Kategori Anggaran baru';

  @override
  String get createGoalHeader => 'Buat Target';

  @override
  String get createGoalTooltip => 'Tambah Target baru';

  @override
  String get createIncomeTooltip => 'Tambah Pemasukan baru';

  @override
  String get createPaymentTooltip => 'Tambah Pembayaran baru';

  @override
  String get createTransferTooltip => 'Buat Transfer';

  @override
  String get credit => 'Kredit';

  @override
  String get creditCard => 'Kartu Kredit';

  @override
  String get currency => 'Mata Uang';

  @override
  String get currencyAddHeadline => 'Pertukaran Mata Uang';

  @override
  String get currencyAddTooltip => 'Tambah Kurs Mata Uang';

  @override
  String get currencyDefault => 'Mata Uang Bawaan';

  @override
  String get currencyDistribution => 'Distribusi';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Pertukaran Mata Uang: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Mata Uang';

  @override
  String currencyIn(Object value) {
    return 'Dalam $value';
  }

  @override
  String get currencyShort => 'Mata Uang';

  @override
  String get currencyTooltip => 'Jenis Mata Uang (Kode)';

  @override
  String get currencyUpdateTooltip => 'Perbarui Kurs Mata Uang';

  @override
  String get currentDate => 'Penanda Tanggal Saat Ini';

  @override
  String get customAddTooltip => 'Tambah Widget';

  @override
  String get customDeleteTooltip => 'Hapus Kustomisasi';

  @override
  String get customSaveTooltip => 'Simpan Kustomisasi';

  @override
  String get customizeTooltip => 'Sesuaikan Halaman';

  @override
  String get darkMode => 'Gelap';

  @override
  String get dateFormat => 'Format Tanggal';

  @override
  String get dateRange => 'Rentang Tanggal';

  @override
  String get dateTooltip => 'Pilih Tanggal';

  @override
  String get dayMonday => 'Senin';

  @override
  String get daySaturday => 'Sabtu';

  @override
  String get dayStartOfMonth => 'Awal Bulan';

  @override
  String get dayStartOfWeek => 'Awal Minggu';

  @override
  String get daySunday => 'Minggu';

  @override
  String get deactivateAction => 'Nonaktifkan Perlindungan Kata Sandi';

  @override
  String get debitCard => 'Kartu Debit';

  @override
  String def(Object value) {
    return 'Nilai Bawaan untuk \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Nonaktifkan Akun';

  @override
  String get deleteBillTooltip => 'Hapus Tagihan';

  @override
  String get deleteBudgetTooltip => 'Nonaktifkan Kategori Anggaran';

  @override
  String get deleteGoalTooltip => 'Hapus Target';

  @override
  String get deleteInvoiceTooltip => 'Hapus Faktur';

  @override
  String get deletePaymentTooltip => 'Hapus Pembayaran';

  @override
  String get deleteTooltip => 'Hapus';

  @override
  String get deleteTransferTooltip => 'Hapus Transfer';

  @override
  String get deposit => 'Deposito';

  @override
  String get description => 'Deskripsi';

  @override
  String get descriptionTooltip => 'Atur Detail Pengeluaran';

  @override
  String get design => 'Mode Desain (Sesuai Budaya)';

  @override
  String get designAsiaGeneral => 'Asia Umum';

  @override
  String get designGermany => 'Jerman';

  @override
  String get designGlobal => 'Global';

  @override
  String get designRtlGeneral => 'Tulisan Kanan-ke-Kiri';

  @override
  String get details => 'Detail';

  @override
  String get detailsTooltip => '****2345 - 4 digit terakhir nomor';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'jam dalam am/pm (0~11)';

  @override
  String get dtDay => 'hari dalam bulan';

  @override
  String get dtEscape => 'escape untuk teks';

  @override
  String get dtHalfHour => 'jam dalam am/pm (1~12)';

  @override
  String get dtHour => 'jam dalam sehari (0~23)';

  @override
  String get dtMinute => 'menit dalam jam';

  @override
  String get dtMonth => 'bulan dalam tahun';

  @override
  String get dtNamedDay => 'hari dalam minggu';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'tanda kutip tunggal';

  @override
  String get dtSecond => 'detik dalam menit';

  @override
  String get dtYear => 'tahun';

  @override
  String get editAccountHeader => 'Perbarui Akun';

  @override
  String get editAccountTooltip => 'Ubah Akun';

  @override
  String get editBillHeader => 'Perbarui Tagihan';

  @override
  String get editBillTooltip => 'Ubah Tagihan';

  @override
  String get editBudgetHeader => 'Perbarui Kategori Anggaran';

  @override
  String get editBudgetTooltip => 'Ubah Kategori Anggaran';

  @override
  String get editGoalHeader => 'Perbarui Target';

  @override
  String get editGoalTooltip => 'Ubah Target';

  @override
  String get editInvoiceTooltip => 'Ubah Faktur';

  @override
  String get editPaymentTooltip => 'Ubah Pembayaran';

  @override
  String get editTooltip => 'Ubah';

  @override
  String get editTransferTooltip => 'Ubah Transfer';

  @override
  String get enableBankingAppId => 'ID aplikasi';

  @override
  String get enableBankingBank => 'Bank';

  @override
  String get enableBankingCode =>
      'Alamat halaman yang terbuka setelah otorisasi';

  @override
  String get enableBankingCodeTooltip =>
      'Konfirmasikan akses di bank, lalu salin alamat dari browser dan tempelkan di sini';

  @override
  String get enableBankingCountry => 'Negara (kode ISO, mis. DE)';

  @override
  String get enableBankingDescription =>
      'Impor saldo dan transaksi dari bank Eropa melalui Enable Banking API (PSD2) dengan aplikasi Anda sendiri yang terdaftar di enablebanking.com. Akses hanya baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Isi ID aplikasi, kunci privat, URL pengalihan, dan negara';

  @override
  String get enableBankingKey => 'Kunci privat (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Kunci privat tidak valid: blok PEM \"PRIVATE KEY\" diharapkan';

  @override
  String get enableBankingKeyNotRsa =>
      'Kunci privat tidak valid: kunci RSA diharapkan';

  @override
  String get enableBankingKeyTooltip =>
      'Dibuat bersama aplikasi di Enable Banking Control Panel; disimpan terenkripsi. Biarkan kosong untuk mempertahankan kunci yang tersimpan';

  @override
  String get enableBankingLoadBanks => 'Muat bank';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking tidak mengembalikan halaman otorisasi';

  @override
  String get enableBankingNoCode => 'Kode otorisasi tidak ditemukan di alamat';

  @override
  String get enableBankingRedirect => 'URL pengalihan';

  @override
  String get enableBankingRedirectTooltip =>
      'Terdaftar untuk aplikasi; bank kembali ke URL ini setelah otorisasi';

  @override
  String get enableBankingStateMismatch =>
      'Alamat milik otorisasi lain, hubungkan kembali';

  @override
  String get encryptionMode => 'Enkripsi Data';

  @override
  String error(Object value) {
    return 'Kesalahan: $value';
  }

  @override
  String get errorExpired => 'Kartu kedaluwarsa';

  @override
  String get errorNegative => 'Tidak boleh negatif! Harap perbaiki kesalahan';

  @override
  String get example => 'Contoh';

  @override
  String get expand => 'Perluas Bagian';

  @override
  String get expense => 'Jumlah Pengeluaran';

  @override
  String get expenseDateTime => 'Ditagih Pada';

  @override
  String get expenseHeadline => 'Pengeluaran';

  @override
  String get expenseTransfer => 'Jumlah Transfer';

  @override
  String exportFile(Object value) {
    return 'Ekspor sebagai file .$value';
  }

  @override
  String get exportFileHint =>
      'Pengeluaran dan pemasukan disimpan ke spreadsheet, satu lembar per bulan';

  @override
  String get exportToFile => 'Ekspor ke File';

  @override
  String get failData => 'Pengurangan Jumlah';

  @override
  String get finTsApproved => 'Disetujui di aplikasi bank';

  @override
  String get finTsBankCode => 'Kode bank (BLZ)';

  @override
  String get finTsCustomerId => 'ID pelanggan (jika berbeda dari ID pengguna)';

  @override
  String get finTsDescription =>
      'Impor saldo dan transaksi dari bank yang mendukung FinTS 4.1 (PIN/TAN). Akses hanya baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Isi URL server, kode bank, ID pengguna, dan nomor registrasi produk';

  @override
  String finTsLoginChanged(Object value) {
    return 'Bank telah mengubah data masuk, perbarui ID pengguna atau ID pelanggan: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'Bank menolak login sebelumnya: $value. Coba lagi dengan PIN yang dimasukkan?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'Hanya digunakan untuk sesi ini dan tidak pernah disimpan';

  @override
  String get finTsProductId => 'Nomor registrasi produk';

  @override
  String get finTsProductIdTooltip =>
      'Diterbitkan oleh Deutsche Kreditwirtschaft untuk pembuat aplikasi';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Autentikasi transaksi (TAN)';

  @override
  String get finTsTanMedium => 'Pilih media TAN';

  @override
  String get finTsTanMethod => 'Pilih metode TAN';

  @override
  String get finTsUrl => 'URL server FinTS bank';

  @override
  String get finTsUserId => 'ID pengguna (login)';

  @override
  String get finTsVersion => 'Versi protokol';

  @override
  String get finTsWebUnsupported =>
      'Server bank tidak mengizinkan akses dari browser. Gunakan aplikasi desktop atau seluler.';

  @override
  String get flowTypeInvoice => 'Faktur';

  @override
  String get flowTypeTooltip => 'Jenis Jumlah: Tagihan, Faktur';

  @override
  String get forecastData => 'Prakiraan';

  @override
  String get from => 'dari';

  @override
  String get goNextTooltip => 'Lanjut';

  @override
  String get goalHeadline => 'Target';

  @override
  String goalProfit(Object value) {
    return 'Target Tujuan: $value';
  }

  @override
  String get goalProfitTooltip => 'Keuntungan vs Target Tujuan';

  @override
  String get goalTooltip => 'Buka Target';

  @override
  String get hasEncrypted => 'Setelah diatur, tidak dapat diubah';

  @override
  String get helpTooltip => '[Bantuan] Tampilkan Deskripsi Halaman Ini';

  @override
  String get homeHeadline => 'Beranda';

  @override
  String get homeTooltip => 'Kembali ke Halaman Utama';

  @override
  String get hour => 'Jam';

  @override
  String get icon => 'Ikon';

  @override
  String get iconTooltip => 'Pilih Ikon';

  @override
  String get ignoreTooltip => 'Abaikan';

  @override
  String get importAppHint =>
      'Ekspor transaksi ke file CSV di aplikasi lain, lalu pilih file tersebut di sini';

  @override
  String get importFileHint =>
      'Pilih file berisi transaksi atau rekening koran, lalu petakan kolomnya';

  @override
  String importFormatMismatch(Object value) {
    return 'File tidak terlihat seperti ekspor dari $value';
  }

  @override
  String get importFromApp => 'Impor dari Aplikasi Lain';

  @override
  String get importFromFile => 'Impor dari File';

  @override
  String get importHeadline => 'Impor / Ekspor';

  @override
  String importNotImported(Object value) {
    return 'Tidak diimpor (transfer, terjadwal, atau kosong): $value';
  }

  @override
  String get income => 'Jumlah Pemasukan';

  @override
  String get incomeHeadline => 'Pemasukan';

  @override
  String get incomeHealth => 'Radar Kesehatan Pemasukan';

  @override
  String get incomeTooltip => 'Atur Detail Pemasukan';

  @override
  String get integrationAccessDenied =>
      'Akses telah dicabut atau kredensial salah';

  @override
  String get integrationConnect => 'Hubungkan';

  @override
  String get integrationDateFrom => 'Impor transaksi sejak';

  @override
  String get integrationDefaultBudgetCategory => 'Kategori anggaran default';

  @override
  String get integrationDisconnect => 'Putuskan';

  @override
  String get integrationForget => 'Lupakan akses';

  @override
  String get integrationHeadline => 'Integrasi';

  @override
  String integrationHttpError(Object value) {
    return 'Layanan merespons dengan kesalahan (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Hanya alamat aman (HTTPS) yang diizinkan';

  @override
  String get integrationImport => 'Impor transaksi';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Diimpor: $added, dilewati karena sudah ada: $skipped, tertunda (tidak diimpor): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Jumlah tidak valid: $value';
  }

  @override
  String get integrationNoAccounts => 'Bank tidak memberikan rekening apa pun';

  @override
  String get integrationPaymentRequired =>
      'Layanan memerlukan pembayaran untuk akses';

  @override
  String get integrationSelectTarget =>
      'Pilih rekening dan kategori anggaran tujuan impor';

  @override
  String integrationServiceError(Object value) {
    return 'Pesan layanan: $value';
  }

  @override
  String get integrationUnexpectedResponse =>
      'Respons tak terduga dari layanan';

  @override
  String get investecApiKey => 'Kunci API';

  @override
  String get investecClientId => 'ID klien';

  @override
  String get investecCredentialsTooltip =>
      'Dibuat di Investec Online pada Investec Developer → API keys; disimpan terenkripsi';

  @override
  String get investecDescription =>
      'Impor saldo dan transaksi rekening Investec Private Banking (Afrika Selatan) melalui Programmable Banking API dengan kunci API Anda sendiri. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (Afrika Selatan)';

  @override
  String get investecIncomplete => 'Isi ID klien, secret, dan kunci API';

  @override
  String get investecSandbox => 'Sandbox (data uji)';

  @override
  String get investecSecret => 'Secret';

  @override
  String get investecSteps =>
      'Cara mendapatkan kunci API:\n1. Masuk ke Investec Online dan daftar ke Investec Developer (Programmable Banking)\n2. Buka API keys dan buat kunci dengan akses ke rekening dan transaksi\n3. Konfirmasi dengan verifikasi dua langkah lalu salin ID klien, secret, dan kunci API\n4. Tempel di bawah dan tekan \"Hubungkan\"';

  @override
  String get invoiceHeadline => 'Faktur';

  @override
  String invoiceSum(Object value) {
    return 'Faktur: $value';
  }

  @override
  String get isCleaned => 'Hapus data yang ada';

  @override
  String get isCreated => 'Sudah dibuat, ikuti langkah berikutnya!';

  @override
  String get isEncrypted => 'File dienkripsi (secara bawaan)';

  @override
  String get isRequired => 'wajib diisi';

  @override
  String get language => 'Bahasa';

  @override
  String get left => 'tersisa';

  @override
  String get lightMode => 'Terang';

  @override
  String get link => 'Uniform Resource Locator (URL)';

  @override
  String get managerHeadline => 'Pengelola';

  @override
  String get mcpCopyCommand => 'Salin Perintah untuk Claude Code';

  @override
  String get mcpCopyConfig => 'Salin Konfigurasi JSON';

  @override
  String get mcpDescription =>
      'Izinkan asisten AI seperti Claude membaca akun, anggaran, tujuan, dan transaksi Anda melalui Model Context Protocol. Server berjalan di dalam aplikasi ini dan hanya menerima koneksi dari komputer ini dengan token akses di bawah. Server hanya-baca, kecuali Anda mengizinkan penambahan transaksi.';

  @override
  String get mcpEnable => 'Jalankan Server MCP';

  @override
  String get mcpHeadline => 'Asisten AI (MCP)';

  @override
  String get mcpPort => 'Port';

  @override
  String get mcpPortInvalid => 'Port harus berupa angka dari 1024 hingga 65535';

  @override
  String get mcpPrivacy =>
      'Apa yang dibaca asisten dikirim ke penyedianya. Matikan server saat tidak digunakan.';

  @override
  String get mcpResetToken => 'Token Baru';

  @override
  String get mcpToken => 'Token Akses';

  @override
  String get mcpUrl => 'Alamat Server';

  @override
  String get mcpWrite =>
      'Izinkan Menambah Pengeluaran, Pemasukan, dan Transfer';

  @override
  String get mcpWriteHint =>
      'Asisten dapat mencatat transaksi baru; transaksi yang ada tidak pernah diubah. Sambungkan ulang asisten untuk menerapkan';

  @override
  String get meaning => 'Arti';

  @override
  String get metricsHeadline => 'Metrik';

  @override
  String get metricsTooltip => 'Metrik';

  @override
  String get milestones => 'Tonggak Pencapaian';

  @override
  String get minute => 'Menit';

  @override
  String get missingContent => 'File tidak dapat diproses (atau dibatalkan)';

  @override
  String get monobankCreateAccount => 'Buat Akun';

  @override
  String get monobankDescription =>
      'Impor saldo dan transaksi kartu dan celengan monobank dengan token pribadi. monobank mengizinkan satu permintaan per menit: impor periode panjang memerlukan beberapa menit. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get monobankHeadline => 'monobank Personal API (Ukraina)';

  @override
  String get monobankJar => 'Celengan';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Meminta laporan: $done dari $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank mengizinkan satu permintaan per menit: berikutnya dalam $value dtk';
  }

  @override
  String get monobankToken => 'Token Pribadi';

  @override
  String get monobankTokenSteps =>
      'Cara mendapatkan token pribadi:\n1. Buka api.monobank.ua di peramban\n2. Pindai kode QR dengan aplikasi monobank dan konfirmasi akses\n3. Salin token dari halaman\n4. Tempel di bawah dan tekan \"Hubungkan\"\n5. Tautkan setiap kartu atau celengan ke akun (atau buat akun) lalu impor';

  @override
  String get monobankTokenTooltip =>
      'Diterbitkan di api.monobank.ua setelah memindai kode QR di aplikasi monobank; disimpan terenkripsi';

  @override
  String get monzoApprove =>
      'Setujui akses di aplikasi Monzo, lalu tekan \"Hubungkan\" lagi';

  @override
  String get monzoClientId => 'ID klien';

  @override
  String get monzoClientSecret => 'Secret klien';

  @override
  String get monzoClientSecretTooltip =>
      'Ditampilkan untuk klien OAuth di developers.monzo.com; disimpan terenkripsi. Biarkan kosong untuk mempertahankan secret yang tersimpan';

  @override
  String get monzoCode => 'Alamat halaman yang terbuka setelah masuk';

  @override
  String get monzoCodeTooltip =>
      'Jika Fingrom tidak terbuka secara otomatis, salin alamat dari browser dan tempelkan di sini';

  @override
  String get monzoDescription =>
      'Impor saldo dan transaksi rekening Monzo dengan klien OAuth Anda sendiri yang terdaftar di developers.monzo.com (hanya untuk penggunaan pribadi). Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get monzoExpired =>
      'Akses ke Monzo telah kedaluwarsa: hubungkan kembali';

  @override
  String monzoFullHistory(Object value) {
    return 'Riwayat lengkap tersedia hingga $value: pilih tanggal yang lebih awal dan impor sekarang. Setelah itu Monzo hanya menyediakan 90 hari terakhir';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Britania Raya)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo hanya menyediakan 90 hari terakhir: transaksi diimpor sejak $value';
  }

  @override
  String get monzoIncomplete =>
      'Isi ID klien, secret klien, dan URL pengalihan';

  @override
  String get monzoRedirect => 'URL pengalihan';

  @override
  String get monzoRedirectTooltip =>
      'Atur persis alamat ini untuk klien OAuth; Monzo kembali ke alamat ini setelah masuk';

  @override
  String get monzoSteps =>
      'Cara menghubungkan:\n1. Masuk ke developers.monzo.com dengan email akun Monzo Anda\n2. Buka Clients → New OAuth Client, pilih \"Confidential\", dan atur URL pengalihan yang ditampilkan di bawah\n3. Salin ID klien dan secret klien, tempel di bawah, dan tekan \"Hubungkan\"\n4. Buka tautan yang dikirim melalui email, setujui akses di aplikasi Monzo, dan tekan \"Hubungkan\" lagi\n5. Segera impor: riwayat lengkap hanya tersedia selama 5 menit setelah persetujuan, setelah itu hanya 90 hari terakhir';

  @override
  String get navigationTooltip => 'Buka menu utama';

  @override
  String netProfit(Object value) {
    return 'Keuntungan: $value';
  }

  @override
  String get noChartData =>
      'Data tidak ada (atau tidak cukup) untuk ditampilkan';

  @override
  String get notificationAccessSettings => 'Akses Notifikasi';

  @override
  String get notificationAccessSteps =>
      'Cara memberikan akses:\n1. Tekan \"Berikan Akses\" untuk membuka pengaturan sistem\n2. Izinkan Fingrom membaca notifikasi\n3. Jika Android melaporkan setelan terbatas: buka Info aplikasi Fingrom → ⋮ → \"Izinkan setelan terbatas\", lalu coba lagi\n4. Kembali ke Fingrom dan pilih aplikasi yang notifikasinya akan dibaca';

  @override
  String get notificationAccounts => 'Kata kunci akun';

  @override
  String get notificationAccountsTooltip =>
      'Kata yang mengenali akun dalam notifikasi (digit terakhir kartu, nama dompet): ketik kata dan tekan Enter untuk menambahkannya. Jika tidak, akun bawaan aplikasi yang digunakan';

  @override
  String get notificationApps => 'Aplikasi yang notifikasinya dibaca';

  @override
  String notificationAutoImported(Object value) {
    return 'Ditambahkan dari notifikasi: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Notifikasi yang dikenali ditambahkan tanpa konfirmasi: langsung saat Fingrom berjalan, jika tidak saat dibuka berikutnya. Yang tidak dikenali menunggu ditinjau';

  @override
  String get notificationBalance => 'Kata kunci saldo';

  @override
  String get notificationBalanceTooltip =>
      'Kata sebelum jumlah yang diabaikan (saldo, limit): ketik kata dan tekan Enter untuk menambahkannya';

  @override
  String notificationCaptured(Object value) {
    return 'Notifikasi yang ditangkap: $value';
  }

  @override
  String get notificationClear => 'Hapus yang ditangkap';

  @override
  String get notificationCurrencyTooltip =>
      'Jumlah tanpa mata uang (mis. Debit 20.00) diambil dalam mata uang ini';

  @override
  String get notificationDefaultAccount => 'Akun bawaan';

  @override
  String get notificationDescription =>
      'Buat transaksi dari notifikasi aplikasi perbankan dan pembayaran di perangkat ini. Hanya notifikasi dari aplikasi yang dipilih yang dibaca, dan notifikasi tetap tersimpan di perangkat hingga diimpor. Jumlah dan mata uang dikenali secara otomatis.';

  @override
  String get notificationGrant => 'Berikan Akses';

  @override
  String get notificationIncome => 'Kata kunci pemasukan';

  @override
  String get notificationIncomeTooltip =>
      'Kata yang menandai notifikasi sebagai pemasukan: ketik kata dan tekan Enter untuk menambahkannya';

  @override
  String get notificationMerchant => 'Label pedagang';

  @override
  String get notificationMerchantTooltip =>
      'Kata yang diikuti titik dua dan nama pedagang (Lokasi: Toko): ketik kata dan tekan Enter untuk menambahkannya';

  @override
  String get notificationNoApps =>
      'Belum ada notifikasi yang diterima: aplikasi muncul di sini setelah mengirim notifikasi';

  @override
  String get notificationUnparsed => 'Tidak dikenali';

  @override
  String get notifyHeadline => 'Pengurai Notifikasi';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Urutan prioritas';

  @override
  String get orderUnpin => 'Urutan umum';

  @override
  String get outputFile => 'Tujuan untuk file';

  @override
  String get parseFile => 'Urai File';

  @override
  String get password => 'Kata Sandi';

  @override
  String get path => 'Nama File (untuk menyimpan ke, atau memuat dari)';

  @override
  String get paymentType => 'Interval Pembayaran';

  @override
  String get paymentsHeadline => 'Pembayaran Berulang';

  @override
  String get pearDisabled => '-- nonaktif --';

  @override
  String get pearLoading => 'Sedang Diproses...';

  @override
  String get peerAccept => 'terima';

  @override
  String get peerAction => 'Tindakan';

  @override
  String get peerClosed => 'dihentikan';

  @override
  String get peerConnect => 'Hubungkan Perangkat';

  @override
  String get peerConnectBtn => 'hubungkan';

  @override
  String get peerDelete => 'hapus';

  @override
  String get peerDevice => 'Perangkat Terhubung';

  @override
  String get peerId => 'Pengenal Perangkat Anda untuk Koneksi';

  @override
  String get peerOffline => 'offline';

  @override
  String get peerOnline => 'terhubung';

  @override
  String get peerOtherId => 'Pengenal Perangkat untuk Koneksi';

  @override
  String get peerPending => 'menunggu';

  @override
  String get peerPing => 'ping';

  @override
  String get peerSent => 'Data ditransfer ke Perangkat yang terhubung';

  @override
  String get peerStatus => 'Status';

  @override
  String get peerSync => 'Transfer Data';

  @override
  String pickFile(Object value) {
    return 'Pilih file .$value';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Ditampilkan di Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Hubungkan bank';

  @override
  String get plaidCountries => 'Negara';

  @override
  String get plaidCountriesTooltip =>
      'Kode ISO negara bank Anda, dipisahkan koma (mis. US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Impor saldo dan transaksi bank di AS, Kanada, Inggris, dan Eropa melalui Plaid dengan kunci Anda sendiri dari Plaid Dashboard (paket gratis Trial mengizinkan 10 koneksi bank nyata). Secret tetap di perangkat ini. Akses hanya baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get plaidDisconnected =>
      'Koneksi bank memerlukan perhatian Anda (mis. login baru atau pembaruan persetujuan): hubungkan bank lagi';

  @override
  String get plaidEnvironment => 'Lingkungan';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Isi Client ID, secret, dan negara';

  @override
  String get plaidLinkOpened =>
      'Masuk ke bank Anda di halaman Plaid yang dibuka, lalu kembali ke Fingrom';

  @override
  String get plaidLinkPending =>
      'Belum ada bank yang terhubung di halaman Plaid yang dibuka: selesaikan, atau tekan \"Hubungkan bank\" lagi';

  @override
  String get plaidNoItems =>
      'Belum ada bank yang terhubung: tekan \"Hubungkan bank\"';

  @override
  String get plaidNotReady =>
      'Plaid masih mengambil transaksi dari bank: coba lagi dalam beberapa menit';

  @override
  String get plaidSecret => 'Secret';

  @override
  String get plaidSecretTooltip =>
      'Secret dari lingkungan yang dipilih; disimpan terenkripsi. Biarkan kosong untuk mempertahankan yang tersimpan';

  @override
  String get plaidSteps =>
      'Cara menghubungkan:\n1. Daftar di dashboard.plaid.com (pilih \"Personal use\" untuk paket gratis Trial)\n2. Salin Client ID dan secret lingkungan (Developers → Keys)\n3. Isi di bawah bersama negara bank Anda (sandbox: data uji, masuk ke bank sebagai \"user_good\" dengan \"pass_good\")\n4. Tekan \"Hubungkan bank\" dan masuk ke bank Anda di halaman Plaid yang dibuka; kembali di Fingrom, tekan \"Hubungkan\" jika akun tidak ditampilkan\n5. Pilih akun dan kategori anggaran, lalu tekan \"Impor transaksi\"';

  @override
  String pongStatus(Object uuid) {
    return 'Permintaan diterima dari $uuid';
  }

  @override
  String get privatBankAdd => 'Tambah Rekening';

  @override
  String get privatBankDescription =>
      'Impor saldo dan transaksi rekening bisnis (usaha perorangan dan perusahaan) dari Privat24 for Business dengan token Autoclient. Rekening pribadi tidak didukung oleh API. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (Ukraina)';

  @override
  String get privatBankIban => 'IBAN Rekening';

  @override
  String get privatBankIbanInvalid =>
      'Masukkan IBAN Ukraina: UA diikuti 27 digit';

  @override
  String get privatBankIbanTooltip =>
      'API tidak menyediakan daftar rekening: tambahkan IBAN rekening satu per satu';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank sedang menyiapkan mutasi (fase $value): coba lagi dalam beberapa menit';
  }

  @override
  String get privatBankRemove => 'Hapus Rekening';

  @override
  String get privatBankToken => 'Token Autoclient';

  @override
  String get privatBankTokenSteps =>
      'Cara mendapatkan token Autoclient:\n1. Masuk ke Privat24 for Business\n2. Buka Integrasi (Autoclient)\n3. Aktifkan dan salin tokennya\n4. Tempelkan di bawah dan tekan \"Hubungkan\"\n5. Tambahkan IBAN rekening yang akan diimpor';

  @override
  String get privatBankTokenTooltip =>
      'Diterbitkan di Privat24 for Business pada Integrasi (Autoclient); disimpan terenkripsi';

  @override
  String get processIsFinished => 'Selesai!';

  @override
  String progress(Object value) {
    return 'Kemajuan: $value%';
  }

  @override
  String get raiseData => 'Penambahan Jumlah';

  @override
  String get recoveryHeadline => 'Pemulihan';

  @override
  String get recoveryTooltip => 'Pulihkan Dari';

  @override
  String get releases => 'Rilis';

  @override
  String get reset => 'atur ulang';

  @override
  String get returnBack => 'Kembali';

  @override
  String get roadmap => 'Peta Jalan';

  @override
  String get saveNotification => 'Perubahan disimpan!';

  @override
  String get saveSettingsTooltip => 'Simpan';

  @override
  String get saveTooltip => 'Simpan Ke';

  @override
  String search(Object value) {
    return 'Tampilkan Berdasarkan Pola \'$value\'';
  }

  @override
  String get searchTooltip => 'Cari';

  @override
  String get secureBioNotMatch => 'Autentikasi gagal! Silakan coba lagi';

  @override
  String get secureBioPromptReason => 'Silakan autentikasi untuk melanjutkan';

  @override
  String get secureBioPromptTitle => 'Autentikasi Biometrik';

  @override
  String get secureOtpCode => 'Kode Kata Sandi Sekali Pakai';

  @override
  String get secureOtpCodeInvalid =>
      'Tidak valid! Silakan ambil kode baru dan masukkan';

  @override
  String get secureOtpDeactivated => 'Perlindungan Kata Sandi dinonaktifkan';

  @override
  String get securePassword => 'Kata Sandi (Frasa Pemulihan)';

  @override
  String get securePasswordEmpty => 'Kata sandi tidak boleh kosong!';

  @override
  String get securePasswordNotMatch => 'Kata sandi tidak cocok!';

  @override
  String get securePasswordRepeat => 'Ulangi Kata Sandi';

  @override
  String get securityHeadline => 'Keamanan';

  @override
  String get settingsBaseHeadline => 'Dasar';

  @override
  String get settingsHeadline => 'Pengaturan';

  @override
  String get settingsSaved => 'Pengaturan disimpan!';

  @override
  String get simpleFinDescription =>
      'Impor saldo dan transaksi dari bank dan penerbit kartu AS melalui SimpleFIN Bridge. Akses hanya baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge mengembalikan alamat akses tanpa kredensial';

  @override
  String get simpleFinToken => 'Token penyiapan SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'Token penyiapan tidak ada atau sudah digunakan';

  @override
  String get simpleFinTokenInvalid => 'Token penyiapan SimpleFIN tidak valid';

  @override
  String get simpleFinTokenTooltip =>
      'Dibuat di SimpleFIN Bridge Anda (mis. bridge.simplefin.org) untuk aplikasi ini; hanya dapat digunakan sekali';

  @override
  String get skipFromTotals => 'Kecualikan dari Total';

  @override
  String get skipTooltip => 'Lewati Langkah';

  @override
  String get sortTooltip => 'Urutkan Item';

  @override
  String get sortingAmountAsc => 'Jumlah Menaik';

  @override
  String get sortingAmountDesc => 'Jumlah Menurun';

  @override
  String get sortingCreatedAtAsc => 'Dibuat Pada Menaik';

  @override
  String get sortingCreatedAtDesc => 'Dibuat Pada Menurun';

  @override
  String get sortingTitleAsc => 'Judul Menaik';

  @override
  String get sortingTitleDesc => 'Judul Menurun';

  @override
  String get sortingUpdatedAtAsc => 'Diperbarui Pada Menaik';

  @override
  String get sortingUpdatedAtDesc => 'Diperbarui Pada Menurun';

  @override
  String get spent => 'terpakai';

  @override
  String get splitCancelTooltip => 'Batalkan Pemisahan per Bulan';

  @override
  String get splitHeadline => 'Pisahkan Tagihan';

  @override
  String get splitTooltip => 'Tentukan Batas per Bulan';

  @override
  String get starlingDescription =>
      'Impor saldo dan transaksi rekening Starling Bank dengan Token Akses Pribadi dari akun pengembang gratis Anda. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (Britania Raya)';

  @override
  String get starlingScopes =>
      'Token tidak memiliki salah satu izin: buat dengan cakupan \"account:read\", \"balance:read\", dan \"transaction:read\"';

  @override
  String get starlingToken => 'Token Akses Pribadi';

  @override
  String get starlingTokenSteps =>
      'Cara mendapatkan Token Akses Pribadi:\n1. Daftar di developer.starlingbank.com (gratis)\n2. Buka Personal Access, tambahkan akun Starling Anda, dan setujui di aplikasi Starling\n3. Buat token dengan cakupan \"account:read\", \"balance:read\", dan \"transaction:read\"\n4. Tempel di bawah dan tekan \"Hubungkan\"';

  @override
  String get starlingTokenTooltip =>
      'Dibuat di developer.starlingbank.com pada Personal Access; disimpan terenkripsi';

  @override
  String get subscription =>
      'Sebagai proyek sumber terbuka, berlangganan tidak akan membuka fitur tambahan apa pun. Namun, hal ini akan menjadi investasi bagi pengembangan dan peningkatan aplikasi yang berkelanjutan, serta untuk menjaga ketersediaannya.';

  @override
  String get subscriptionCoffee => 'Belikan Kopi';

  @override
  String get subscriptionDonorbox => 'Berlangganan melalui Donorbox';

  @override
  String get subscriptionGithub => 'Berlangganan melalui GitHub';

  @override
  String get subscriptionHeadline => 'Sponsor';

  @override
  String get subscriptionPatreon => 'Berlangganan melalui Patreon';

  @override
  String get subscriptionPaypal => 'Belikan Kopi (PayPal)';

  @override
  String get subscriptionTooltip => 'Dukungan (Sponsor)';

  @override
  String get success => 'Berhasil';

  @override
  String get summary => 'Ringkasan';

  @override
  String get symbol => 'Simbol';

  @override
  String get syncHeadline => 'Sinkronisasi Perangkat';

  @override
  String get systemMode => 'Sistem';

  @override
  String get tags => 'Tag';

  @override
  String get tagsEmpty => 'Tidak ada yang ditemukan untuk tag yang dipilih';

  @override
  String get tagsHeadline => 'Cari berdasarkan Tag';

  @override
  String get tagsTooltip => 'Tekan Enter atau ketik koma untuk menambahkan tag';

  @override
  String get tapToOpen => 'Ketuk untuk Membuka';

  @override
  String get targetAmount => 'Jumlah Target';

  @override
  String get tellerAccessToken => 'Token akses';

  @override
  String get tellerAccessTokenTooltip =>
      'Ditampilkan oleh halaman koneksi setelah bank ditautkan: tempelkan di sini jika Fingrom tidak terbuka secara otomatis';

  @override
  String get tellerAppId => 'ID aplikasi';

  @override
  String get tellerAppIdTooltip =>
      'Ditampilkan di Teller Dashboard, diawali dengan \"app_\"';

  @override
  String get tellerCertificate => 'Sertifikat (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Sertifikat tidak valid: blok PEM \"CERTIFICATE\" diharapkan';

  @override
  String get tellerCertificateTooltip =>
      'Diterbitkan di Teller Dashboard (Certificates); disimpan terenkripsi. Biarkan kosong untuk mempertahankan sertifikat yang tersimpan';

  @override
  String get tellerConnectBank => 'Hubungkan bank';

  @override
  String get tellerConnectPage => 'Halaman koneksi';

  @override
  String get tellerConnectPageTooltip =>
      'Membuka Teller Connect di browser dan mengembalikan token akses ke Fingrom';

  @override
  String get tellerDescription =>
      'Impor saldo dan transaksi dari bank dan penerbit kartu AS melalui Teller dengan aplikasi Anda sendiri yang terdaftar di teller.io (paket gratis mengizinkan 100 koneksi bank nyata). Akses hanya baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get tellerDisconnected =>
      'Koneksi bank memerlukan perhatian Anda (mis. login baru atau kode konfirmasi): hubungkan bank lagi';

  @override
  String get tellerEnvironment => 'Lingkungan';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Isi ID aplikasi; sertifikat dan kunci privat diperlukan untuk data bank nyata';

  @override
  String get tellerKey => 'Kunci privat (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Kunci privat tidak valid: blok PEM \"PRIVATE KEY\" diharapkan';

  @override
  String get tellerKeyTooltip =>
      'Diunduh bersama sertifikat; disimpan terenkripsi. Biarkan kosong untuk mempertahankan kunci yang tersimpan';

  @override
  String get tellerMissingCertificate =>
      'Teller menolak permintaan tanpa sertifikat klien: unggah sertifikat dan kunci privat, atau pilih sandbox';

  @override
  String get tellerSteps =>
      'Cara menghubungkan:\n1. Daftar di teller.io dan buka Teller Dashboard\n2. Salin ID aplikasi, lalu buat dan unduh sertifikat beserta kunci privatnya (Certificates)\n3. Isi di bawah dan pilih lingkungan (sandbox: data uji, masuk ke bank sebagai \"username\" dengan \"password\")\n4. Tekan \"Hubungkan bank\" dan masuk ke bank Anda di halaman yang terbuka\n5. Pilih rekening dan kategori anggaran, lalu tekan \"Impor transaksi\"';

  @override
  String get tellerUpload => 'Unggah file';

  @override
  String get termPrivacy => 'Kebijakan Privasi';

  @override
  String get termUse => 'Ketentuan Penggunaan';

  @override
  String get title => 'Judul';

  @override
  String get titleAccountTooltip => 'Masukkan Pengenal Akun';

  @override
  String get titleBudgetTooltip => 'Masukkan Nama Kategori Anggaran';

  @override
  String get titleGoal => 'Target';

  @override
  String get titleGoalTooltip => 'Tentukan Deskripsi Target';

  @override
  String get to => 'ke';

  @override
  String get total => 'total';

  @override
  String get transactionFile => 'File Log Transaksi Fingrom (.log)';

  @override
  String get transferHeadline => 'Transfer';

  @override
  String get transferTooltip => 'Atur Detail Transfer';

  @override
  String get transfersHeadline => 'Transfer';

  @override
  String get typeButton => 'Tombol';

  @override
  String get upDescription =>
      'Impor saldo dan transaksi rekening pengeluaran dan tabungan Up dengan Token Akses Pribadi. Transfer antar rekening Up yang ditautkan (termasuk Round Ups) diimpor sebagai transfer. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get upHeadline => 'Up Banking API (Australia)';

  @override
  String get upToken => 'Token Akses Pribadi';

  @override
  String get upTokenSteps =>
      'Cara mendapatkan Token Akses Pribadi:\n1. Buka aplikasi Up dan masuk ke Data sharing → Personal Access Token (atau masuk di api.up.com.au)\n2. Buat token dan salin (diawali dengan \"up:yeah:\"); token baru menggantikan token sebelumnya\n3. Tempel di bawah dan tekan \"Hubungkan\"\n4. Tautkan setiap rekening Up (termasuk tabungan) agar transfer di antaranya diimpor sebagai transfer';

  @override
  String get upTokenTooltip =>
      'Dibuat di aplikasi Up atau di api.up.com.au; disimpan terenkripsi. Hanya token terbaru yang berlaku';

  @override
  String get updateAccountTooltip => 'Perbarui Akun';

  @override
  String get updateBillTooltip => 'Perbarui Tagihan';

  @override
  String get updateBudgetTooltip => 'Perbarui Kategori Anggaran';

  @override
  String get updateGoalTooltip => 'Perbarui Target';

  @override
  String get updatePaymentTooltip => 'Perbarui Pembayaran';

  @override
  String get username => 'Nama Pengguna (Akun)';

  @override
  String get uuid => 'Pengenal Unik Transaksi';

  @override
  String get validTillDate => 'Berlaku Hingga';

  @override
  String get webDav => 'Web Distributed Authoring and Versioning (WebDav)';

  @override
  String get wiseDescription =>
      'Impor saldo dan transaksi akun multi-mata uang Wise dengan Token API Pribadi. Konversi antar saldo yang ditautkan diimpor sebagai transfer. Akses hanya-baca: tidak ada pembayaran yang dilakukan.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles =>
      'Tidak ada profil Wise yang tersedia untuk token ini';

  @override
  String get wiseProfile => 'Profil';

  @override
  String get wiseScaRequired =>
      'Wise memerlukan autentikasi pelanggan yang kuat: buka laporan saldo ini di aplikasi Wise, lalu coba lagi';

  @override
  String get wiseToken => 'Token API Pribadi';

  @override
  String get wiseTokenSteps =>
      'Cara mendapatkan Token API Pribadi:\n1. Masuk ke wise.com melalui browser (token tidak dapat dibuat di aplikasi seluler)\n2. Buka Pengaturan → Integrasi dan alat → Token API\n3. Pilih \"Tambah token baru\", beri nama (mis. Fingrom), dan pilih akses \"Hanya baca\"\n4. Konfirmasi dengan verifikasi dua langkah lalu salin token\n5. Tempel di bawah dan tekan \"Hubungkan\"';

  @override
  String get wiseTokenTooltip =>
      'Dibuat di Wise pada Pengaturan → Token API (hanya-baca jika tersedia); disimpan terenkripsi';

  @override
  String get zoomState => 'Perbesar / Perkecil';
}
