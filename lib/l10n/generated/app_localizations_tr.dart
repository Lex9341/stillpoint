// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Ana sayfa';

  @override
  String get focus => 'Odak';

  @override
  String get stats => 'İstatistik';

  @override
  String get statsLoadFailed => 'İstatistikler yüklenemedi.';

  @override
  String get account => 'Hesap';

  @override
  String get themes => 'Temalar';

  @override
  String get settings => 'Ayarlar';

  @override
  String get start => 'Başlat';

  @override
  String get pause => 'Duraklat';

  @override
  String get resume => 'Devam et';

  @override
  String get clear => 'Durdur ve kaydet';

  @override
  String get done => 'Tamam';

  @override
  String get today => 'Bugün';

  @override
  String get week => 'Son 7 gün';

  @override
  String get month => 'Ay';

  @override
  String get allTime => 'Tüm zamanlar';

  @override
  String get recentSessions => 'Son oturumlar';

  @override
  String get latestSessions => 'En yeni oturumlar';

  @override
  String get partial => 'Kısmi';

  @override
  String get finished => 'Tamamlandı';

  @override
  String get completed => 'Tamamlandı';

  @override
  String get freePlan => 'Ücretsiz plan';

  @override
  String get free => 'ÜCRETSİZ';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Ses';

  @override
  String get testSound => 'Sesi dene';

  @override
  String get soundSoftBell => 'Yumuşak zil';

  @override
  String get soundDigitalPing => 'Dijital ping';

  @override
  String get soundCalmChime => 'Sakin çan';

  @override
  String get soundSilent => 'Sessiz';

  @override
  String get vibration => 'Titreşim';

  @override
  String get keepScreenAwake => 'Ekranı açık tut';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get language => 'Dil';

  @override
  String get systemDefault => 'Sistem varsayılanı';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Zamanlayıcı';

  @override
  String get breakLabel => 'Mola';

  @override
  String get cycles => 'Döngüler';

  @override
  String get chooseTimeDescription => 'Bir süre seç ve tüm dikkatini ona ver.';

  @override
  String get custom => 'Özel';

  @override
  String get customTime => 'Özel süre';

  @override
  String get minutesInput => 'Dakika';

  @override
  String get cancel => 'İptal';

  @override
  String get set => 'Ayarla';

  @override
  String get completedTimeEmpty => 'Tamamladığın süre burada görünecek.';

  @override
  String get focusDescription =>
      'Pomodoro döngüleri: odak süresinin ardından kısa bir mola.';

  @override
  String get sessionPlan => 'Oturum planı';

  @override
  String cycleProgress(int current, int total) {
    return 'Döngü $current/$total';
  }

  @override
  String get sessionComplete => 'Oturum tamamlandı';

  @override
  String get focusComplete => 'Odak tamamlandı';

  @override
  String get statsDescription =>
      'Zaman nasıl geçtiyse öyle. Ne fazla, ne eksik.';

  @override
  String get bestDay => 'En iyi gün';

  @override
  String bestDayWithDate(String date) {
    return 'En iyi gün · $date';
  }

  @override
  String get averagePerActiveDay => 'Aktif gün başına ortalama';

  @override
  String get sessions => 'Oturumlar';

  @override
  String get partialSessions => 'Kısmi oturumlar';

  @override
  String get noSessionsYet => 'Henüz oturum yok.';

  @override
  String get flipFocusUser => 'Stillpoint kullanıcısı';

  @override
  String get personalize => 'Kişiselleştir';

  @override
  String get darkGrey => 'Koyu gri';

  @override
  String get softLight => 'Yumuşak ışık';

  @override
  String get cleanGrey => 'Sade gri';

  @override
  String get amberGold => 'Kehribar altın';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'VIP\'in kilidini aç';

  @override
  String get vipUnlocked => 'VIP açıldı';

  @override
  String get vipDescriptionReal =>
      'Tek seferlik satın alma. Ayrıntılı istatistikleri, odak seslerini, seri korumasını, premium temaları, ek sesleri ve sınırsız etiketleri açar.';

  @override
  String get vipUnlockedDescription =>
      'Yıl haritası ve rapor İstatistikler\'de, odak sesleri Ayarlar → Ses\'te, temalar Kişiselleştir → Temalar\'da. Seri koruması kendiliğinden çalışır.';

  @override
  String get signInToUpgrade => 'VIP satın almak için önce hesabına giriş yap.';

  @override
  String get purchasePending => 'Satın alma tamamlanıyor...';

  @override
  String get localDataOnly => 'Yalnızca yerel veriler';

  @override
  String get privacyIntro =>
      'Bu politika, Stillpoint\'un mevcut sürümde verileri nasıl işlediğini açıklar.';

  @override
  String get privacyAccountsOptional =>
      'Hesap oluşturmak isteğe bağlıdır. Stillpoint hesap olmadan da tamamen çevrimdışı çalışır.';

  @override
  String get privacyLocalStorage =>
      'Zamanlayıcı ve odak oturumları, istatistikler, tema, dil ve ayarlar, hesabın olsa da olmasa da her zaman önce cihazda kalır.';

  @override
  String get privacyDataStoredOnServer =>
      'Hesap oluşturursan sunucu e-posta adresini, karmalanmış bir parolayı (asla düz metin parolayı değil), etiketleriyle birlikte zamanlayıcı ve odak oturum geçmişini ve yalnızca VIP satın alırsan satın alma jetonunu, ürün kimliğini ve erişim durumunu saklar.';

  @override
  String get privacyBackendSync =>
      'Giriş yaptığında oturumlar sunucumuzla eşitlenir; böylece geçmişin başka bir cihazda da kullanılabilir. Bu yalnızca açıkça hesap oluşturduktan veya giriş yaptıktan sonra olur.';

  @override
  String get privacyAccountDeletion =>
      'Hesabını ve sunucudaki tüm verilerini istediğin zaman Hesap -> Hesabı sil bölümünden kalıcı olarak silebilirsin.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint, Google Play üzerinden isteğe bağlı tek bir satın alma (ömür boyu VIP) sunar. Ödemeyi doğrudan Google Play işler; Stillpoint kart bilgilerini asla görmez. VIP açılmadan önce satın alma Google Play sunucularıyla doğrulanır. Abonelik yoktur.';

  @override
  String get privacyNoAnalytics =>
      'Uygulamada analiz veya çökme raporlama yoktur.';

  @override
  String get privacyLocalDeviceApis =>
      'Ses, titreşim, ekranı açık tutma, bildirimler, ana ekran widget\'ı ve hareket sensörü (çevirme modu için) yerel cihaz API\'lerini kullanır. Hareket verileri yalnızca çevirme modundaki bir oturum sırasında okunur (Android\'de ekran kapalıyken de, her zaman bildirim gösteren bir arka plan hizmetiyle), cihazda işlenir ve asla saklanmaz ya da gönderilmez.';

  @override
  String get privacyFutureFeatures =>
      'Bir gün analiz veya çökme raporlama eklenirse, bu politika önce güncellenir.';

  @override
  String get privacyNoSale => 'Uygulama kişisel verileri satmaz.';

  @override
  String get privacyFutureUpdate =>
      'Bu cihazdaki yerel verileri uygulama verilerini temizleyerek veya uygulamayı kaldırarak silebilirsin; bu, sunucudaki hesabını silmekten ayrıdır.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
      one: '1 dk',
      zero: '0 dk',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Mevcut seri';

  @override
  String get bestStreak => 'En iyi seri';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
      zero: '0 gün',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Günlük odak süresi (30 gün)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa',
      one: '1 sa',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String minutesValue(int count) {
    return '$count dk';
  }

  @override
  String get customTimeInvalid => '1 ile 1440 arasında bir sayı gir.';

  @override
  String get history => 'Geçmiş';

  @override
  String get viewAll => 'Tümünü gör';

  @override
  String get delete => 'Sil';

  @override
  String get deleteAll => 'Tümünü sil';

  @override
  String get deleteSessionConfirmTitle => 'Bu oturum silinsin mi?';

  @override
  String get deleteSessionConfirmMessage =>
      'Oturum yerel geçmişinden kaldırılır. Bu işlem geri alınamaz.';

  @override
  String get deleteAllConfirmTitle => 'Tüm oturumlar silinsin mi?';

  @override
  String get deleteAllConfirmMessage =>
      'Tüm yerel zamanlayıcı ve odak geçmişi kaldırılır. Bu işlem geri alınamaz.';

  @override
  String get sessionDeleted => 'Oturum silindi';

  @override
  String get allSessionsDeleted => 'Tüm oturumlar silindi';

  @override
  String get historyEmpty =>
      'Henüz oturum yok. Tamamlanan ve durdurulan oturumlar burada görünür.';

  @override
  String get historyFilterEmpty => 'Bu filtrelere uyan oturum yok.';

  @override
  String get export => 'Dışa aktar';

  @override
  String get import => 'İçe aktar';

  @override
  String get exportSuccess => 'Oturumlar dışa aktarıldı.';

  @override
  String get exportFailed => 'Dışa aktarma başarısız.';

  @override
  String get importConfirmTitle => 'Oturumlar içe aktarılsın mı?';

  @override
  String get importConfirmMessage =>
      'Seçilen dosyadaki oturumlar yerel geçmişine eklenir. Zaten var olan oturumlar (kimliğe göre) atlanır.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported oturum içe aktarıldı',
      one: '1 oturum içe aktarıldı',
      zero: 'Yeni oturum içe aktarılmadı',
    );
    return '$_temp0, $skipped atlandı.';
  }

  @override
  String get importFailed => 'İçe aktarma başarısız.';

  @override
  String get importCancelled => 'İçe aktarma iptal edildi.';

  @override
  String get addPreset => 'Hazır ayar ekle';

  @override
  String get presetAlreadyExists => 'Bu hazır ayar zaten var.';

  @override
  String get presetRemoved => 'Hazır ayar kaldırıldı.';

  @override
  String get undo => 'Geri al';

  @override
  String get resumeSessionTitle => 'Oturuma devam edilsin mi?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint geçen sefer kaydedilmemiş, yarım kalmış bir oturum buldu.';

  @override
  String get resumeAction => 'Devam et';

  @override
  String get discardAction => 'Vazgeç';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Parola';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get createAccount => 'Hesap oluştur';

  @override
  String get alreadyHaveAccount => 'Hesabın var mı? Giriş yap';

  @override
  String get needAccount => 'Hesabın yok mu? Oluştur';

  @override
  String signedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get accountSyncNote =>
      'Bundan sonra kaydedilen oturumlar tüm cihazlarında hesabınla eşitlenir.';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountConfirmTitle => 'Hesabın silinsin mi?';

  @override
  String get deleteAccountConfirmMessage =>
      'Bu işlem hesabını ve sunucuda saklanan tüm oturumları kalıcı olarak siler. Geçmiş bölümünden ayrıca temizlemedikçe bu cihazdaki yerel geçmiş etkilenmez. Onaylamak için parolanı gir.';

  @override
  String get accountDeleted => 'Hesap silindi.';

  @override
  String get notifTimerRunningTitle => 'Zamanlayıcı çalışıyor';

  @override
  String get notifFocusRunningTitle => 'Odak sürüyor';

  @override
  String get notifBreakRunningTitle => 'Mola sürüyor';

  @override
  String get notifRunningBody => 'Stillpoint\'a dönmek için dokun';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Odak bloğu $cycle/$total tamamlandı';
  }

  @override
  String get notifBreakStartedBody => 'Mola zamanı: kalk, esne, nefes al.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Mola bitti: odak bloğu $cycle/$total';
  }

  @override
  String get notifFocusStartedBody =>
      'Telefonu ekranı aşağı bakacak şekilde çevir ve devam et.';

  @override
  String get notifFinishedTitle => 'Oturum tamamlandı';

  @override
  String get notifFinishedBody => 'Harika iş! Odak süren kaydedildi.';

  @override
  String get reminderTitle => 'Odaklanma zamanı';

  @override
  String get reminderBody =>
      'Bugün kısa bir odak oturumu alışkanlığını sürdürür.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Bugünkü hedef: $minutes dk odak.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days günlük serini sürdür!',
      one: '1 günlük serini sürdür!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Oturum bildirimleri';

  @override
  String get notificationsSettingSubtitle =>
      'Uygulama arka plandayken geri sayım ve uyarılar';

  @override
  String get exactAlarmsSetting => 'Tam zamanında uyarılar';

  @override
  String get exactAlarmsOn => 'Uyarılar tam zamanında gelir';

  @override
  String get exactAlarmsOff =>
      'Pil tasarrufu uyarıları geciktirmesin diye izin ver';

  @override
  String get exactAlarmDialogTitle => 'Uyarılar tam zamanında';

  @override
  String get exactAlarmDialogBody =>
      'Android pil tasarrufu için oturum sonu uyarısını birkaç dakika geciktirebilir. Zamanında çalması için Stillpoint\'a \"Alarmlar ve hatırlatıcılar\" izni ver.';

  @override
  String get allowAction => 'İzin ver';

  @override
  String get notNowAction => 'Şimdi değil';

  @override
  String get flipModeSetting => 'Çevir ve odaklan';

  @override
  String get flipModeSettingSubtitle =>
      'Telefon ekranı aşağı bakınca başlar, kaldırınca duraklar';

  @override
  String get dailyGoalSetting => 'Günlük hedef';

  @override
  String get dailyGoalOff => 'Kapalı';

  @override
  String get remindersSetting => 'Günlük hatırlatıcı';

  @override
  String get reminderTimeSetting => 'Hatırlatma saati';

  @override
  String get flipToStartTitle => 'Telefonu ekranı aşağı bakacak şekilde çevir';

  @override
  String get flipToStartBody => 'Ekran masaya döndüğü anda zamanlayıcı başlar.';

  @override
  String get startWithoutFlip => 'Çevirmeden başlat';

  @override
  String get phonePickedUpTitle => 'Telefon kaldırıldı';

  @override
  String get phonePickedUpBody =>
      'Odak duraklatıldı. Devam etmek için telefonu tekrar ters çevir.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kesinti',
      one: '1 kesinti',
      zero: 'Kesinti yok',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done/$goal dk';
  }

  @override
  String get goalReached => 'Hedefe ulaşıldı!';

  @override
  String goalRemaining(int minutes) {
    return '$minutes dk kaldı';
  }

  @override
  String focusedTodayValue(int minutes) {
    return 'Bugün $minutes dk odak';
  }

  @override
  String get setDailyGoal => 'Günlük hedef belirle';

  @override
  String get tagLabel => 'Etiket';

  @override
  String get tagNone => 'Etiketsiz';

  @override
  String get tagWork => 'İş';

  @override
  String get tagStudy => 'Ders';

  @override
  String get tagReading => 'Okuma';

  @override
  String get addTag => 'Yeni etiket';

  @override
  String get tagNameHint => 'Etiket adı';

  @override
  String get tagDuplicate => 'Bu etiket zaten var';

  @override
  String get tagInvalid => '1 ile 24 karakter arasında gir';

  @override
  String tagLimitReached(int limit) {
    return 'Ücretsiz sürümde en fazla $limit etiket olabilir. VIP sınırı kaldırır.';
  }

  @override
  String removeTagTitle(String name) {
    return '\"$name\" etiketi kaldırılsın mı?';
  }

  @override
  String get removeTagMessage => 'Önceki oturumlar etiketlerini korur.';

  @override
  String get removeAction => 'Kaldır';

  @override
  String get byTagTitle => 'Etikete göre';

  @override
  String get achievementsTitle => 'Başarımlar';

  @override
  String achievementUnlocked(String name) {
    return 'Başarım açıldı: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked/$total';
  }

  @override
  String get achFirstFocus => 'İlk odak';

  @override
  String get achFirstFocusDesc => 'İlk oturumunu tamamla';

  @override
  String get achSessions10 => 'Isınma turu';

  @override
  String get achSessions10Desc => '10 oturum tamamla';

  @override
  String get achSessions50 => 'İstikrar';

  @override
  String get achSessions50Desc => '50 oturum tamamla';

  @override
  String get achSessions100 => 'Yüzbaşı';

  @override
  String get achSessions100Desc => '100 oturum tamamla';

  @override
  String get achHours1 => 'İlk saat';

  @override
  String get achHours1Desc => 'Toplam 1 saat odaklan';

  @override
  String get achHours10 => 'On saat';

  @override
  String get achHours10Desc => 'Toplam 10 saat odaklan';

  @override
  String get achHours50 => 'Derin dalış';

  @override
  String get achHours50Desc => 'Toplam 50 saat odaklan';

  @override
  String get achHours100 => 'Odak ustası';

  @override
  String get achHours100Desc => 'Toplam 100 saat odaklan';

  @override
  String get achStreak3 => 'Ritimde';

  @override
  String get achStreak3Desc => '3 gün üst üste odaklan';

  @override
  String get achStreak7 => 'Tam hafta';

  @override
  String get achStreak7Desc => '7 gün üst üste odaklan';

  @override
  String get achStreak30 => 'Durdurulamaz';

  @override
  String get achStreak30Desc => '30 gün üst üste odaklan';

  @override
  String get achDeepWork => 'Derin çalışma';

  @override
  String get achDeepWorkDesc =>
      'Tek seferde 60 dakika veya daha uzun bir oturum tamamla';

  @override
  String get achEarlyBird => 'Erkenci kuş';

  @override
  String get achEarlyBirdDesc => 'Saat 9\'dan önce bir oturum tamamla';

  @override
  String get achNightOwl => 'Gece kuşu';

  @override
  String get achNightOwlDesc => 'Saat 22\'den sonra bir oturum tamamla';

  @override
  String get achGoalWeek => 'Hedef avcısı';

  @override
  String get achGoalWeekDesc => 'Günlük hedefine 7 gün ulaş';

  @override
  String get shareWeek => 'Haftamı paylaş';

  @override
  String get shareAction => 'Paylaş';

  @override
  String get shareCardTitle => 'Odak haftam';

  @override
  String get shareCardFooter => 'Stillpoint · Pomodoro ve odak zamanlayıcısı';

  @override
  String shareText(String hours) {
    return 'Stillpoint\'ta odak haftam: $hours. Sen de dene:';
  }

  @override
  String get shareFailed => 'Şu anda paylaşılamadı';

  @override
  String get forestNight => 'Orman gecesi';

  @override
  String get oceanDeep => 'Derin okyanus';

  @override
  String get soundSingingBowl => 'Tibet çanağı';

  @override
  String get soundWoodBlock => 'Tahta blok';

  @override
  String get vipOnly => 'VIP ile kullanılabilir';

  @override
  String get vipBenefitThemes => '3 premium tema';

  @override
  String get vipBenefitSounds => '2 ek bitiş sesi';

  @override
  String get vipBenefitTags => 'Sınırsız oturum etiketi';

  @override
  String widgetStart(int minutes) {
    return '$minutes dk başlat';
  }

  @override
  String get restorePurchases => 'Satın alımları geri yükle';

  @override
  String get vipPendingPayment =>
      'Ödeme bekleniyor. Google onaylayınca VIP otomatik açılır.';

  @override
  String get vipNotFound => 'Bu Google hesabında VIP satın alımı bulunamadı.';

  @override
  String upgradeToVipPrice(String price) {
    return 'VIP\'i aç · $price';
  }

  @override
  String get storeUnavailable => 'Bu cihazda Google Play kullanılamıyor.';

  @override
  String get vipUnavailable => 'VIP henüz satın alınamıyor.';

  @override
  String get vipOneTime => 'Tek seferlik satın alma. Abonelik yok.';

  @override
  String get purchaseFailed => 'Satın alma tamamlanamadı.';

  @override
  String get modeCountdown => 'Zamanlayıcı';

  @override
  String get modeStopwatch => 'Kronometre';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Aralıklar';

  @override
  String get modeMulti => 'Çoklu zamanlayıcı';

  @override
  String get modeScenario => 'Rutin';

  @override
  String get stageTimer => 'Zamanlayıcı';

  @override
  String get stagePrepare => 'Hazırlan';

  @override
  String get stageWork => 'Çalışma';

  @override
  String get stageRest => 'Dinlenme';

  @override
  String get stageLongRest => 'Uzun mola';

  @override
  String get stageCooldown => 'Soğuma';

  @override
  String get stageWarmUp => 'Isınma';

  @override
  String get stageLearn => 'Öğren';

  @override
  String get stageReview => 'Tekrar';

  @override
  String get stageSet => 'Set';

  @override
  String get stageInhale => 'Nefes al';

  @override
  String get stageHold => 'Tut';

  @override
  String get stageExhale => 'Nefes ver';

  @override
  String get stageSettle => 'Yerleş';

  @override
  String get stageMeditate => 'Meditasyon';

  @override
  String get stageReturn => 'Geri dön';

  @override
  String get stageStretch => 'Esneme';

  @override
  String get stagePlanDay => 'Günü planla';

  @override
  String get stageRead => 'Oku';

  @override
  String get stageRound => 'Tur';

  @override
  String get categoryWork => 'İş';

  @override
  String get categoryStudy => 'Ders';

  @override
  String get categorySport => 'Spor';

  @override
  String get categoryCooking => 'Mutfak';

  @override
  String get categoryRest => 'Dinlenme';

  @override
  String get categorySleep => 'Uyku';

  @override
  String get categoryMeditation => 'Meditasyon';

  @override
  String get categoryGames => 'Oyunlar';

  @override
  String get categoryHome => 'Ev';

  @override
  String get categoryOther => 'Diğer';

  @override
  String get statusReady => 'Hazır';

  @override
  String get statusRunning => 'Çalışıyor';

  @override
  String get statusPaused => 'Duraklatıldı';

  @override
  String get statusWaiting => 'Seni bekliyor';

  @override
  String get statusFinished => 'Bitti';

  @override
  String get reasonCompleted => 'Tamamlandı';

  @override
  String get reasonStopped => 'Erken durduruldu';

  @override
  String get tplPomodoro => 'Klasik Pomodoro';

  @override
  String get tplPomodoroDesc =>
      '5 dk molalarla 4 × 25 dk çalışma, ardından 15 dk mola';

  @override
  String get tplDeepWork => 'Derin çalışma';

  @override
  String get tplDeepWorkDesc => '10 dk molalarla 3 × 50 dk odak';

  @override
  String get tplStudy => 'Ders oturumu';

  @override
  String get tplStudyDesc => '3 × 45 dk öğrenme ve 15 dk tekrar';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Isınma, 10 tur 40 sn çalışma / 20 sn dinlenme, soğuma';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 tur 20 sn tam güç / 10 sn dinlenme';

  @override
  String get tplStrength => 'Kuvvet setleri';

  @override
  String get tplStrengthDesc =>
      '90 sn dinlenmeli 5 set; her setten sonra seni bekler';

  @override
  String get tplEggs => 'Haşlanmış yumurta';

  @override
  String get tplEggsDesc => 'Kayısı kıvamı; bir dakika önce hatırlatma';

  @override
  String get tplTea => 'Çay';

  @override
  String get tplPasta => 'Makarna';

  @override
  String get tplBreathing => 'Kutu nefesi';

  @override
  String get tplBreathingDesc => 'Al, tut, ver, tut — her biri 4 sn, 8 tur';

  @override
  String get tplMeditation => 'Meditasyon';

  @override
  String get tplMeditationDesc => 'Yumuşak başlangıç ve bitişli 10 dakika';

  @override
  String get tplNap => 'Kısa şekerleme';

  @override
  String get tplNapDesc => 'Dinç uyanmak için 20 dakika';

  @override
  String get tplSleep => 'Gevşeme';

  @override
  String get tplSleepDesc => 'Uyumadan önce rahatlamak için 30 dakika';

  @override
  String get tplMorning => 'Sabah rutini';

  @override
  String get tplMorningDesc => 'Esneme, günü planlama, okuma';

  @override
  String get tplGameRounds => 'Oyun turları';

  @override
  String get tplGameRoundsDesc => '3 dk\'lık 3 tur; turlar arasında bekler';

  @override
  String get tplCleaning => 'Hızlı toparlama';

  @override
  String get tplCleaningDesc => '15 dakika odaklı temizlik';

  @override
  String timeRemaining(String time) {
    return '$time kaldı';
  }

  @override
  String elapsedTime(String time) {
    return '$time geçti';
  }

  @override
  String get resetAction => 'Sıfırla';

  @override
  String get resetTimerTitle => 'Bu zamanlayıcı sıfırlansın mı?';

  @override
  String get resetTimerMessage =>
      'Başa döner. Şimdiye kadar geçen süre geçmişe kaydedilir.';

  @override
  String get finishAction => 'Bitir';

  @override
  String get finishTimerTitle => 'Şimdi bitirilsin mi?';

  @override
  String get finishTimerMessage =>
      'Zamanlayıcı durur ve geçmişe erken durdurulmuş olarak kaydedilir.';

  @override
  String get nextAction => 'Sonraki';

  @override
  String get repeatAction => 'Tekrarla';

  @override
  String get lapAction => 'Tur';

  @override
  String get minusMinute => '−1 dk';

  @override
  String get plusMinute => '+1 dk';

  @override
  String get plusFiveMinutes => '+5 dk';

  @override
  String get skipStage => 'Atla';

  @override
  String get fullscreen => 'Tam ekran';

  @override
  String get exitFullscreen => 'Tam ekrandan çık';

  @override
  String get holdToReset => 'Sıfırlamak için basılı tut';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Oturum $current/$total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count oturum tamamlandı';
  }

  @override
  String roundOf(int current, int total) {
    return 'Tur $current/$total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Döngü $current/$total';
  }

  @override
  String cycleNumber(int current) {
    return 'Döngü $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Sıradaki: $name, $duration';
  }

  @override
  String get overallProgress => 'Genel ilerleme';

  @override
  String totalLeft(String time) {
    return 'Toplam $time kaldı';
  }

  @override
  String lapNumber(int number) {
    return 'Tur $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tur',
      one: '1 tur',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Tur';

  @override
  String get lapTotal => 'Toplam';

  @override
  String get lapDiff => 'Fark';

  @override
  String get lapBest => 'En iyi';

  @override
  String get lapWorst => 'En yavaş';

  @override
  String get lapAverage => 'Ortalama';

  @override
  String get noLapsYet => 'Ara süreleri kaydetmek için Tur\'a dokun.';

  @override
  String get sortByNumber => 'Numaraya göre sırala';

  @override
  String get sortByLapTime => 'Tur süresine göre sırala';

  @override
  String get copyAction => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get renameAction => 'Yeniden adlandır';

  @override
  String get timerNameHint => 'Ad (isteğe bağlı)';

  @override
  String get save => 'Kaydet';

  @override
  String get ok => 'Tamam';

  @override
  String get timerGone => 'Bu zamanlayıcı artık çalışmıyor.';

  @override
  String get tooManyTimers => 'Çok fazla zamanlayıcı. Önce bitenleri kaldır.';

  @override
  String durationSeconds(int count) {
    return '$count sn';
  }

  @override
  String get unitHours => 'saat';

  @override
  String get unitMinutes => 'dk';

  @override
  String get unitSeconds => 'sn';

  @override
  String get increase => 'Artır';

  @override
  String get decrease => 'Azalt';

  @override
  String get tapToType => 'Süre yazmak için dokun';

  @override
  String get enterDuration => 'Süreyi gir';

  @override
  String get typeDigits => 'Rakam yaz';

  @override
  String get keypadHint => 'Rakamlar sağdan dolar: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Temizle';

  @override
  String get deleteDigit => 'Rakamı sil';

  @override
  String timerDoneTitle(String name) {
    return '$name bitti';
  }

  @override
  String get timerDoneBody =>
      'Tekrarlamak, uzatmak veya kapatmak için uygulamayı aç.';

  @override
  String stageEndedTitle(String name) {
    return '$name: bölüm bitti';
  }

  @override
  String get stageWaitingBody =>
      'Devam etmek için uygulamada Sonraki\'ye dokun.';

  @override
  String get nextStageStarted => 'Sonraki bölüm başladı';

  @override
  String get packMinimal => 'Minimal';

  @override
  String get packDigital => 'Dijital';

  @override
  String get packSoft => 'Yumuşak';

  @override
  String get packSport => 'Spor';

  @override
  String get eventStart => 'Başlangıç';

  @override
  String get eventWarning => 'Bitiş öncesi uyarı';

  @override
  String get eventLastSeconds => 'Son 3 saniye';

  @override
  String get eventFinish => 'Bitiş';

  @override
  String get eventWorkStart => 'Çalışma başlıyor';

  @override
  String get eventRestStart => 'Dinlenme başlıyor';

  @override
  String get ringThin => 'İnce';

  @override
  String get ringThick => 'Kalın';

  @override
  String get ringDouble => 'Çift';

  @override
  String get ringMinimal => 'Minimal';

  @override
  String get ringGlow => 'Parıltı';

  @override
  String get timersTab => 'Zamanlayıcılar';

  @override
  String get activeSessionsAction => 'Etkin zamanlayıcılar';

  @override
  String get libraryAction => 'Kitaplık';

  @override
  String get historyStatsAction => 'Zamanlayıcı geçmişi ve istatistikler';

  @override
  String get timerSettingsAction => 'Zamanlayıcı ayarları';

  @override
  String get importExportAction => 'İçe / dışa aktar';

  @override
  String get newTimerAction => 'Yeni zamanlayıcı';

  @override
  String get quickPresetsTitle => 'Hızlı ön ayarlar';

  @override
  String get editPresetsAction => 'Düzenle';

  @override
  String get addPresetAction => 'Ön ayar ekle';

  @override
  String get presetLabelHint => 'Etiket (isteğe bağlı)';

  @override
  String get presetLimitReached => 'En fazla 30 ön ayar tutabilirsin.';

  @override
  String get suggestedTitle => 'Senin için';

  @override
  String suggestionReason(int count) {
    return '$count kez başlatıldı';
  }

  @override
  String get suggestionsExplain =>
      'Öneriler yalnızca burada başlattığın zamanlayıcılardan gelir ve bu cihazda kalır.';

  @override
  String get nameLabel => 'Ad';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get repeatLabel => 'Tekrar';

  @override
  String get repeatOnce => 'Bir kez';

  @override
  String repeatTimes(int count) {
    return '$count kez';
  }

  @override
  String get repeatForever => 'Durdurana kadar';

  @override
  String get warningsLabel => 'Bitişten önce uyar';

  @override
  String get customWarning => 'Özel…';

  @override
  String get setDurationFirst => 'Önce bir süre ayarla.';

  @override
  String get pomodoroWorkLabel => 'Çalışma';

  @override
  String get pomodoroShortLabel => 'Kısa mola';

  @override
  String get pomodoroLongLabel => 'Uzun mola';

  @override
  String get pomodoroBeforeLongLabel => 'Uzun moladan önceki oturumlar';

  @override
  String get pomodoroCyclesLabel => 'Döngüler';

  @override
  String get autoStartNextLabel => 'Sonraki bölümü otomatik başlat';

  @override
  String get projectLabel => 'Proje';

  @override
  String get taskLabel => 'Mevcut görev';

  @override
  String todayWork(String duration) {
    return 'Bugün: $duration çalışma';
  }

  @override
  String get skipBreakAction => 'Molayı atla';

  @override
  String get endCycleAction => 'Döngüyü bitir';

  @override
  String get workoutsTitle => 'Antrenmanlar';

  @override
  String get newWorkoutAction => 'Yeni antrenman';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bölüm',
      one: '1 bölüm',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'durdurana kadar tekrarlar';

  @override
  String get multiEmpty =>
      'Henüz zamanlayıcı yok. Yan yana çalıştırmak için birkaç tane ekle — her biri bağımsızdır.';

  @override
  String get addTimerAction => 'Zamanlayıcı ekle';

  @override
  String get searchTimersHint => 'Zamanlayıcı ara';

  @override
  String get pauseAllAction => 'Tümünü duraklat';

  @override
  String get colorLabel => 'Renk';

  @override
  String get showAllTimers => 'Ayarlara dön';

  @override
  String get currentTimerTitle => 'Mevcut zamanlayıcı';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zamanlayıcı daha çalışıyor',
      one: '1 zamanlayıcı daha çalışıyor',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Etkin zamanlayıcılar';

  @override
  String get noActiveTimers => 'Şu an çalışan bir şey yok.';

  @override
  String nextToFinish(String name, String time) {
    return 'İlk bitecek: $name, $time sonra';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running çalışıyor · $paused duraklatıldı';
  }

  @override
  String get sortByEndTime => 'Bitiş zamanına göre sırala';

  @override
  String get groupByCategory => 'Kategoriye göre grupla';

  @override
  String get clearFinishedAction => 'Bitenleri kaldır';

  @override
  String get libraryTitle => 'Kitaplık';

  @override
  String get templatesTitle => 'Şablonlar';

  @override
  String get myProgramsTitle => 'Programlarım';

  @override
  String get favoritesTitle => 'Favoriler';

  @override
  String get allFilter => 'Tümü';

  @override
  String get searchProgramsHint => 'Ada göre ara';

  @override
  String get newProgramAction => 'Yeni program';

  @override
  String get editAction => 'Düzenle';

  @override
  String get duplicateAction => 'Çoğalt';

  @override
  String deleteProgramTitle(String name) {
    return '“$name” silinsin mi?';
  }

  @override
  String get deleteProgramMessage =>
      'Ondan başlatılmış zamanlayıcılar çalışmaya devam eder.';

  @override
  String get addFavoriteAction => 'Favorilere ekle';

  @override
  String get removeFavoriteAction => 'Favorilerden çıkar';

  @override
  String copyName(String name) {
    return '$name (kopya)';
  }

  @override
  String get emptyLibrary => 'Eşleşme yok. Başka bir arama veya kategori dene.';

  @override
  String get saveAsProgramAction => 'Program olarak kaydet';

  @override
  String get programSaved => 'Kitaplığına kaydedildi';

  @override
  String get moveAction => 'Kategoriyi değiştir';

  @override
  String get editorNewTitle => 'Yeni program';

  @override
  String get editorEditTitle => 'Programı düzenle';

  @override
  String get descriptionLabel => 'Açıklama';

  @override
  String get iconLabel => 'Simge';

  @override
  String get typeLabel => 'Tür';

  @override
  String get addBlockAction => 'Blok ekle';

  @override
  String get addStageAction => 'Bölüm ekle';

  @override
  String blockTitle(int number) {
    return 'Blok $number';
  }

  @override
  String get blockRepeatLabel => 'Bloğu tekrarla';

  @override
  String get stageNameHint => 'Bölüm adı (isteğe bağlı)';

  @override
  String get programRepeatLabel => 'Tüm programı tekrarla';

  @override
  String get autoAdvanceLabel => 'Otomatik devam et';

  @override
  String get autoAdvanceHint => 'Kapalıyken her bölümün sonunda seni bekler.';

  @override
  String get previewTitle => 'Önizleme';

  @override
  String totalDurationLabel(String duration) {
    return 'Toplam: $duration';
  }

  @override
  String get nameRequired => 'Bir ad ver.';

  @override
  String get discardChangesTitle => 'Değişiklikler atılsın mı?';

  @override
  String get removeStageAction => 'Bölümü kaldır';

  @override
  String get removeBlockAction => 'Bloğu kaldır';

  @override
  String get moveUpAction => 'Yukarı taşı';

  @override
  String get moveDownAction => 'Aşağı taşı';

  @override
  String get startNowAction => 'Şimdi başlat';

  @override
  String get editorIntro =>
      'Program, bölümlerden oluşan bir listedir. Tekrarlamak için bölümleri bir blokta topla, ör. 40 sn çalışma + 20 sn dinlenme × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name bitti';
  }

  @override
  String get howDidItGo => 'Nasıl geçti? (isteğe bağlı, sadece senin için)';

  @override
  String get noteHint => 'Not ekle';

  @override
  String get closeAction => 'Kapat';

  @override
  String rateValue(int rating) {
    return '5 üzerinden $rating';
  }

  @override
  String get activityTitle => 'Zamanlayıcı geçmişi';

  @override
  String get overviewTab => 'Genel bakış';

  @override
  String get historyTab => 'Geçmiş';

  @override
  String get totalTimeLabel => 'Toplam süre';

  @override
  String get completedLabel => 'Tamamlanan';

  @override
  String get stoppedLabel => 'Erken durdurulan';

  @override
  String get averageLabel => 'Ortalama';

  @override
  String get longestLabel => 'En uzun';

  @override
  String get byModeTitle => 'Moda göre';

  @override
  String get byCategoryTitle => 'Kategoriye göre';

  @override
  String get dailyTitle => '14 gün';

  @override
  String get weeklyTitle => '8 hafta';

  @override
  String get monthlyTitle => '6 ay';

  @override
  String get periodCompareTitle => 'Bu hafta ve geçen hafta';

  @override
  String get topProgramsTitle => 'En çok kullanılan';

  @override
  String get noActivityYet =>
      'Henüz boş. Biten ve durdurulan zamanlayıcılar burada görünür.';

  @override
  String get completedFilter => 'Tamamlanan';

  @override
  String get stoppedFilter => 'Durdurulan';

  @override
  String get newestSort => 'En yeni';

  @override
  String get longestSort => 'En uzun';

  @override
  String get searchHistoryHint => 'Geçmişte ara';

  @override
  String get deleteEntryTitle => 'Bu kayıt silinsin mi?';

  @override
  String get clearActivityTitle => 'Tüm zamanlayıcı geçmişi silinsin mi?';

  @override
  String get clearActivityMessage =>
      'Zamanlayıcı geçmişindeki tüm kayıtlar bu cihazdan silinir. Odak oturumları etkilenmez.';

  @override
  String get plannedLabel => 'Planlanan';

  @override
  String get actualLabel => 'Gerçekleşen';

  @override
  String get startedLabel => 'Başlangıç';

  @override
  String get endedLabel => 'Bitiş';

  @override
  String get resultLabel => 'Sonuç';

  @override
  String get stagesLabel => 'Bölümler';

  @override
  String get workTimeLabel => 'Çalışma süresi';

  @override
  String get exportCsvAction => 'CSV dışa aktar';

  @override
  String get ratingLabel => 'Puanın';

  @override
  String get noteLabel => 'Not';

  @override
  String changeUp(int percent) {
    return 'Geçen haftaya göre +%$percent';
  }

  @override
  String changeDown(int percent) {
    return 'Geçen haftaya göre −%$percent';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oturum',
      one: '1 oturum',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt okunamadı ve atlandı.',
      one: '1 kayıt okunamadı ve atlandı.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Sesler';

  @override
  String get soundPackLabel => 'Ses seti';

  @override
  String get volumeLabel => 'Ses düzeyi';

  @override
  String get previewAction => 'Dinle';

  @override
  String get vibrationSection => 'Titreşim';

  @override
  String get appearanceSection => 'Görünüm';

  @override
  String get ringStyleLabel => 'İlerleme çubuğu';

  @override
  String get ringThicknessLabel => 'Çubuk kalınlığı';

  @override
  String get digitSizeLabel => 'Rakam boyutu';

  @override
  String get showHundredthsLabel => 'Kronometrede salise';

  @override
  String get reduceMotionLabel => 'Hareketi azalt';

  @override
  String get suggestionsSection => 'Öneriler';

  @override
  String get smartSuggestionsLabel => 'Sık kullandığın zamanlayıcıları öner';

  @override
  String get clearSuggestionsAction => 'Öneri geçmişini temizle';

  @override
  String get dataSection => 'Veriler';

  @override
  String get resetToolkitSettings => 'Zamanlayıcı ayarlarını sıfırla';

  @override
  String get resetToolkitMessage =>
      'Sesler, ön ayarlar ve görünüm varsayılana döner. Geçmiş ve programlar kalır.';

  @override
  String get deleteActivityAction => 'Zamanlayıcı geçmişini sil';

  @override
  String get soundSystemNote =>
      'Sesler telefonun ses düzeyine ve sessiz / Rahatsız Etmeyin moduna uyar.';

  @override
  String get vipPackNote => 'Yumuşak ve Spor setleri VIP\'e dahildir.';

  @override
  String get exportWhatTitle => 'Neler dışa aktarılsın';

  @override
  String get exportEverything => 'Her şey';

  @override
  String get exportSettingsOnly => 'Ayarlar';

  @override
  String get exportPresetsOnly => 'Hızlı ön ayarlar';

  @override
  String get exportProgramsOnly => 'Programlar';

  @override
  String get exportHistoryOnly => 'Geçmiş';

  @override
  String get exportPeriodLabel => 'Geçmiş dönemi';

  @override
  String get periodAll => 'Tüm zamanlar';

  @override
  String get periodLast30 => 'Son 30 gün';

  @override
  String get periodLast7 => 'Son 7 gün';

  @override
  String get exportSaved => 'Kaydedildi.';

  @override
  String get importPreviewTitle => 'Bu dosya içe aktarılsın mı?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count program',
      one: '1 program',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geçmiş kaydı',
      one: '1 geçmiş kaydı',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Zamanlayıcı ayarları ve ön ayarlar (mevcutların yerine geçer)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe geçersiz ve atlanacak',
      one: '1 öğe geçersiz ve atlanacak',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'İçe aktarılan: $added, atlanan: $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Bu dosya bir Stillpoint zamanlayıcı dışa aktarımı değil ya da hasarlı.';

  @override
  String get importAction => 'İçe aktar';

  @override
  String get nothingToImport => 'Bu dosyada içe aktarılacak bir şey yok.';

  @override
  String get themeMidnight => 'Gece yarısı';

  @override
  String get themeAmoled => 'AMOLED siyah';

  @override
  String get themeViolet => 'Mor';

  @override
  String get themeMono => 'Tek renk';

  @override
  String get themeMint => 'Nane';

  @override
  String get moreOptions => 'Diğer seçenekler';

  @override
  String get restoreDefaultsAction => 'Varsayılanlara dön';

  @override
  String get themeSystem => 'Sistemdeki gibi';

  @override
  String get themeSystemHint => 'Signal paleti, cihazınız gibi açık veya koyu';

  @override
  String endsAt(String time) {
    return '$time itibarıyla biter';
  }

  @override
  String get moreActions => 'Daha fazla';

  @override
  String get stopAction => 'Durdur';

  @override
  String get settingsSectionTimer => 'Zamanlayıcı';

  @override
  String get settingsSectionSound => 'Ses ve titreşim';

  @override
  String get settingsSectionNotifications => 'Bildirimler';

  @override
  String get settingsSectionAppearance => 'Görünüm';

  @override
  String get settingsSectionAbout => 'Hakkında';

  @override
  String get timerSettingsHint =>
      'İlerleme çubuğu, rakamlar, olay sesleri, veriler';

  @override
  String get tapToShowControls => 'Kontrolleri göstermek için dokunun';

  @override
  String get soundBloom => 'Çiçeklenme';

  @override
  String get packSignal => 'Sinyal';

  @override
  String get finishSoundLabel => 'Bitiş sesi';

  @override
  String get stageSoundsLabel => 'Aşama sesleri';

  @override
  String get stageSoundsHint => 'Başlangıç, sonraki aşama, son saniyeler';

  @override
  String get perEventSoundsLabel => 'Olay başına sesler';

  @override
  String get strictModeSetting => 'Katı mod';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Telefonu $seconds sn\'den uzun elinde tutarsan oturum başarısız olur ve süresi sayılmaz';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Geri bırak: $seconds sn';
  }

  @override
  String get strictGraceBody =>
      'Telefonu yeniden ekranı aşağı bakacak şekilde bırak, yoksa oturum başarısız olur ve odak süresi kaybolur.';

  @override
  String get strictGiveUp => 'Vazgeç';

  @override
  String get strictFailedTitle => 'Oturum başarısız';

  @override
  String get strictFailedBody =>
      'Telefon çok uzun süre elindeydi. Bu süre istatistiklere ve seriye sayılmaz.';

  @override
  String get reasonFailed => 'Başarısız (katı mod)';

  @override
  String get ambientSoundLabel => 'Odak sesi';

  @override
  String get ambientSoundHint =>
      'Odak sırasında çalar, molalarda durur. Kendi müziğinle karışır.';

  @override
  String get ambientOff => 'Kapalı';

  @override
  String get ambientRain => 'Yağmur';

  @override
  String get ambientWaves => 'Dalgalar';

  @override
  String get ambientFireplace => 'Şömine';

  @override
  String get ambientBrownNoise => 'Kahverengi gürültü';

  @override
  String get ambientPinkNoise => 'Pembe gürültü';

  @override
  String get yearHeatmapTitle => 'Senin yılın';

  @override
  String get yearHeatmapHint =>
      'Her kare bir gün; renk ne kadar canlıysa o kadar çok odak. Mor günleri seri koruması kurtardı.';

  @override
  String get yearHeatmapLocked =>
      'VIP: bir yıllık odak tek bakışta, aylık rapor ve seri koruması.';

  @override
  String get exportReport => 'Aylık rapor (CSV)';

  @override
  String get reportFailed => 'Rapor oluşturulamadı.';

  @override
  String get streakProtected => 'Seri koruması kaçırılan bir günü kurtardı';

  @override
  String get vipBenefitStats => 'Yıl ısı haritası ve aylık rapor';

  @override
  String get vipBenefitAmbient =>
      'Odak sesleri: yağmur, dalgalar, şömine, gürültü';

  @override
  String get vipBenefitFreeze =>
      'Seri koruması: haftada bir kaçırılan gün affedilir';

  @override
  String flipStartingIn(int seconds) {
    return '$seconds sn içinde başlıyor…';
  }

  @override
  String pickupsCount(int count) {
    return 'Kaldırma: $count';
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
      other: 'Telefon $countString kez kaldırıldı',
      zero: 'Telefon hiç kaldırılmadı',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Katı mod';

  @override
  String get restartSession => 'Yeniden başlat';

  @override
  String get flipIntroTitle1 => 'Telefonu ekranı aşağı gelecek şekilde koyun';

  @override
  String get flipIntroBody1 =>
      'Zamanlayıcı yalnızca ekran masaya bakarken çalışır. Şimdi deneyin.';

  @override
  String get flipIntroSensorWaiting => 'Çevirmeniz bekleniyor…';

  @override
  String get flipIntroSensorOk => 'Sensör çalışıyor: telefon ekranı aşağıda';

  @override
  String get flipIntroNoSensor =>
      'Sensör yanıt vermiyor (kapaklı kılıf engelliyor olabilir). Oturumları yine de elle başlatabilirsiniz.';

  @override
  String get flipIntroTitle2 => 'Kaldırınca odak duraklar';

  @override
  String get flipIntroBody2 =>
      'Her kaldırma zamanlayıcıyı duraklatır ve sayılır. Telefonu geri koyunca devam eder.';

  @override
  String get flipIntroTitle3 => 'Neler sayılır';

  @override
  String get flipIntroBody3 =>
      'İstatistiklere ve seriye yalnızca ekran aşağıdayken geçen süre yazılır. Molalarda çevirmek gerekmez. Katı modda telefonu geri koymak için 10 saniyeniz var, yoksa oturum başarısız olur.';

  @override
  String get flipIntroDone => 'Anladım';

  @override
  String get flipIntroSkip => 'Atla';

  @override
  String get flipIntroSetting => 'Çevirme nasıl çalışır';

  @override
  String get flipIntroSettingSubtitle => 'Sensör testli kısa tur';

  @override
  String get breakNoFlip => 'Mola verin, telefonu kullanabilirsiniz';
}
