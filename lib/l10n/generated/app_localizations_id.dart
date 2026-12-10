// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Beranda';

  @override
  String get focus => 'Fokus';

  @override
  String get stats => 'Statistik';

  @override
  String get statsLoadFailed => 'Statistik tidak dapat dimuat.';

  @override
  String get account => 'Akun';

  @override
  String get themes => 'Tema';

  @override
  String get settings => 'Pengaturan';

  @override
  String get start => 'Mulai';

  @override
  String get pause => 'Jeda';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get clear => 'Hentikan dan simpan';

  @override
  String get done => 'Selesai';

  @override
  String get today => 'Hari ini';

  @override
  String get week => '7 hari terakhir';

  @override
  String get month => 'Bulan';

  @override
  String get allTime => 'Sepanjang waktu';

  @override
  String get recentSessions => 'Sesi terbaru';

  @override
  String get latestSessions => 'Sesi terakhir';

  @override
  String get partial => 'Sebagian';

  @override
  String get finished => 'Selesai';

  @override
  String get completed => 'Selesai';

  @override
  String get freePlan => 'Paket gratis';

  @override
  String get free => 'GRATIS';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Suara';

  @override
  String get testSound => 'Coba suara';

  @override
  String get soundSoftBell => 'Lonceng lembut';

  @override
  String get soundDigitalPing => 'Ping digital';

  @override
  String get soundCalmChime => 'Genta tenang';

  @override
  String get soundSilent => 'Senyap';

  @override
  String get vibration => 'Getar';

  @override
  String get keepScreenAwake => 'Biarkan layar tetap menyala';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get language => 'Bahasa';

  @override
  String get systemDefault => 'Default sistem';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Timer';

  @override
  String get breakLabel => 'Istirahat';

  @override
  String get cycles => 'Siklus';

  @override
  String get chooseTimeDescription =>
      'Pilih durasi dan berikan perhatian penuhmu.';

  @override
  String get custom => 'Kustom';

  @override
  String get customTime => 'Waktu kustom';

  @override
  String get minutesInput => 'Menit';

  @override
  String get cancel => 'Batal';

  @override
  String get set => 'Atur';

  @override
  String get completedTimeEmpty => 'Waktu yang selesai akan muncul di sini.';

  @override
  String get focusDescription =>
      'Siklus Pomodoro: waktu fokus lalu istirahat singkat.';

  @override
  String get sessionPlan => 'Rencana sesi';

  @override
  String cycleProgress(int current, int total) {
    return 'Siklus $current dari $total';
  }

  @override
  String get sessionComplete => 'Sesi selesai';

  @override
  String get focusComplete => 'Fokus selesai';

  @override
  String get statsDescription => 'Waktu apa adanya. Tidak lebih, tidak kurang.';

  @override
  String get bestDay => 'Hari terbaik';

  @override
  String bestDayWithDate(String date) {
    return 'Hari terbaik · $date';
  }

  @override
  String get averagePerActiveDay => 'Rata-rata per hari aktif';

  @override
  String get sessions => 'Sesi';

  @override
  String get partialSessions => 'Sesi sebagian';

  @override
  String get noSessionsYet => 'Belum ada sesi.';

  @override
  String get flipFocusUser => 'Pengguna Stillpoint';

  @override
  String get personalize => 'Personalisasi';

  @override
  String get darkGrey => 'Abu-abu gelap';

  @override
  String get softLight => 'Cahaya lembut';

  @override
  String get cleanGrey => 'Abu-abu bersih';

  @override
  String get amberGold => 'Emas kuning';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'Buka VIP';

  @override
  String get vipUnlocked => 'VIP terbuka';

  @override
  String get vipDescriptionReal =>
      'Pembelian sekali. Membuka statistik terperinci, suara fokus, pelindung runtunan, tema premium, suara tambahan, dan label tanpa batas.';

  @override
  String get vipUnlockedDescription =>
      'Peta tahunan dan laporan ada di Statistik, suara fokus di Pengaturan → Suara, tema di Personalisasi → Tema. Pelindung runtunan bekerja otomatis.';

  @override
  String get signInToUpgrade => 'Masuk ke akunmu dulu untuk membeli VIP.';

  @override
  String get purchasePending => 'Menyelesaikan pembelian...';

  @override
  String get localDataOnly => 'Hanya data lokal';

  @override
  String get privacyIntro =>
      'Kebijakan ini menjelaskan cara Stillpoint menangani data pada versi saat ini.';

  @override
  String get privacyAccountsOptional =>
      'Membuat akun bersifat opsional. Stillpoint berfungsi penuh secara offline tanpa akun.';

  @override
  String get privacyLocalStorage =>
      'Sesi timer, sesi fokus, statistik, tema, bahasa, dan pengaturan selalu disimpan lebih dulu di perangkat, dengan atau tanpa akun.';

  @override
  String get privacyDataStoredOnServer =>
      'Jika kamu membuat akun, server menyimpan alamat email, kata sandi yang di-hash (tidak pernah kata sandi teks biasa), riwayat sesi timer dan fokus beserta labelnya, dan hanya jika kamu membeli VIP: token pembelian, id produk, dan status akses.';

  @override
  String get privacyBackendSync =>
      'Saat masuk ke akun, sesi disinkronkan ke server kami agar riwayatmu tersedia di perangkat lain. Ini hanya terjadi setelah kamu secara eksplisit membuat akun atau masuk.';

  @override
  String get privacyAccountDeletion =>
      'Kamu dapat menghapus akun dan semua datanya di server secara permanen kapan saja melalui Akun -> Hapus akun.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint menawarkan satu pembelian opsional sekali bayar (VIP seumur hidup) melalui Google Play. Google Play memproses pembayaran secara langsung; Stillpoint tidak pernah melihat data kartumu. Pembelian diverifikasi dengan server Google Play sebelum VIP dibuka. Tidak ada langganan.';

  @override
  String get privacyNoAnalytics =>
      'Aplikasi ini tidak menyertakan analitik atau pelaporan error.';

  @override
  String get privacyLocalDeviceApis =>
      'Suara, getar, layar tetap menyala, notifikasi, widget layar utama, dan sensor gerak (untuk mode balik) menggunakan API lokal perangkat. Data gerak hanya dibaca selama sesi mode balik (di Android juga saat layar mati, melalui layanan latar belakang yang selalu menampilkan notifikasi), diproses di perangkat, dan tidak pernah disimpan atau dikirim.';

  @override
  String get privacyFutureFeatures =>
      'Jika suatu saat analitik atau pelaporan error ditambahkan, kebijakan ini akan diperbarui lebih dulu.';

  @override
  String get privacyNoSale => 'Aplikasi ini tidak menjual data pribadi.';

  @override
  String get privacyFutureUpdate =>
      'Kamu dapat menghapus data lokal di perangkat ini dengan menghapus data aplikasi atau mencopot aplikasi; ini terpisah dari menghapus akunmu di server.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Rentetan saat ini';

  @override
  String get bestStreak => 'Rentetan terbaik';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Waktu fokus harian (30 hari)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count j',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours j $minutes mnt';
  }

  @override
  String minutesValue(int count) {
    return '$count mnt';
  }

  @override
  String get customTimeInvalid => 'Masukkan angka antara 1 dan 1440.';

  @override
  String get history => 'Riwayat';

  @override
  String get viewAll => 'Lihat semua';

  @override
  String get delete => 'Hapus';

  @override
  String get deleteAll => 'Hapus semua';

  @override
  String get deleteSessionConfirmTitle => 'Hapus sesi ini?';

  @override
  String get deleteSessionConfirmMessage =>
      'Sesi akan dihapus dari riwayat lokalmu. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get deleteAllConfirmTitle => 'Hapus semua sesi?';

  @override
  String get deleteAllConfirmMessage =>
      'Semua riwayat lokal timer dan fokus akan dihapus. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get sessionDeleted => 'Sesi dihapus';

  @override
  String get allSessionsDeleted => 'Semua sesi dihapus';

  @override
  String get historyEmpty =>
      'Belum ada sesi. Sesi yang selesai dan dihentikan muncul di sini.';

  @override
  String get historyFilterEmpty =>
      'Tidak ada sesi yang cocok dengan filter ini.';

  @override
  String get export => 'Ekspor';

  @override
  String get import => 'Impor';

  @override
  String get exportSuccess => 'Sesi diekspor.';

  @override
  String get exportFailed => 'Ekspor gagal.';

  @override
  String get importConfirmTitle => 'Impor sesi?';

  @override
  String get importConfirmMessage =>
      'Sesi dari file yang dipilih akan ditambahkan ke riwayat lokalmu. Sesi yang sudah ada (berdasarkan id) dilewati.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported sesi diimpor',
      zero: 'Tidak ada sesi baru diimpor',
    );
    return '$_temp0, $skipped dilewati.';
  }

  @override
  String get importFailed => 'Impor gagal.';

  @override
  String get importCancelled => 'Impor dibatalkan.';

  @override
  String get addPreset => 'Tambah preset';

  @override
  String get presetAlreadyExists => 'Preset itu sudah ada.';

  @override
  String get presetRemoved => 'Preset dihapus.';

  @override
  String get undo => 'Urungkan';

  @override
  String get resumeSessionTitle => 'Lanjutkan sesimu?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint menemukan sesi yang belum selesai dan tidak tersimpan terakhir kali.';

  @override
  String get resumeAction => 'Lanjutkan';

  @override
  String get discardAction => 'Buang';

  @override
  String get email => 'Email';

  @override
  String get password => 'Kata sandi';

  @override
  String get signIn => 'Masuk';

  @override
  String get createAccount => 'Buat akun';

  @override
  String get alreadyHaveAccount => 'Sudah punya akun? Masuk';

  @override
  String get needAccount => 'Belum punya akun? Buat sekarang';

  @override
  String signedInAs(String email) {
    return 'Masuk sebagai $email';
  }

  @override
  String get signOut => 'Keluar';

  @override
  String get accountSyncNote =>
      'Mulai sekarang, sesi yang disimpan akan disinkronkan ke akunmu di semua perangkat.';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountConfirmTitle => 'Hapus akunmu?';

  @override
  String get deleteAccountConfirmMessage =>
      'Akunmu dan semua sesi yang tersimpan di server akan dihapus permanen. Riwayat lokal di perangkat ini tidak terpengaruh kecuali kamu juga menghapusnya dari Riwayat. Masukkan kata sandimu untuk konfirmasi.';

  @override
  String get accountDeleted => 'Akun dihapus.';

  @override
  String get notifTimerRunningTitle => 'Timer berjalan';

  @override
  String get notifFocusRunningTitle => 'Sedang fokus';

  @override
  String get notifBreakRunningTitle => 'Sedang istirahat';

  @override
  String get notifRunningBody => 'Ketuk untuk kembali ke Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Blok fokus $cycle dari $total selesai';
  }

  @override
  String get notifBreakStartedBody =>
      'Waktunya istirahat: berdiri, meregang, tarik napas.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Istirahat selesai: blok fokus $cycle dari $total';
  }

  @override
  String get notifFocusStartedBody => 'Telungkupkan ponselmu dan lanjutkan.';

  @override
  String get notifFinishedTitle => 'Sesi selesai';

  @override
  String get notifFinishedBody => 'Kerja bagus! Waktu fokusmu sudah disimpan.';

  @override
  String get reminderTitle => 'Saatnya fokus';

  @override
  String get reminderBody => 'Sesi fokus singkat hari ini menjaga kebiasaanmu.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Target hari ini: $minutes mnt fokus.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Pertahankan rentetan $days harimu!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Notifikasi sesi';

  @override
  String get notificationsSettingSubtitle =>
      'Hitung mundur dan peringatan saat aplikasi di latar belakang';

  @override
  String get exactAlarmsSetting => 'Peringatan tepat waktu';

  @override
  String get exactAlarmsOn => 'Peringatan muncul tepat waktu';

  @override
  String get exactAlarmsOff =>
      'Izinkan agar penghemat baterai tidak menunda peringatan';

  @override
  String get exactAlarmDialogTitle => 'Peringatan tepat waktu';

  @override
  String get exactAlarmDialogBody =>
      'Untuk menghemat baterai, Android bisa menunda peringatan akhir sesi beberapa menit. Izinkan \"Alarm & pengingat\" untuk Stillpoint agar berbunyi tepat waktu.';

  @override
  String get allowAction => 'Izinkan';

  @override
  String get notNowAction => 'Nanti saja';

  @override
  String get flipModeSetting => 'Balik untuk fokus';

  @override
  String get flipModeSettingSubtitle =>
      'Mulai saat ponsel ditelungkupkan, jeda saat diangkat';

  @override
  String get dailyGoalSetting => 'Target harian';

  @override
  String get dailyGoalOff => 'Mati';

  @override
  String get remindersSetting => 'Pengingat harian';

  @override
  String get reminderTimeSetting => 'Waktu pengingat';

  @override
  String get flipToStartTitle => 'Telungkupkan ponselmu';

  @override
  String get flipToStartBody => 'Timer mulai begitu layar menghadap meja.';

  @override
  String get startWithoutFlip => 'Mulai tanpa membalik';

  @override
  String get phonePickedUpTitle => 'Ponsel diangkat';

  @override
  String get phonePickedUpBody =>
      'Fokus dijeda. Telungkupkan lagi ponselmu untuk melanjutkan.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gangguan',
      zero: 'Tanpa gangguan',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done dari $goal mnt';
  }

  @override
  String get goalReached => 'Target tercapai!';

  @override
  String goalRemaining(int minutes) {
    return '$minutes mnt lagi';
  }

  @override
  String focusedTodayValue(int minutes) {
    return '$minutes mnt fokus hari ini';
  }

  @override
  String get setDailyGoal => 'Tetapkan target harian';

  @override
  String get tagLabel => 'Label';

  @override
  String get tagNone => 'Tanpa label';

  @override
  String get tagWork => 'Kerja';

  @override
  String get tagStudy => 'Belajar';

  @override
  String get tagReading => 'Membaca';

  @override
  String get addTag => 'Label baru';

  @override
  String get tagNameHint => 'Nama label';

  @override
  String get tagDuplicate => 'Label itu sudah ada';

  @override
  String get tagInvalid => 'Masukkan 1 sampai 24 karakter';

  @override
  String tagLimitReached(int limit) {
    return 'Versi gratis memiliki hingga $limit label. VIP menghapus batasnya.';
  }

  @override
  String removeTagTitle(String name) {
    return 'Hapus label \"$name\"?';
  }

  @override
  String get removeTagMessage => 'Sesi sebelumnya tetap menyimpan labelnya.';

  @override
  String get removeAction => 'Hapus';

  @override
  String get byTagTitle => 'Per label';

  @override
  String get achievementsTitle => 'Pencapaian';

  @override
  String achievementUnlocked(String name) {
    return 'Pencapaian terbuka: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked dari $total';
  }

  @override
  String get achFirstFocus => 'Fokus pertama';

  @override
  String get achFirstFocusDesc => 'Selesaikan sesi pertamamu';

  @override
  String get achSessions10 => 'Pemanasan';

  @override
  String get achSessions10Desc => 'Selesaikan 10 sesi';

  @override
  String get achSessions50 => 'Konsisten';

  @override
  String get achSessions50Desc => 'Selesaikan 50 sesi';

  @override
  String get achSessions100 => 'Centurion';

  @override
  String get achSessions100Desc => 'Selesaikan 100 sesi';

  @override
  String get achHours1 => 'Jam pertama';

  @override
  String get achHours1Desc => 'Kumpulkan total 1 jam fokus';

  @override
  String get achHours10 => 'Sepuluh jam';

  @override
  String get achHours10Desc => 'Kumpulkan total 10 jam fokus';

  @override
  String get achHours50 => 'Penyelam dalam';

  @override
  String get achHours50Desc => 'Kumpulkan total 50 jam fokus';

  @override
  String get achHours100 => 'Master fokus';

  @override
  String get achHours100Desc => 'Kumpulkan total 100 jam fokus';

  @override
  String get achStreak3 => 'Mulai berirama';

  @override
  String get achStreak3Desc => 'Fokus 3 hari berturut-turut';

  @override
  String get achStreak7 => 'Seminggu penuh';

  @override
  String get achStreak7Desc => 'Fokus 7 hari berturut-turut';

  @override
  String get achStreak30 => 'Tak terhentikan';

  @override
  String get achStreak30Desc => 'Fokus 30 hari berturut-turut';

  @override
  String get achDeepWork => 'Kerja mendalam';

  @override
  String get achDeepWorkDesc => 'Selesaikan satu sesi 60 menit atau lebih';

  @override
  String get achEarlyBird => 'Bangun pagi';

  @override
  String get achEarlyBirdDesc => 'Selesaikan sesi sebelum pukul 9 pagi';

  @override
  String get achNightOwl => 'Burung hantu';

  @override
  String get achNightOwlDesc => 'Selesaikan sesi setelah pukul 22.00';

  @override
  String get achGoalWeek => 'Pemburu target';

  @override
  String get achGoalWeekDesc => 'Capai target harian selama 7 hari';

  @override
  String get shareWeek => 'Bagikan mingguku';

  @override
  String get shareAction => 'Bagikan';

  @override
  String get shareCardTitle => 'Minggu fokusku';

  @override
  String get shareCardFooter => 'Stillpoint · timer Pomodoro & fokus';

  @override
  String shareText(String hours) {
    return 'Minggu fokusku di Stillpoint: $hours. Coba juga:';
  }

  @override
  String get shareFailed => 'Tidak dapat membagikan sekarang';

  @override
  String get forestNight => 'Malam hutan';

  @override
  String get oceanDeep => 'Samudra dalam';

  @override
  String get soundSingingBowl => 'Mangkuk bernyanyi';

  @override
  String get soundWoodBlock => 'Balok kayu';

  @override
  String get vipOnly => 'Tersedia dengan VIP';

  @override
  String get vipBenefitThemes => '3 tema premium';

  @override
  String get vipBenefitSounds => '2 suara selesai tambahan';

  @override
  String get vipBenefitTags => 'Label sesi tanpa batas';

  @override
  String widgetStart(int minutes) {
    return 'Mulai $minutes mnt';
  }

  @override
  String get restorePurchases => 'Pulihkan pembelian';

  @override
  String get vipPendingPayment =>
      'Pembayaran tertunda. VIP terbuka otomatis setelah Google mengonfirmasi.';

  @override
  String get vipNotFound => 'Pembelian VIP tidak ditemukan di akun Google ini.';

  @override
  String upgradeToVipPrice(String price) {
    return 'Buka VIP · $price';
  }

  @override
  String get storeUnavailable => 'Google Play tidak tersedia di perangkat ini.';

  @override
  String get vipUnavailable => 'VIP belum tersedia untuk dibeli.';

  @override
  String get vipOneTime => 'Pembelian sekali. Tanpa langganan.';

  @override
  String get purchaseFailed => 'Pembelian tidak berhasil.';

  @override
  String get modeCountdown => 'Timer';

  @override
  String get modeStopwatch => 'Stopwatch';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Interval';

  @override
  String get modeMulti => 'Multi-timer';

  @override
  String get modeScenario => 'Rutinitas';

  @override
  String get stageTimer => 'Timer';

  @override
  String get stagePrepare => 'Bersiap';

  @override
  String get stageWork => 'Kerja';

  @override
  String get stageRest => 'Istirahat';

  @override
  String get stageLongRest => 'Istirahat panjang';

  @override
  String get stageCooldown => 'Pendinginan';

  @override
  String get stageWarmUp => 'Pemanasan';

  @override
  String get stageLearn => 'Belajar';

  @override
  String get stageReview => 'Mengulang';

  @override
  String get stageSet => 'Set';

  @override
  String get stageInhale => 'Tarik napas';

  @override
  String get stageHold => 'Tahan';

  @override
  String get stageExhale => 'Embuskan';

  @override
  String get stageSettle => 'Tenangkan diri';

  @override
  String get stageMeditate => 'Meditasi';

  @override
  String get stageReturn => 'Kembali';

  @override
  String get stageStretch => 'Peregangan';

  @override
  String get stagePlanDay => 'Rencanakan hari';

  @override
  String get stageRead => 'Membaca';

  @override
  String get stageRound => 'Ronde';

  @override
  String get categoryWork => 'Kerja';

  @override
  String get categoryStudy => 'Belajar';

  @override
  String get categorySport => 'Olahraga';

  @override
  String get categoryCooking => 'Memasak';

  @override
  String get categoryRest => 'Istirahat';

  @override
  String get categorySleep => 'Tidur';

  @override
  String get categoryMeditation => 'Meditasi';

  @override
  String get categoryGames => 'Permainan';

  @override
  String get categoryHome => 'Rumah';

  @override
  String get categoryOther => 'Lainnya';

  @override
  String get statusReady => 'Siap';

  @override
  String get statusRunning => 'Berjalan';

  @override
  String get statusPaused => 'Dijeda';

  @override
  String get statusWaiting => 'Menunggumu';

  @override
  String get statusFinished => 'Selesai';

  @override
  String get reasonCompleted => 'Selesai';

  @override
  String get reasonStopped => 'Dihentikan lebih awal';

  @override
  String get tplPomodoro => 'Pomodoro klasik';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 mnt kerja dengan jeda 5 mnt, lalu jeda 15 mnt';

  @override
  String get tplDeepWork => 'Kerja mendalam';

  @override
  String get tplDeepWorkDesc => '3 × 50 mnt fokus dengan jeda 10 mnt';

  @override
  String get tplStudy => 'Sesi belajar';

  @override
  String get tplStudyDesc => '3 blok belajar 45 mnt dan 15 mnt mengulang';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Pemanasan, 10 ronde 40 dtk kerja / 20 dtk istirahat, pendinginan';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 ronde 20 dtk maksimal / 10 dtk istirahat';

  @override
  String get tplStrength => 'Set kekuatan';

  @override
  String get tplStrengthDesc =>
      '5 set dengan istirahat 90 dtk; menunggumu setelah tiap set';

  @override
  String get tplEggs => 'Telur rebus';

  @override
  String get tplEggsDesc => 'Setengah matang; pengingat satu menit sebelumnya';

  @override
  String get tplTea => 'Teh';

  @override
  String get tplPasta => 'Pasta';

  @override
  String get tplBreathing => 'Napas kotak';

  @override
  String get tplBreathingDesc =>
      'Tarik, tahan, embuskan, tahan — masing-masing 4 dtk, 8 ronde';

  @override
  String get tplMeditation => 'Meditasi';

  @override
  String get tplMeditationDesc => '10 menit dengan awal dan akhir yang lembut';

  @override
  String get tplNap => 'Tidur singkat';

  @override
  String get tplNapDesc => '20 menit agar bangun segar';

  @override
  String get tplSleep => 'Bersantai';

  @override
  String get tplSleepDesc => '30 menit untuk rileks sebelum tidur';

  @override
  String get tplMorning => 'Rutinitas pagi';

  @override
  String get tplMorningDesc => 'Peregangan, rencanakan hari, membaca';

  @override
  String get tplGameRounds => 'Ronde permainan';

  @override
  String get tplGameRoundsDesc => '3 ronde 3 mnt; menunggu di antara ronde';

  @override
  String get tplCleaning => 'Beres-beres cepat';

  @override
  String get tplCleaningDesc => '15 menit bersih-bersih fokus';

  @override
  String timeRemaining(String time) {
    return 'Sisa $time';
  }

  @override
  String elapsedTime(String time) {
    return '$time berlalu';
  }

  @override
  String get resetAction => 'Atur ulang';

  @override
  String get resetTimerTitle => 'Atur ulang timer ini?';

  @override
  String get resetTimerMessage =>
      'Timer kembali ke awal. Waktu yang sudah berjalan disimpan di riwayat.';

  @override
  String get finishAction => 'Selesaikan';

  @override
  String get finishTimerTitle => 'Selesaikan sekarang?';

  @override
  String get finishTimerMessage =>
      'Timer berhenti dan disimpan di riwayat sebagai dihentikan lebih awal.';

  @override
  String get nextAction => 'Berikutnya';

  @override
  String get repeatAction => 'Ulangi';

  @override
  String get lapAction => 'Putaran';

  @override
  String get minusMinute => '−1 mnt';

  @override
  String get plusMinute => '+1 mnt';

  @override
  String get plusFiveMinutes => '+5 mnt';

  @override
  String get skipStage => 'Lewati';

  @override
  String get fullscreen => 'Layar penuh';

  @override
  String get exitFullscreen => 'Keluar dari layar penuh';

  @override
  String get holdToReset => 'Tekan lama untuk mengatur ulang';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Sesi $current dari $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count sesi selesai';
  }

  @override
  String roundOf(int current, int total) {
    return 'Ronde $current dari $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Siklus $current dari $total';
  }

  @override
  String cycleNumber(int current) {
    return 'Siklus $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Berikutnya: $name, $duration';
  }

  @override
  String get overallProgress => 'Kemajuan keseluruhan';

  @override
  String totalLeft(String time) {
    return 'Total sisa $time';
  }

  @override
  String lapNumber(int number) {
    return 'Putaran $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count putaran',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Putaran';

  @override
  String get lapTotal => 'Total';

  @override
  String get lapDiff => 'Selisih';

  @override
  String get lapBest => 'Terbaik';

  @override
  String get lapWorst => 'Terlambat';

  @override
  String get lapAverage => 'Rata-rata';

  @override
  String get noLapsYet => 'Tekan Putaran untuk mencatat waktu antara.';

  @override
  String get sortByNumber => 'Urutkan menurut nomor';

  @override
  String get sortByLapTime => 'Urutkan menurut waktu putaran';

  @override
  String get copyAction => 'Salin';

  @override
  String get copied => 'Disalin';

  @override
  String get renameAction => 'Ganti nama';

  @override
  String get timerNameHint => 'Nama (opsional)';

  @override
  String get save => 'Simpan';

  @override
  String get ok => 'OK';

  @override
  String get timerGone => 'Timer ini sudah tidak berjalan.';

  @override
  String get tooManyTimers =>
      'Terlalu banyak timer. Hapus yang sudah selesai dulu.';

  @override
  String durationSeconds(int count) {
    return '$count dtk';
  }

  @override
  String get unitHours => 'jam';

  @override
  String get unitMinutes => 'mnt';

  @override
  String get unitSeconds => 'dtk';

  @override
  String get increase => 'Tambah';

  @override
  String get decrease => 'Kurangi';

  @override
  String get tapToType => 'Ketuk untuk mengetik durasi';

  @override
  String get enterDuration => 'Masukkan durasi';

  @override
  String get typeDigits => 'Ketik angka';

  @override
  String get keypadHint => 'Angka terisi dari kanan: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Hapus';

  @override
  String get deleteDigit => 'Hapus angka';

  @override
  String timerDoneTitle(String name) {
    return '$name selesai';
  }

  @override
  String get timerDoneBody =>
      'Buka aplikasi untuk mengulang, memperpanjang, atau menutup.';

  @override
  String stageEndedTitle(String name) {
    return '$name: tahap selesai';
  }

  @override
  String get stageWaitingBody => 'Ketuk Berikutnya di aplikasi untuk lanjut.';

  @override
  String get nextStageStarted => 'Tahap berikutnya dimulai';

  @override
  String get packMinimal => 'Minimalis';

  @override
  String get packDigital => 'Digital';

  @override
  String get packSoft => 'Lembut';

  @override
  String get packSport => 'Olahraga';

  @override
  String get eventStart => 'Mulai';

  @override
  String get eventWarning => 'Peringatan sebelum selesai';

  @override
  String get eventLastSeconds => '3 detik terakhir';

  @override
  String get eventFinish => 'Selesai';

  @override
  String get eventWorkStart => 'Kerja dimulai';

  @override
  String get eventRestStart => 'Istirahat dimulai';

  @override
  String get ringThin => 'Tipis';

  @override
  String get ringThick => 'Tebal';

  @override
  String get ringDouble => 'Ganda';

  @override
  String get ringMinimal => 'Minimal';

  @override
  String get ringGlow => 'Bercahaya';

  @override
  String get timersTab => 'Timer';

  @override
  String get activeSessionsAction => 'Timer aktif';

  @override
  String get libraryAction => 'Pustaka';

  @override
  String get historyStatsAction => 'Riwayat & statistik timer';

  @override
  String get timerSettingsAction => 'Pengaturan timer';

  @override
  String get importExportAction => 'Impor / ekspor';

  @override
  String get newTimerAction => 'Timer baru';

  @override
  String get quickPresetsTitle => 'Preset cepat';

  @override
  String get editPresetsAction => 'Edit';

  @override
  String get addPresetAction => 'Tambah preset';

  @override
  String get presetLabelHint => 'Label (opsional)';

  @override
  String get presetLimitReached => 'Kamu bisa menyimpan hingga 30 preset.';

  @override
  String get suggestedTitle => 'Untukmu';

  @override
  String suggestionReason(int count) {
    return 'Dimulai $count kali';
  }

  @override
  String get suggestionsExplain =>
      'Saran hanya berasal dari timer yang kamu mulai di sini dan tetap di perangkat ini.';

  @override
  String get nameLabel => 'Nama';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get repeatLabel => 'Ulangi';

  @override
  String get repeatOnce => 'Sekali';

  @override
  String repeatTimes(int count) {
    return '$count kali';
  }

  @override
  String get repeatForever => 'Sampai dihentikan';

  @override
  String get warningsLabel => 'Peringatkan sebelum selesai';

  @override
  String get customWarning => 'Kustom…';

  @override
  String get setDurationFirst => 'Atur durasi terlebih dahulu.';

  @override
  String get pomodoroWorkLabel => 'Kerja';

  @override
  String get pomodoroShortLabel => 'Jeda singkat';

  @override
  String get pomodoroLongLabel => 'Jeda panjang';

  @override
  String get pomodoroBeforeLongLabel => 'Sesi sebelum jeda panjang';

  @override
  String get pomodoroCyclesLabel => 'Siklus';

  @override
  String get autoStartNextLabel => 'Mulai tahap berikutnya otomatis';

  @override
  String get projectLabel => 'Proyek';

  @override
  String get taskLabel => 'Tugas saat ini';

  @override
  String todayWork(String duration) {
    return 'Hari ini: $duration kerja';
  }

  @override
  String get skipBreakAction => 'Lewati jeda';

  @override
  String get endCycleAction => 'Akhiri siklus';

  @override
  String get workoutsTitle => 'Latihan';

  @override
  String get newWorkoutAction => 'Latihan baru';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahap',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'berulang sampai dihentikan';

  @override
  String get multiEmpty =>
      'Belum ada timer. Tambahkan beberapa agar berjalan berdampingan — masing-masing independen.';

  @override
  String get addTimerAction => 'Tambah timer';

  @override
  String get searchTimersHint => 'Cari timer';

  @override
  String get pauseAllAction => 'Jeda semua';

  @override
  String get colorLabel => 'Warna';

  @override
  String get showAllTimers => 'Kembali ke pengaturan';

  @override
  String get currentTimerTitle => 'Timer saat ini';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer lain berjalan',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Timer aktif';

  @override
  String get noActiveTimers => 'Tidak ada yang berjalan saat ini.';

  @override
  String nextToFinish(String name, String time) {
    return 'Berikutnya selesai: $name dalam $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running berjalan · $paused dijeda';
  }

  @override
  String get sortByEndTime => 'Urutkan menurut waktu selesai';

  @override
  String get groupByCategory => 'Kelompokkan menurut kategori';

  @override
  String get clearFinishedAction => 'Hapus yang selesai';

  @override
  String get libraryTitle => 'Pustaka';

  @override
  String get templatesTitle => 'Templat';

  @override
  String get myProgramsTitle => 'Program saya';

  @override
  String get favoritesTitle => 'Favorit';

  @override
  String get allFilter => 'Semua';

  @override
  String get searchProgramsHint => 'Cari menurut nama';

  @override
  String get newProgramAction => 'Program baru';

  @override
  String get editAction => 'Edit';

  @override
  String get duplicateAction => 'Duplikat';

  @override
  String deleteProgramTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get deleteProgramMessage =>
      'Timer yang sudah berjalan darinya tetap berlanjut.';

  @override
  String get addFavoriteAction => 'Tambah ke favorit';

  @override
  String get removeFavoriteAction => 'Hapus dari favorit';

  @override
  String copyName(String name) {
    return '$name (salinan)';
  }

  @override
  String get emptyLibrary =>
      'Tidak ada yang cocok. Coba pencarian atau kategori lain.';

  @override
  String get saveAsProgramAction => 'Simpan sebagai program';

  @override
  String get programSaved => 'Disimpan ke pustakamu';

  @override
  String get moveAction => 'Ubah kategori';

  @override
  String get editorNewTitle => 'Program baru';

  @override
  String get editorEditTitle => 'Edit program';

  @override
  String get descriptionLabel => 'Deskripsi';

  @override
  String get iconLabel => 'Ikon';

  @override
  String get typeLabel => 'Jenis';

  @override
  String get addBlockAction => 'Tambah blok';

  @override
  String get addStageAction => 'Tambah tahap';

  @override
  String blockTitle(int number) {
    return 'Blok $number';
  }

  @override
  String get blockRepeatLabel => 'Ulangi blok';

  @override
  String get stageNameHint => 'Nama tahap (opsional)';

  @override
  String get programRepeatLabel => 'Ulangi seluruh program';

  @override
  String get autoAdvanceLabel => 'Lanjut otomatis';

  @override
  String get autoAdvanceHint =>
      'Jika mati, program menunggumu di akhir setiap tahap.';

  @override
  String get previewTitle => 'Pratinjau';

  @override
  String totalDurationLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String get nameRequired => 'Beri nama.';

  @override
  String get discardChangesTitle => 'Buang perubahan?';

  @override
  String get removeStageAction => 'Hapus tahap';

  @override
  String get removeBlockAction => 'Hapus blok';

  @override
  String get moveUpAction => 'Pindah ke atas';

  @override
  String get moveDownAction => 'Pindah ke bawah';

  @override
  String get startNowAction => 'Mulai sekarang';

  @override
  String get editorIntro =>
      'Program adalah daftar tahap. Kelompokkan tahap dalam blok untuk mengulangnya, mis. 40 dtk kerja + 20 dtk istirahat × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name selesai';
  }

  @override
  String get howDidItGo => 'Bagaimana hasilnya? (opsional, hanya untukmu)';

  @override
  String get noteHint => 'Tambah catatan';

  @override
  String get closeAction => 'Tutup';

  @override
  String rateValue(int rating) {
    return '$rating dari 5';
  }

  @override
  String get activityTitle => 'Riwayat timer';

  @override
  String get overviewTab => 'Ringkasan';

  @override
  String get historyTab => 'Riwayat';

  @override
  String get totalTimeLabel => 'Total waktu';

  @override
  String get completedLabel => 'Selesai';

  @override
  String get stoppedLabel => 'Dihentikan awal';

  @override
  String get averageLabel => 'Rata-rata';

  @override
  String get longestLabel => 'Terlama';

  @override
  String get byModeTitle => 'Menurut mode';

  @override
  String get byCategoryTitle => 'Menurut kategori';

  @override
  String get dailyTitle => '14 hari';

  @override
  String get weeklyTitle => '8 minggu';

  @override
  String get monthlyTitle => '6 bulan';

  @override
  String get periodCompareTitle => 'Minggu ini vs minggu lalu';

  @override
  String get topProgramsTitle => 'Paling sering';

  @override
  String get noActivityYet =>
      'Belum ada apa-apa. Timer yang selesai dan dihentikan muncul di sini.';

  @override
  String get completedFilter => 'Selesai';

  @override
  String get stoppedFilter => 'Dihentikan';

  @override
  String get newestSort => 'Terbaru';

  @override
  String get longestSort => 'Terlama';

  @override
  String get searchHistoryHint => 'Cari riwayat';

  @override
  String get deleteEntryTitle => 'Hapus entri ini?';

  @override
  String get clearActivityTitle => 'Hapus semua riwayat timer?';

  @override
  String get clearActivityMessage =>
      'Semua entri riwayat timer dihapus dari perangkat ini. Sesi fokus tidak terpengaruh.';

  @override
  String get plannedLabel => 'Rencana';

  @override
  String get actualLabel => 'Aktual';

  @override
  String get startedLabel => 'Mulai';

  @override
  String get endedLabel => 'Selesai';

  @override
  String get resultLabel => 'Hasil';

  @override
  String get stagesLabel => 'Tahap';

  @override
  String get workTimeLabel => 'Waktu kerja';

  @override
  String get exportCsvAction => 'Ekspor CSV';

  @override
  String get ratingLabel => 'Penilaianmu';

  @override
  String get noteLabel => 'Catatan';

  @override
  String changeUp(int percent) {
    return '+$percent% dibanding minggu lalu';
  }

  @override
  String changeDown(int percent) {
    return '−$percent% dibanding minggu lalu';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesi',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri tidak dapat dibaca dan dilewati.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Suara';

  @override
  String get soundPackLabel => 'Set suara';

  @override
  String get volumeLabel => 'Volume';

  @override
  String get previewAction => 'Dengarkan';

  @override
  String get vibrationSection => 'Getar';

  @override
  String get appearanceSection => 'Tampilan';

  @override
  String get ringStyleLabel => 'Bilah progres';

  @override
  String get ringThicknessLabel => 'Ketebalan bilah';

  @override
  String get digitSizeLabel => 'Ukuran angka';

  @override
  String get showHundredthsLabel => 'Seperseratus detik di stopwatch';

  @override
  String get reduceMotionLabel => 'Kurangi gerakan';

  @override
  String get suggestionsSection => 'Saran';

  @override
  String get smartSuggestionsLabel => 'Sarankan timer yang sering kamu pakai';

  @override
  String get clearSuggestionsAction => 'Hapus riwayat saran';

  @override
  String get dataSection => 'Data';

  @override
  String get resetToolkitSettings => 'Atur ulang pengaturan timer';

  @override
  String get resetToolkitMessage =>
      'Suara, preset, dan tampilan kembali ke bawaan. Riwayat dan program tetap ada.';

  @override
  String get deleteActivityAction => 'Hapus riwayat timer';

  @override
  String get soundSystemNote =>
      'Suara mengikuti volume ponsel dan mode senyap / Jangan Ganggu.';

  @override
  String get vipPackNote => 'Set Lembut dan Olahraga termasuk dalam VIP.';

  @override
  String get exportWhatTitle => 'Apa yang diekspor';

  @override
  String get exportEverything => 'Semuanya';

  @override
  String get exportSettingsOnly => 'Pengaturan';

  @override
  String get exportPresetsOnly => 'Preset cepat';

  @override
  String get exportProgramsOnly => 'Program';

  @override
  String get exportHistoryOnly => 'Riwayat';

  @override
  String get exportPeriodLabel => 'Periode riwayat';

  @override
  String get periodAll => 'Sepanjang waktu';

  @override
  String get periodLast30 => '30 hari terakhir';

  @override
  String get periodLast7 => '7 hari terakhir';

  @override
  String get exportSaved => 'Disimpan.';

  @override
  String get importPreviewTitle => 'Impor file ini?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count program',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri riwayat',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Pengaturan timer dan preset (menggantikan yang sekarang)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak valid dan akan dilewati',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Diimpor $added, dilewati $skipped.';
  }

  @override
  String get importInvalidFile =>
      'File ini bukan ekspor timer Stillpoint atau rusak.';

  @override
  String get importAction => 'Impor';

  @override
  String get nothingToImport => 'Tidak ada yang bisa diimpor dari file ini.';

  @override
  String get themeMidnight => 'Tengah malam';

  @override
  String get themeAmoled => 'Hitam AMOLED';

  @override
  String get themeViolet => 'Ungu';

  @override
  String get themeMono => 'Monokrom';

  @override
  String get themeMint => 'Mint';

  @override
  String get moreOptions => 'Opsi lainnya';

  @override
  String get restoreDefaultsAction => 'Pulihkan bawaan';

  @override
  String get themeSystem => 'Ikuti sistem';

  @override
  String get themeSystemHint =>
      'Palet Signal, terang atau gelap mengikuti perangkat';

  @override
  String endsAt(String time) {
    return 'Selesai pukul $time';
  }

  @override
  String get moreActions => 'Lainnya';

  @override
  String get stopAction => 'Berhenti';

  @override
  String get settingsSectionTimer => 'Timer';

  @override
  String get settingsSectionSound => 'Suara & getar';

  @override
  String get settingsSectionNotifications => 'Notifikasi';

  @override
  String get settingsSectionAppearance => 'Tampilan';

  @override
  String get settingsSectionAbout => 'Tentang';

  @override
  String get timerSettingsHint =>
      'Bilah progres, digit, suara per peristiwa, data';

  @override
  String get tapToShowControls => 'Ketuk untuk menampilkan kontrol';

  @override
  String get soundBloom => 'Mekar';

  @override
  String get packSignal => 'Sinyal';

  @override
  String get finishSoundLabel => 'Suara selesai';

  @override
  String get stageSoundsLabel => 'Suara tahap';

  @override
  String get stageSoundsHint => 'Mulai, tahap berikutnya, detik terakhir';

  @override
  String get perEventSoundsLabel => 'Suara per peristiwa';

  @override
  String get strictModeSetting => 'Mode ketat';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Jika ponsel diangkat lebih dari $seconds dtk, sesi gagal dan waktunya tidak dihitung';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Letakkan kembali: $seconds dtk';
  }

  @override
  String get strictGraceBody =>
      'Telungkupkan ponsel lagi, atau sesi ini gagal dan waktu fokusnya hilang.';

  @override
  String get strictGiveUp => 'Menyerah';

  @override
  String get strictFailedTitle => 'Sesi gagal';

  @override
  String get strictFailedBody =>
      'Ponsel terlalu lama di tanganmu. Waktu ini tidak dihitung dalam statistik maupun runtunan.';

  @override
  String get reasonFailed => 'Gagal (mode ketat)';

  @override
  String get ambientSoundLabel => 'Suara fokus';

  @override
  String get ambientSoundHint =>
      'Diputar saat fokus, berhenti saat istirahat. Bercampur dengan musikmu.';

  @override
  String get ambientOff => 'Mati';

  @override
  String get ambientRain => 'Hujan';

  @override
  String get ambientWaves => 'Ombak';

  @override
  String get ambientFireplace => 'Perapian';

  @override
  String get ambientBrownNoise => 'Derau cokelat';

  @override
  String get ambientPinkNoise => 'Derau merah muda';

  @override
  String get yearHeatmapTitle => 'Tahunmu';

  @override
  String get yearHeatmapHint =>
      'Setiap kotak adalah satu hari; makin terang, makin banyak fokus. Hari ungu diselamatkan oleh pelindung runtunan.';

  @override
  String get yearHeatmapLocked =>
      'VIP: setahun fokus dalam sekali lihat, laporan bulanan, dan pelindung runtunan.';

  @override
  String get exportReport => 'Laporan bulanan (CSV)';

  @override
  String get reportFailed => 'Gagal membuat laporan.';

  @override
  String get streakProtected =>
      'Pelindung runtunan menyelamatkan hari yang terlewat';

  @override
  String get vipBenefitStats => 'Peta tahunan dan laporan bulanan';

  @override
  String get vipBenefitAmbient => 'Suara fokus: hujan, ombak, perapian, derau';

  @override
  String get vipBenefitFreeze =>
      'Pelindung runtunan: satu hari terlewat per minggu dimaafkan';

  @override
  String flipStartingIn(int seconds) {
    return 'Mulai dalam $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Diangkat: $count';
  }

  @override
  String pickupsSummary(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ponsel diangkat $countString kali',
      zero: 'Ponsel tidak pernah diangkat',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Mode ketat';

  @override
  String get restartSession => 'Mulai lagi';

  @override
  String get flipIntroTitle1 => 'Telungkupkan ponsel';

  @override
  String get flipIntroBody1 =>
      'Timer hanya berjalan saat layar menghadap meja. Coba sekarang.';

  @override
  String get flipIntroSensorWaiting => 'Menunggu ponsel ditelungkupkan…';

  @override
  String get flipIntroSensorOk => 'Sensor berfungsi — ponsel tertelungkup';

  @override
  String get flipIntroNoSensor =>
      'Sensor tidak merespons (casing buku bisa menutupinya). Anda tetap bisa memulai sesi secara manual.';

  @override
  String get flipIntroTitle2 => 'Diangkat, fokus dijeda';

  @override
  String get flipIntroBody2 =>
      'Setiap kali diangkat, timer dijeda dan dihitung. Telungkupkan lagi dan timer berlanjut.';

  @override
  String get flipIntroTitle3 => 'Apa yang dihitung';

  @override
  String get flipIntroBody3 =>
      'Hanya waktu tertelungkup yang masuk ke statistik dan rangkaian. Istirahat tidak perlu dibalik. Di mode ketat Anda punya 10 detik untuk menaruh kembali ponsel, atau sesi gagal.';

  @override
  String get flipIntroDone => 'Mengerti';

  @override
  String get flipIntroSkip => 'Lewati';

  @override
  String get flipIntroSetting => 'Cara kerja membalik ponsel';

  @override
  String get flipIntroSettingSubtitle => 'Tur singkat dengan tes sensor';

  @override
  String get breakNoFlip => 'Istirahatlah — ponsel boleh dipakai';
}
