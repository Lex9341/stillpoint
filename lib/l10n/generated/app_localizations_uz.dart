// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Bosh sahifa';

  @override
  String get focus => 'Fokus';

  @override
  String get stats => 'Statistika';

  @override
  String get statsLoadFailed => 'Statistikani yuklab bo‘lmadi.';

  @override
  String get account => 'Hisob';

  @override
  String get themes => 'Mavzular';

  @override
  String get settings => 'Sozlamalar';

  @override
  String get start => 'Boshlash';

  @override
  String get pause => 'Pauza';

  @override
  String get resume => 'Davom ettirish';

  @override
  String get clear => 'To‘xtatish va saqlash';

  @override
  String get done => 'Tayyor';

  @override
  String get today => 'Bugun';

  @override
  String get week => 'Oxirgi 7 kun';

  @override
  String get month => 'Oy';

  @override
  String get allTime => 'Butun davr';

  @override
  String get recentSessions => 'So‘nggi sessiyalar';

  @override
  String get latestSessions => 'Oxirgi sessiyalar';

  @override
  String get partial => 'Qisman';

  @override
  String get finished => 'Tugallangan';

  @override
  String get completed => 'Bajarildi';

  @override
  String get freePlan => 'Bepul reja';

  @override
  String get free => 'BEPUL';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Ovoz';

  @override
  String get testSound => 'Ovozni sinash';

  @override
  String get soundSoftBell => 'Yumshoq qo‘ng‘iroq';

  @override
  String get soundDigitalPing => 'Raqamli signal';

  @override
  String get soundCalmChime => 'Sokin jiringlash';

  @override
  String get soundSilent => 'Ovozsiz';

  @override
  String get vibration => 'Tebranish';

  @override
  String get keepScreenAwake => 'Ekranni yoniq saqlash';

  @override
  String get privacyPolicy => 'Maxfiylik siyosati';

  @override
  String get language => 'Til';

  @override
  String get systemDefault => 'Tizim tili';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Taymer';

  @override
  String get breakLabel => 'Tanaffus';

  @override
  String get cycles => 'Sikllar';

  @override
  String get chooseTimeDescription =>
      'Vaqtni tanlang va unga butun e’tiboringizni qarating.';

  @override
  String get custom => 'Boshqa';

  @override
  String get customTime => 'Boshqa vaqt';

  @override
  String get minutesInput => 'Daqiqalar';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get set => 'O‘rnatish';

  @override
  String get completedTimeEmpty => 'Bajarilgan vaqtingiz shu yerda ko‘rinadi.';

  @override
  String get focusDescription =>
      'Pomodoro sikllari: diqqat bilan ishlash, so‘ng qisqa tanaffus.';

  @override
  String get sessionPlan => 'Sessiya rejasi';

  @override
  String cycleProgress(int current, int total) {
    return '$current/$total-sikl';
  }

  @override
  String get sessionComplete => 'Sessiya tugadi';

  @override
  String get focusComplete => 'Fokus tugadi';

  @override
  String get statsDescription =>
      'Vaqt qanday o‘tgan bo‘lsa, shunday. Ortiq ham, kam ham emas.';

  @override
  String get bestDay => 'Eng yaxshi kun';

  @override
  String bestDayWithDate(String date) {
    return 'Eng yaxshi kun · $date';
  }

  @override
  String get averagePerActiveDay => 'Faol kunga o‘rtacha';

  @override
  String get sessions => 'Sessiyalar';

  @override
  String get partialSessions => 'Qisman sessiyalar';

  @override
  String get noSessionsYet => 'Hali sessiyalar yo‘q.';

  @override
  String get flipFocusUser => 'Stillpoint foydalanuvchisi';

  @override
  String get personalize => 'Shaxsiylashtirish';

  @override
  String get darkGrey => 'To‘q kulrang';

  @override
  String get softLight => 'Yumshoq yorug‘';

  @override
  String get cleanGrey => 'Toza kulrang';

  @override
  String get amberGold => 'Qahrabo oltin';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'VIP’ni ochish';

  @override
  String get vipUnlocked => 'VIP ochildi';

  @override
  String get vipDescriptionReal =>
      'Bir martalik xarid. Batafsil statistika, fokus ovozlari, ketma-ketlik himoyasi, premium mavzular, qo‘shimcha ovozlar va cheksiz yorliqlarni ochadi.';

  @override
  String get vipUnlockedDescription =>
      'Yil xaritasi va hisobot Statistikada, fokus ovozlari Sozlamalar → Ovozda, mavzular Shaxsiylashtirish → Mavzularda. Ketma-ketlik himoyasi o‘zi ishlaydi.';

  @override
  String get signInToUpgrade =>
      'VIP sotib olish uchun avval hisobingizga kiring.';

  @override
  String get purchasePending => 'Xarid yakunlanmoqda...';

  @override
  String get localDataOnly => 'Faqat mahalliy ma’lumotlar';

  @override
  String get privacyIntro =>
      'Ushbu siyosat Stillpoint joriy beta versiyada ma’lumotlarni qanday ishlashini tavsiflaydi.';

  @override
  String get privacyAccountsOptional =>
      'Hisob yaratish ixtiyoriy. Stillpoint hisobsiz ham to‘liq oflayn ishlaydi.';

  @override
  String get privacyLocalStorage =>
      'Taymer va fokus sessiyalari, statistika, mavzu, til va sozlamalar hisob bor-yo‘qligidan qat’i nazar, avvalo doim foydalanuvchi qurilmasida saqlanadi.';

  @override
  String get privacyDataStoredOnServer =>
      'Agar hisob yaratsangiz, server elektron pochta manzilingizni, xeshlangan parolni (hech qachon ochiq matndagi parolni emas), sessiyalarga bergan yorliqlaringiz bilan birga taymer/fokus sessiyalari tarixini va — faqat VIP sotib olsangiz — xarid tokeni, mahsulot identifikatori va huquq holatini saqlaydi.';

  @override
  String get privacyBackendSync =>
      'Hisobga kirilgan holda saqlangan sessiyalar serverimizga sinxronlanadi, shunda boshqa qurilmada kirganingizda tarixingiz mavjud bo‘ladi. Bu faqat siz aniq hisob yaratganingiz yoki kirganingizdan keyin sodir bo‘ladi.';

  @override
  String get privacyAccountDeletion =>
      'Hisobingizni va serverdagi barcha ma’lumotlarini istalgan vaqtda Hisob → Hisobni o‘chirish orqali butunlay o‘chirishingiz mumkin.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint Google Play orqali bitta ixtiyoriy bir martalik xaridni (VIP umrbod) taklif qiladi. To‘lovni bevosita Google Play amalga oshiradi — Stillpoint karta ma’lumotlaringizni hech qachon ko‘rmaydi. VIP ochilishidan oldin xarid Google Play serverlarida tekshiriladi. Obunalar taklif qilinmaydi.';

  @override
  String get privacyNoAnalytics =>
      'Ilovada analitika yoki nosozlik hisobotlari yo‘q.';

  @override
  String get privacyLocalDeviceApis =>
      'Ovoz, tebranish, ekranni yoniq saqlash, bildirishnomalar, bosh ekran vidjeti va harakat sensori (flip rejimi uchun) qurilmaning mahalliy API’laridan foydalanadi. Harakat ma’lumotlari faqat flip rejimidagi sessiya davomida o‘qiladi (Android’da ekran o‘chiq bo‘lganda ham, doim bildirishnoma ko‘rsatadigan fon xizmati orqali), qurilmada qayta ishlanadi va hech qachon saqlanmaydi yoki yuborilmaydi.';

  @override
  String get privacyFutureFeatures =>
      'Agar analitika yoki nosozlik hisobotlari qo‘shilsa, avval ushbu siyosat yangilanadi.';

  @override
  String get privacyNoSale => 'Ilova shaxsiy ma’lumotlarni sotmaydi.';

  @override
  String get privacyFutureUpdate =>
      'Ushbu qurilmadagi mahalliy ma’lumotlarni ilova ma’lumotlarini tozalash yoki ilovani o‘chirish orqali o‘chirishingiz mumkin; bu serverdagi hisobni o‘chirishdan alohida.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count daq',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Joriy ketma-ketlik';

  @override
  String get bestStreak => 'Eng uzun ketma-ketlik';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kun',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Kunlik fokus vaqti (30 kun)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count soat',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours soat $minutes daq';
  }

  @override
  String minutesValue(int count) {
    return '$count daq';
  }

  @override
  String get customTimeInvalid => '1 dan 1440 gacha son kiriting.';

  @override
  String get history => 'Tarix';

  @override
  String get viewAll => 'Hammasi';

  @override
  String get delete => 'O‘chirish';

  @override
  String get deleteAll => 'Hammasini o‘chirish';

  @override
  String get deleteSessionConfirmTitle => 'Bu sessiya o‘chirilsinmi?';

  @override
  String get deleteSessionConfirmMessage =>
      'Sessiya mahalliy tarixdan o‘chiriladi. Buni qaytarib bo‘lmaydi.';

  @override
  String get deleteAllConfirmTitle => 'Barcha sessiyalar o‘chirilsinmi?';

  @override
  String get deleteAllConfirmMessage =>
      'Barcha mahalliy taymer va fokus tarixi o‘chiriladi. Buni qaytarib bo‘lmaydi.';

  @override
  String get sessionDeleted => 'Sessiya o‘chirildi';

  @override
  String get allSessionsDeleted => 'Barcha sessiyalar o‘chirildi';

  @override
  String get historyEmpty =>
      'Hali sessiyalar yo‘q. Tugagan va to‘xtatilgan sessiyalar shu yerda ko‘rinadi.';

  @override
  String get historyFilterEmpty => 'Bu filtrlarga mos sessiya yo‘q.';

  @override
  String get export => 'Eksport';

  @override
  String get import => 'Import';

  @override
  String get exportSuccess => 'Sessiyalar eksport qilindi.';

  @override
  String get exportFailed => 'Eksport amalga oshmadi.';

  @override
  String get importConfirmTitle => 'Sessiyalar import qilinsinmi?';

  @override
  String get importConfirmMessage =>
      'Tanlangan fayldagi sessiyalar mahalliy tarixingizga qo‘shiladi. Mavjud sessiyalar (id bo‘yicha) o‘tkazib yuboriladi.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported ta sessiya',
      zero: 'Yangi sessiya yo‘q',
    );
    return '$_temp0 import qilindi, $skipped ta o‘tkazib yuborildi.';
  }

  @override
  String get importFailed => 'Import amalga oshmadi.';

  @override
  String get importCancelled => 'Import bekor qilindi.';

  @override
  String get addPreset => 'Shablon qo‘shish';

  @override
  String get presetAlreadyExists => 'Bunday shablon allaqachon bor.';

  @override
  String get presetRemoved => 'Shablon o‘chirildi.';

  @override
  String get undo => 'Qaytarish';

  @override
  String get resumeSessionTitle => 'Sessiyani davom ettirasizmi?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint o‘tgan safar saqlanmay qolgan tugallanmagan sessiyani topdi.';

  @override
  String get resumeAction => 'Davom ettirish';

  @override
  String get discardAction => 'Bekor qilish';

  @override
  String get email => 'Elektron pochta';

  @override
  String get password => 'Parol';

  @override
  String get signIn => 'Kirish';

  @override
  String get createAccount => 'Hisob yaratish';

  @override
  String get alreadyHaveAccount => 'Hisobingiz bormi? Kiring';

  @override
  String get needAccount => 'Hisob kerakmi? Yarating';

  @override
  String signedInAs(String email) {
    return '$email sifatida kirilgan';
  }

  @override
  String get signOut => 'Chiqish';

  @override
  String get accountSyncNote =>
      'Bundan buyon saqlangan sessiyalar qurilmalar orasida hisobingizga sinxronlanadi.';

  @override
  String get deleteAccount => 'Hisobni o‘chirish';

  @override
  String get deleteAccountConfirmTitle => 'Hisobingiz o‘chirilsinmi?';

  @override
  String get deleteAccountConfirmMessage =>
      'Bu hisobingizni va serverda saqlangan barcha sessiyalarni butunlay o‘chiradi. Ushbu qurilmadagi mahalliy tarix, uni Tarixdan alohida tozalamasangiz, saqlanib qoladi. Tasdiqlash uchun parolingizni kiriting.';

  @override
  String get accountDeleted => 'Hisob o‘chirildi.';

  @override
  String get notifTimerRunningTitle => 'Taymer ishlamoqda';

  @override
  String get notifFocusRunningTitle => 'Fokus davom etmoqda';

  @override
  String get notifBreakRunningTitle => 'Tanaffus davom etmoqda';

  @override
  String get notifRunningBody => 'Stillpoint’ga qaytish uchun bosing';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return '$total tadan $cycle-fokus bloki tugadi';
  }

  @override
  String get notifBreakStartedBody =>
      'Tanaffus vaqti: turing, kerishing, nafas oling.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Tanaffus tugadi: $total tadan $cycle-fokus bloki';
  }

  @override
  String get notifFocusStartedBody =>
      'Telefonni ekrani bilan pastga qo‘ying va ishga qayting.';

  @override
  String get notifFinishedTitle => 'Sessiya tugadi';

  @override
  String get notifFinishedBody => 'Ajoyib! Fokus vaqtingiz saqlandi.';

  @override
  String get reminderTitle => 'Fokus vaqti';

  @override
  String get reminderBody =>
      'Bugungi qisqa fokus sessiyasi odatni saqlab qoladi.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Bugungi maqsad: $minutes daq fokus.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kunlik ketma-ketlikni davom ettiring!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Sessiya bildirishnomalari';

  @override
  String get notificationsSettingSubtitle =>
      'Ilova fonda bo‘lganda teskari sanoq va ogohlantirishlar';

  @override
  String get exactAlarmsSetting => 'Aniq ogohlantirishlar';

  @override
  String get exactAlarmsOn => 'Ogohlantirishlar aynan vaqtida keladi';

  @override
  String get exactAlarmsOff =>
      'Batareya tejash ogohlantirishlarni kechiktirmasligi uchun ruxsat bering';

  @override
  String get exactAlarmDialogTitle => 'Ogohlantirishlarni aynan vaqtida oling';

  @override
  String get exactAlarmDialogBody =>
      'Batareyani tejash uchun Android sessiya tugashi haqidagi ogohlantirishni bir necha daqiqaga kechiktirishi mumkin. Stillpoint vaqtida jiringlashi uchun “Signallar va eslatmalar”ga ruxsat bering.';

  @override
  String get allowAction => 'Ruxsat berish';

  @override
  String get notNowAction => 'Hozir emas';

  @override
  String get flipModeSetting => 'Fokus uchun ag‘daring';

  @override
  String get flipModeSettingSubtitle =>
      'Telefon ekrani bilan pastga qo‘yilganda boshlanadi, qo‘lga olinganda pauza bo‘ladi';

  @override
  String get dailyGoalSetting => 'Kunlik maqsad';

  @override
  String get dailyGoalOff => 'O‘chiq';

  @override
  String get remindersSetting => 'Kunlik eslatma';

  @override
  String get reminderTimeSetting => 'Eslatma vaqti';

  @override
  String get flipToStartTitle => 'Telefonni ekrani bilan pastga ag‘daring';

  @override
  String get flipToStartBody =>
      'Ekran stolga qaragan zahoti taymer boshlanadi.';

  @override
  String get startWithoutFlip => 'Ag‘darmasdan boshlash';

  @override
  String get phonePickedUpTitle => 'Telefon qo‘lga olindi';

  @override
  String get phonePickedUpBody =>
      'Fokus pauzada. Davom ettirish uchun telefonni yana pastga ag‘daring.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta uzilish',
      zero: 'Uzilish yo‘q',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$goal daqdan $done';
  }

  @override
  String get goalReached => 'Maqsadga erishildi!';

  @override
  String goalRemaining(int minutes) {
    return '$minutes daq qoldi';
  }

  @override
  String focusedTodayValue(int minutes) {
    return 'Bugun $minutes daq fokus';
  }

  @override
  String get setDailyGoal => 'Kunlik maqsad qo‘ying';

  @override
  String get tagLabel => 'Yorliq';

  @override
  String get tagNone => 'Yorliqsiz';

  @override
  String get tagWork => 'Ish';

  @override
  String get tagStudy => 'O‘qish';

  @override
  String get tagReading => 'Mutolaa';

  @override
  String get addTag => 'Yangi yorliq';

  @override
  String get tagNameHint => 'Yorliq nomi';

  @override
  String get tagDuplicate => 'Bunday yorliq allaqachon bor';

  @override
  String get tagInvalid => '1 dan 24 gacha belgi kiriting';

  @override
  String tagLimitReached(int limit) {
    return 'Bepul versiyada $limit tagacha yorliq bor. VIP cheklovni olib tashlaydi.';
  }

  @override
  String removeTagTitle(String name) {
    return '“$name” yorlig‘i o‘chirilsinmi?';
  }

  @override
  String get removeTagMessage => 'O‘tgan sessiyalar yorlig‘ini saqlab qoladi.';

  @override
  String get removeAction => 'O‘chirish';

  @override
  String get byTagTitle => 'Yorliqlar bo‘yicha';

  @override
  String get achievementsTitle => 'Yutuqlar';

  @override
  String achievementUnlocked(String name) {
    return 'Yutuq ochildi: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$total tadan $unlocked';
  }

  @override
  String get achFirstFocus => 'Birinchi fokus';

  @override
  String get achFirstFocusDesc => 'Birinchi sessiyangizni tugating';

  @override
  String get achSessions10 => 'Qizish';

  @override
  String get achSessions10Desc => '10 ta sessiyani tugating';

  @override
  String get achSessions50 => 'Muntazam';

  @override
  String get achSessions50Desc => '50 ta sessiyani tugating';

  @override
  String get achSessions100 => 'Yuzlik';

  @override
  String get achSessions100Desc => '100 ta sessiyani tugating';

  @override
  String get achHours1 => 'Birinchi soat';

  @override
  String get achHours1Desc => 'Jami 1 soat fokus qiling';

  @override
  String get achHours10 => 'O‘n soat';

  @override
  String get achHours10Desc => 'Jami 10 soat fokus qiling';

  @override
  String get achHours50 => 'Chuqur sho‘ng‘uvchi';

  @override
  String get achHours50Desc => 'Jami 50 soat fokus qiling';

  @override
  String get achHours100 => 'Fokus ustasi';

  @override
  String get achHours100Desc => 'Jami 100 soat fokus qiling';

  @override
  String get achStreak3 => 'Zarb bilan';

  @override
  String get achStreak3Desc => 'Ketma-ket 3 kun fokus qiling';

  @override
  String get achStreak7 => 'Kuchli hafta';

  @override
  String get achStreak7Desc => 'Ketma-ket 7 kun fokus qiling';

  @override
  String get achStreak30 => 'To‘xtatib bo‘lmas';

  @override
  String get achStreak30Desc => 'Ketma-ket 30 kun fokus qiling';

  @override
  String get achDeepWork => 'Chuqur ish';

  @override
  String get achDeepWorkDesc => '60+ daqiqalik bitta sessiyani tugating';

  @override
  String get achEarlyBird => 'Erta qush';

  @override
  String get achEarlyBirdDesc => 'Soat 9:00 dan oldin sessiyani tugating';

  @override
  String get achNightOwl => 'Tungi boyqush';

  @override
  String get achNightOwlDesc => 'Soat 22:00 dan keyin sessiyani tugating';

  @override
  String get achGoalWeek => 'Maqsadga intiluvchi';

  @override
  String get achGoalWeekDesc => '7 kun kunlik maqsadingizga erishing';

  @override
  String get shareWeek => 'Haftamni ulashish';

  @override
  String get shareAction => 'Ulashish';

  @override
  String get shareCardTitle => 'Mening fokus haftam';

  @override
  String get shareCardFooter => 'Stillpoint · Pomodoro va fokus taymeri';

  @override
  String shareText(String hours) {
    return 'Stillpoint’dagi fokus haftam: $hours. Sinab ko‘ring:';
  }

  @override
  String get shareFailed => 'Hozir ulashib bo‘lmadi';

  @override
  String get forestNight => 'O‘rmon kechasi';

  @override
  String get oceanDeep => 'Okean tubi';

  @override
  String get soundSingingBowl => 'Kuylovchi kosa';

  @override
  String get soundWoodBlock => 'Yog‘och blok';

  @override
  String get vipOnly => 'VIP bilan mavjud';

  @override
  String get vipBenefitThemes => '3 ta premium mavzu';

  @override
  String get vipBenefitSounds => '2 ta qo‘shimcha yakunlash ovozi';

  @override
  String get vipBenefitTags => 'Cheksiz sessiya yorliqlari';

  @override
  String widgetStart(int minutes) {
    return '$minutes daq boshlash';
  }

  @override
  String get restorePurchases => 'Xaridlarni tiklash';

  @override
  String get vipPendingPayment =>
      'To‘lov kutilmoqda. Google tasdiqlagach, VIP avtomatik ochiladi.';

  @override
  String get vipNotFound => 'Bu Google hisobida VIP xaridi topilmadi.';

  @override
  String upgradeToVipPrice(String price) {
    return 'VIP’ni ochish · $price';
  }

  @override
  String get storeUnavailable => 'Bu qurilmada Google Play mavjud emas.';

  @override
  String get vipUnavailable => 'VIP hali sotuvda emas.';

  @override
  String get vipOneTime => 'Bir martalik xarid. Obuna yo‘q.';

  @override
  String get purchaseFailed => 'Xarid amalga oshmadi.';

  @override
  String get modeCountdown => 'Taymer';

  @override
  String get modeStopwatch => 'Sekundomer';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Intervallar';

  @override
  String get modeMulti => 'Ko‘p taymer';

  @override
  String get modeScenario => 'Ssenariy';

  @override
  String get stageTimer => 'Taymer';

  @override
  String get stagePrepare => 'Tayyorlaning';

  @override
  String get stageWork => 'Ish';

  @override
  String get stageRest => 'Dam';

  @override
  String get stageLongRest => 'Uzun tanaffus';

  @override
  String get stageCooldown => 'Sovish';

  @override
  String get stageWarmUp => 'Qizish';

  @override
  String get stageLearn => 'O‘rganish';

  @override
  String get stageReview => 'Takrorlash';

  @override
  String get stageSet => 'Yondashuv';

  @override
  String get stageInhale => 'Nafas oling';

  @override
  String get stageHold => 'Ushlab turing';

  @override
  String get stageExhale => 'Nafas chiqaring';

  @override
  String get stageSettle => 'Joylashing';

  @override
  String get stageMeditate => 'Meditatsiya';

  @override
  String get stageReturn => 'Qayting';

  @override
  String get stageStretch => 'Cho‘zilish';

  @override
  String get stagePlanDay => 'Kunni rejalash';

  @override
  String get stageRead => 'O‘qish';

  @override
  String get stageRound => 'Raund';

  @override
  String get categoryWork => 'Ish';

  @override
  String get categoryStudy => 'O‘qish';

  @override
  String get categorySport => 'Sport';

  @override
  String get categoryCooking => 'Oshxona';

  @override
  String get categoryRest => 'Dam olish';

  @override
  String get categorySleep => 'Uyqu';

  @override
  String get categoryMeditation => 'Meditatsiya';

  @override
  String get categoryGames => 'O‘yinlar';

  @override
  String get categoryHome => 'Uy';

  @override
  String get categoryOther => 'Boshqa';

  @override
  String get statusReady => 'Tayyor';

  @override
  String get statusRunning => 'Ishlamoqda';

  @override
  String get statusPaused => 'Pauzada';

  @override
  String get statusWaiting => 'Sizni kutmoqda';

  @override
  String get statusFinished => 'Tugadi';

  @override
  String get reasonCompleted => 'Bajarildi';

  @override
  String get reasonStopped => 'Muddatidan oldin to‘xtatildi';

  @override
  String get tplPomodoro => 'Klassik Pomodoro';

  @override
  String get tplPomodoroDesc =>
      '5 daqiqalik tanaffuslar bilan 4 × 25 daq ish, so‘ng 15 daq tanaffus';

  @override
  String get tplDeepWork => 'Chuqur ish';

  @override
  String get tplDeepWorkDesc =>
      '10 daqiqalik tanaffuslar bilan 3 × 50 daq fokus';

  @override
  String get tplStudy => 'O‘quv sessiyasi';

  @override
  String get tplStudyDesc => '45 daqiqalik 3 blok va 15 daq takrorlash';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc => 'Qizish, 10 raund 40 s ish / 20 s dam, sovish';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 raund: 20 s to‘liq kuch / 10 s dam';

  @override
  String get tplStrength => 'Kuch yondashuvlari';

  @override
  String get tplStrengthDesc =>
      '90 s dam bilan 5 yondashuv; har biridan keyin sizni kutadi';

  @override
  String get tplEggs => 'Qaynatilgan tuxum';

  @override
  String get tplEggsDesc => 'O‘rtacha pishgan; bir daqiqa oldin eslatma';

  @override
  String get tplTea => 'Choy';

  @override
  String get tplPasta => 'Makaron';

  @override
  String get tplBreathing => 'Kvadrat nafas';

  @override
  String get tplBreathingDesc =>
      'Oling, ushlang, chiqaring, ushlang — har biri 4 s, 8 raund';

  @override
  String get tplMeditation => 'Meditatsiya';

  @override
  String get tplMeditationDesc => 'Yumshoq boshlanish va yakun bilan 10 daqiqa';

  @override
  String get tplNap => 'Qisqa uyqu';

  @override
  String get tplNapDesc => 'Tetik uyg‘onish uchun 20 daqiqa';

  @override
  String get tplSleep => 'Uyqu oldidan';

  @override
  String get tplSleepDesc => 'Uxlashdan oldin bo‘shashish uchun 30 daqiqa';

  @override
  String get tplMorning => 'Ertalabki tartib';

  @override
  String get tplMorningDesc => 'Cho‘zilish, kunni rejalash, o‘qish';

  @override
  String get tplGameRounds => 'O‘yin raundlari';

  @override
  String get tplGameRoundsDesc =>
      '3 daqiqalik 3 raund; raundlar orasida kutadi';

  @override
  String get tplCleaning => 'Tezkor yig‘ishtirish';

  @override
  String get tplCleaningDesc => '15 daqiqa diqqat bilan tozalash';

  @override
  String timeRemaining(String time) {
    return '$time qoldi';
  }

  @override
  String elapsedTime(String time) {
    return '$time o‘tdi';
  }

  @override
  String get resetAction => 'Qayta boshlash';

  @override
  String get resetTimerTitle => 'Taymer qayta boshlansinmi?';

  @override
  String get resetTimerMessage =>
      'U boshiga qaytadi. Shu paytgacha o‘tgan vaqt tarixga saqlanadi.';

  @override
  String get finishAction => 'Yakunlash';

  @override
  String get finishTimerTitle => 'Hozir yakunlansinmi?';

  @override
  String get finishTimerMessage =>
      'Taymer to‘xtaydi va tarixga muddatidan oldin to‘xtatilgan sifatida saqlanadi.';

  @override
  String get nextAction => 'Keyingi';

  @override
  String get repeatAction => 'Takrorlash';

  @override
  String get lapAction => 'Aylana';

  @override
  String get minusMinute => '−1 daq';

  @override
  String get plusMinute => '+1 daq';

  @override
  String get plusFiveMinutes => '+5 daq';

  @override
  String get skipStage => 'O‘tkazish';

  @override
  String get fullscreen => 'To‘liq ekran';

  @override
  String get exitFullscreen => 'To‘liq ekrandan chiqish';

  @override
  String get holdToReset => 'Qayta boshlash uchun bosib turing';

  @override
  String pomodoroSessionOf(int current, int total) {
    return '$total tadan $current-sessiya';
  }

  @override
  String pomodoroDone(int count) {
    return '$count ta sessiya bajarildi';
  }

  @override
  String roundOf(int current, int total) {
    return '$total tadan $current-raund';
  }

  @override
  String cycleOf(int current, int total) {
    return '$total tadan $current-sikl';
  }

  @override
  String cycleNumber(int current) {
    return '$current-sikl';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Keyingisi: $name, $duration';
  }

  @override
  String get overallProgress => 'Umumiy jarayon';

  @override
  String totalLeft(String time) {
    return 'Jami $time qoldi';
  }

  @override
  String lapNumber(int number) {
    return '$number-aylana';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta aylana',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Aylana';

  @override
  String get lapTotal => 'Jami';

  @override
  String get lapDiff => 'Farq';

  @override
  String get lapBest => 'Eng yaxshi';

  @override
  String get lapWorst => 'Eng sekin';

  @override
  String get lapAverage => 'O‘rtacha';

  @override
  String get noLapsYet => 'Oraliq vaqtni yozish uchun «Aylana»ni bosing.';

  @override
  String get sortByNumber => 'Raqam bo‘yicha saralash';

  @override
  String get sortByLapTime => 'Aylana vaqti bo‘yicha saralash';

  @override
  String get copyAction => 'Nusxalash';

  @override
  String get copied => 'Nusxalandi';

  @override
  String get renameAction => 'Nomini o‘zgartirish';

  @override
  String get timerNameHint => 'Nom (ixtiyoriy)';

  @override
  String get save => 'Saqlash';

  @override
  String get ok => 'OK';

  @override
  String get timerGone => 'Bu taymer endi ishlamayapti.';

  @override
  String get tooManyTimers =>
      'Taymerlar juda ko‘p. Avval tugaganlarini olib tashlang.';

  @override
  String durationSeconds(int count) {
    return '$count s';
  }

  @override
  String get unitHours => 'soat';

  @override
  String get unitMinutes => 'daq';

  @override
  String get unitSeconds => 'son';

  @override
  String get increase => 'Oshirish';

  @override
  String get decrease => 'Kamaytirish';

  @override
  String get tapToType => 'Vaqtni kiritish uchun bosing';

  @override
  String get enterDuration => 'Vaqtni kiriting';

  @override
  String get typeDigits => 'Raqamlarni kiriting';

  @override
  String get keypadHint => 'Raqamlar o‘ngdan to‘ladi: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Tozalash';

  @override
  String get deleteDigit => 'Raqamni o‘chirish';

  @override
  String timerDoneTitle(String name) {
    return '$name tugadi';
  }

  @override
  String get timerDoneBody =>
      'Takrorlash, uzaytirish yoki yopish uchun ilovani oching.';

  @override
  String stageEndedTitle(String name) {
    return '$name: bosqich tugadi';
  }

  @override
  String get stageWaitingBody =>
      'Davom ettirish uchun ilovada «Keyingi»ni bosing.';

  @override
  String get nextStageStarted => 'Keyingi bosqich boshlandi';

  @override
  String get packMinimal => 'Minimal';

  @override
  String get packDigital => 'Raqamli';

  @override
  String get packSoft => 'Yumshoq';

  @override
  String get packSport => 'Sport';

  @override
  String get eventStart => 'Boshlanish';

  @override
  String get eventWarning => 'Tugashdan oldin ogohlantirish';

  @override
  String get eventLastSeconds => 'Oxirgi 3 soniya';

  @override
  String get eventFinish => 'Tugash';

  @override
  String get eventWorkStart => 'Ish boshlanadi';

  @override
  String get eventRestStart => 'Dam boshlanadi';

  @override
  String get ringThin => 'Ingichka';

  @override
  String get ringThick => 'Qalin';

  @override
  String get ringDouble => 'Qo‘sh';

  @override
  String get ringMinimal => 'Minimal';

  @override
  String get ringGlow => 'Nur';

  @override
  String get timersTab => 'Taymerlar';

  @override
  String get activeSessionsAction => 'Faol taymerlar';

  @override
  String get libraryAction => 'Kutubxona';

  @override
  String get historyStatsAction => 'Taymerlar tarixi va statistikasi';

  @override
  String get timerSettingsAction => 'Taymer sozlamalari';

  @override
  String get importExportAction => 'Import / eksport';

  @override
  String get newTimerAction => 'Yangi taymer';

  @override
  String get quickPresetsTitle => 'Tezkor shablonlar';

  @override
  String get editPresetsAction => 'Tahrirlash';

  @override
  String get addPresetAction => 'Shablon qo‘shish';

  @override
  String get presetLabelHint => 'Yorliq (ixtiyoriy)';

  @override
  String get presetLimitReached => '30 tagacha shablon saqlash mumkin.';

  @override
  String get suggestedTitle => 'Siz uchun';

  @override
  String suggestionReason(int count) {
    return '$count marta ishga tushirilgan';
  }

  @override
  String get suggestionsExplain =>
      'Takliflar faqat shu yerda ishga tushirgan taymerlaringizdan tuziladi va shu qurilmada qoladi.';

  @override
  String get nameLabel => 'Nom';

  @override
  String get categoryLabel => 'Turkum';

  @override
  String get repeatLabel => 'Takrorlash';

  @override
  String get repeatOnce => 'Bir marta';

  @override
  String repeatTimes(int count) {
    return '$count marta';
  }

  @override
  String get repeatForever => 'To‘xtatguncha';

  @override
  String get warningsLabel => 'Tugashdan oldin ogohlantirish';

  @override
  String get customWarning => 'Boshqa…';

  @override
  String get setDurationFirst => 'Avval vaqtni belgilang.';

  @override
  String get pomodoroWorkLabel => 'Ish';

  @override
  String get pomodoroShortLabel => 'Qisqa tanaffus';

  @override
  String get pomodoroLongLabel => 'Uzun tanaffus';

  @override
  String get pomodoroBeforeLongLabel => 'Uzun tanaffusgacha sessiyalar';

  @override
  String get pomodoroCyclesLabel => 'Sikllar';

  @override
  String get autoStartNextLabel => 'Keyingi bosqichni avtomatik boshlash';

  @override
  String get projectLabel => 'Loyiha';

  @override
  String get taskLabel => 'Joriy vazifa';

  @override
  String todayWork(String duration) {
    return 'Bugun: $duration ish';
  }

  @override
  String get skipBreakAction => 'Tanaffusni o‘tkazish';

  @override
  String get endCycleAction => 'Siklni yakunlash';

  @override
  String get workoutsTitle => 'Mashg‘ulotlar';

  @override
  String get newWorkoutAction => 'Yangi mashg‘ulot';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta bosqich',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'to‘xtatguncha takrorlanadi';

  @override
  String get multiEmpty =>
      'Hali taymerlar yo‘q. Parallel ishlashi uchun bir nechtasini qo‘shing — har biri mustaqil.';

  @override
  String get addTimerAction => 'Taymer qo‘shish';

  @override
  String get searchTimersHint => 'Taymerlarni qidirish';

  @override
  String get pauseAllAction => 'Hammasini pauza qilish';

  @override
  String get colorLabel => 'Rang';

  @override
  String get showAllTimers => 'Sozlashga qaytish';

  @override
  String get currentTimerTitle => 'Joriy taymer';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yana $count ta taymer ishlamoqda',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Faol taymerlar';

  @override
  String get noActiveTimers => 'Hozir hech narsa ishlamayapti.';

  @override
  String nextToFinish(String name, String time) {
    return 'Birinchi tugaydi: $name, $time dan keyin';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running ta ishlamoqda · $paused ta pauzada';
  }

  @override
  String get sortByEndTime => 'Tugash vaqti bo‘yicha saralash';

  @override
  String get groupByCategory => 'Turkum bo‘yicha guruhlash';

  @override
  String get clearFinishedAction => 'Tugaganlarni olib tashlash';

  @override
  String get libraryTitle => 'Kutubxona';

  @override
  String get templatesTitle => 'Shablonlar';

  @override
  String get myProgramsTitle => 'Mening dasturlarim';

  @override
  String get favoritesTitle => 'Sevimlilar';

  @override
  String get allFilter => 'Hammasi';

  @override
  String get searchProgramsHint => 'Nom bo‘yicha qidirish';

  @override
  String get newProgramAction => 'Yangi dastur';

  @override
  String get editAction => 'Tahrirlash';

  @override
  String get duplicateAction => 'Nusxa olish';

  @override
  String deleteProgramTitle(String name) {
    return '«$name» o‘chirilsinmi?';
  }

  @override
  String get deleteProgramMessage =>
      'Undan allaqachon ishga tushgan taymerlar ishlashda davom etadi.';

  @override
  String get addFavoriteAction => 'Sevimlilarga qo‘shish';

  @override
  String get removeFavoriteAction => 'Sevimlilardan olib tashlash';

  @override
  String copyName(String name) {
    return '$name (nusxa)';
  }

  @override
  String get emptyLibrary =>
      'Hech narsa topilmadi. Boshqa so‘rov yoki turkumni sinab ko‘ring.';

  @override
  String get saveAsProgramAction => 'Dastur sifatida saqlash';

  @override
  String get programSaved => 'Kutubxonaga saqlandi';

  @override
  String get moveAction => 'Turkumni o‘zgartirish';

  @override
  String get editorNewTitle => 'Yangi dastur';

  @override
  String get editorEditTitle => 'Dasturni tahrirlash';

  @override
  String get descriptionLabel => 'Tavsif';

  @override
  String get iconLabel => 'Belgi';

  @override
  String get typeLabel => 'Tur';

  @override
  String get addBlockAction => 'Blok qo‘shish';

  @override
  String get addStageAction => 'Bosqich qo‘shish';

  @override
  String blockTitle(int number) {
    return '$number-blok';
  }

  @override
  String get blockRepeatLabel => 'Blokni takrorlash';

  @override
  String get stageNameHint => 'Bosqich nomi (ixtiyoriy)';

  @override
  String get programRepeatLabel => 'Butun dasturni takrorlash';

  @override
  String get autoAdvanceLabel => 'Avtomatik davom etish';

  @override
  String get autoAdvanceHint =>
      'O‘chiq bo‘lsa, har bir bosqich oxirida sizni kutadi.';

  @override
  String get previewTitle => 'Ko‘rib chiqish';

  @override
  String totalDurationLabel(String duration) {
    return 'Jami: $duration';
  }

  @override
  String get nameRequired => 'Nom bering.';

  @override
  String get discardChangesTitle => 'O‘zgarishlar bekor qilinsinmi?';

  @override
  String get removeStageAction => 'Bosqichni o‘chirish';

  @override
  String get removeBlockAction => 'Blokni o‘chirish';

  @override
  String get moveUpAction => 'Yuqoriga';

  @override
  String get moveDownAction => 'Pastga';

  @override
  String get startNowAction => 'Hozir boshlash';

  @override
  String get editorIntro =>
      'Dastur — bosqichlar ro‘yxati. Takrorlash uchun bosqichlarni blokka birlashtiring, masalan 40 s ish + 20 s dam × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name tugadi';
  }

  @override
  String get howDidItGo => 'Qanday o‘tdi? (ixtiyoriy, faqat siz uchun)';

  @override
  String get noteHint => 'Izoh qo‘shish';

  @override
  String get closeAction => 'Yopish';

  @override
  String rateValue(int rating) {
    return '5 dan $rating';
  }

  @override
  String get activityTitle => 'Taymerlar tarixi';

  @override
  String get overviewTab => 'Umumiy';

  @override
  String get historyTab => 'Tarix';

  @override
  String get totalTimeLabel => 'Jami vaqt';

  @override
  String get completedLabel => 'Bajarilgan';

  @override
  String get stoppedLabel => 'To‘xtatilgan';

  @override
  String get averageLabel => 'O‘rtacha';

  @override
  String get longestLabel => 'Eng uzun';

  @override
  String get byModeTitle => 'Rejimlar bo‘yicha';

  @override
  String get byCategoryTitle => 'Turkumlar bo‘yicha';

  @override
  String get dailyTitle => '14 kun';

  @override
  String get weeklyTitle => '8 hafta';

  @override
  String get monthlyTitle => '6 oy';

  @override
  String get periodCompareTitle => 'Bu hafta va o‘tgan hafta';

  @override
  String get topProgramsTitle => 'Eng ko‘p ishlatilgan';

  @override
  String get noActivityYet =>
      'Hozircha bo‘sh. Tugagan va to‘xtatilgan taymerlar shu yerda ko‘rinadi.';

  @override
  String get completedFilter => 'Bajarilgan';

  @override
  String get stoppedFilter => 'To‘xtatilgan';

  @override
  String get newestSort => 'Avval yangilari';

  @override
  String get longestSort => 'Avval uzunlari';

  @override
  String get searchHistoryHint => 'Tarixdan qidirish';

  @override
  String get deleteEntryTitle => 'Yozuv o‘chirilsinmi?';

  @override
  String get clearActivityTitle => 'Butun taymerlar tarixi o‘chirilsinmi?';

  @override
  String get clearActivityMessage =>
      'Taymerlar tarixidagi barcha yozuvlar ushbu qurilmadan o‘chiriladi. Fokus sessiyalariga ta’sir qilmaydi.';

  @override
  String get plannedLabel => 'Reja';

  @override
  String get actualLabel => 'Haqiqatda';

  @override
  String get startedLabel => 'Boshlangan';

  @override
  String get endedLabel => 'Tugagan';

  @override
  String get resultLabel => 'Natija';

  @override
  String get stagesLabel => 'Bosqichlar';

  @override
  String get workTimeLabel => 'Ish vaqti';

  @override
  String get exportCsvAction => 'CSV eksport';

  @override
  String get ratingLabel => 'Bahoyingiz';

  @override
  String get noteLabel => 'Izoh';

  @override
  String changeUp(int percent) {
    return 'O‘tgan haftaga nisbatan +$percent%';
  }

  @override
  String changeDown(int percent) {
    return 'O‘tgan haftaga nisbatan −$percent%';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta sessiya',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta yozuvni o‘qib bo‘lmadi va ular o‘tkazib yuborildi.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Ovozlar';

  @override
  String get soundPackLabel => 'Ovozlar to‘plami';

  @override
  String get volumeLabel => 'Ovoz balandligi';

  @override
  String get previewAction => 'Tinglash';

  @override
  String get vibrationSection => 'Tebranish';

  @override
  String get appearanceSection => 'Ko‘rinish';

  @override
  String get ringStyleLabel => 'Progress chizigʻi';

  @override
  String get ringThicknessLabel => 'Chiziq qalinligi';

  @override
  String get digitSizeLabel => 'Raqamlar o‘lchami';

  @override
  String get showHundredthsLabel => 'Sekundomerda yuzdan bir soniyalar';

  @override
  String get reduceMotionLabel => 'Animatsiyani kamaytirish';

  @override
  String get suggestionsSection => 'Takliflar';

  @override
  String get smartSuggestionsLabel =>
      'Ko‘p ishlatiladigan taymerlarni taklif qilish';

  @override
  String get clearSuggestionsAction => 'Takliflar tarixini tozalash';

  @override
  String get dataSection => 'Ma’lumotlar';

  @override
  String get resetToolkitSettings => 'Taymer sozlamalarini tiklash';

  @override
  String get resetToolkitMessage =>
      'Ovozlar, shablonlar va ko‘rinish standart holatga qaytadi. Tarix va dasturlar saqlanadi.';

  @override
  String get deleteActivityAction => 'Taymerlar tarixini o‘chirish';

  @override
  String get soundSystemNote =>
      'Ovozlar telefon ovoz balandligi va ovozsiz / «Bezovta qilmang» rejimiga bo‘ysunadi.';

  @override
  String get vipPackNote => '«Yumshoq» va «Sport» to‘plamlari VIP tarkibida.';

  @override
  String get exportWhatTitle => 'Nimani eksport qilish';

  @override
  String get exportEverything => 'Hammasi';

  @override
  String get exportSettingsOnly => 'Sozlamalar';

  @override
  String get exportPresetsOnly => 'Tezkor shablonlar';

  @override
  String get exportProgramsOnly => 'Dasturlar';

  @override
  String get exportHistoryOnly => 'Tarix';

  @override
  String get exportPeriodLabel => 'Tarix davri';

  @override
  String get periodAll => 'Butun davr';

  @override
  String get periodLast30 => 'Oxirgi 30 kun';

  @override
  String get periodLast7 => 'Oxirgi 7 kun';

  @override
  String get exportSaved => 'Saqlandi.';

  @override
  String get importPreviewTitle => 'Bu fayl import qilinsinmi?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta dastur',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta tarix yozuvi',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Taymer sozlamalari va shablonlar (joriylarini almashtiradi)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta element noto‘g‘ri va o‘tkazib yuboriladi',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Import qilindi: $added, o‘tkazib yuborildi: $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Bu fayl Stillpoint taymerlari eksporti emas yoki shikastlangan.';

  @override
  String get importAction => 'Import';

  @override
  String get nothingToImport => 'Bu faylda import qilinadigan narsa yo‘q.';

  @override
  String get themeMidnight => 'Yarim tun';

  @override
  String get themeAmoled => 'AMOLED qora';

  @override
  String get themeViolet => 'Binafsha';

  @override
  String get themeMono => 'Monoxrom';

  @override
  String get themeMint => 'Yalpiz';

  @override
  String get moreOptions => 'Qo‘shimcha';

  @override
  String get restoreDefaultsAction => 'Standartni tiklash';

  @override
  String get themeSystem => 'Tizimdagidek';

  @override
  String get themeSystemHint =>
      'Signal palitrasi, qurilmadagidek yorugʻ yoki qorongʻi';

  @override
  String endsAt(String time) {
    return '$time da tugaydi';
  }

  @override
  String get moreActions => 'Yana';

  @override
  String get stopAction => 'Toʻxtatish';

  @override
  String get settingsSectionTimer => 'Taymer';

  @override
  String get settingsSectionSound => 'Ovoz va tebranish';

  @override
  String get settingsSectionNotifications => 'Bildirishnomalar';

  @override
  String get settingsSectionAppearance => 'Koʻrinish';

  @override
  String get settingsSectionAbout => 'Ilova haqida';

  @override
  String get timerSettingsHint =>
      'Progress chizigʻi, raqamlar, hodisa ovozlari, maʼlumotlar';

  @override
  String get tapToShowControls => 'Tugmalarni koʻrsatish uchun bosing';

  @override
  String get soundBloom => 'Gullash';

  @override
  String get packSignal => 'Signal';

  @override
  String get finishSoundLabel => 'Tugash signali';

  @override
  String get stageSoundsLabel => 'Bosqich ovozlari';

  @override
  String get stageSoundsHint => 'Boshlash, keyingi bosqich, oxirgi soniyalar';

  @override
  String get perEventSoundsLabel => 'Hodisalar boʻyicha ovozlar';

  @override
  String get strictModeSetting => 'Qat’iy rejim';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Telefonni $seconds soniyadan ko‘proq qo‘lda tutsangiz, sessiya muvaffaqiyatsiz bo‘ladi va vaqti hisoblanmaydi';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Qaytarib qo‘ying: $seconds s';
  }

  @override
  String get strictGraceBody =>
      'Telefonni yana ekrani pastga qaratib qo‘ying, aks holda sessiya muvaffaqiyatsiz bo‘ladi va fokus vaqti yo‘qoladi.';

  @override
  String get strictGiveUp => 'Taslim bo‘lish';

  @override
  String get strictFailedTitle => 'Sessiya muvaffaqiyatsiz';

  @override
  String get strictFailedBody =>
      'Telefon qo‘lingizda juda uzoq qoldi. Bu vaqt statistika va ketma-ketlikka qo‘shilmaydi.';

  @override
  String get reasonFailed => 'Muvaffaqiyatsiz (qat’iy rejim)';

  @override
  String get ambientSoundLabel => 'Fokus ovozi';

  @override
  String get ambientSoundHint =>
      'Fokus paytida yangraydi, tanaffusda to‘xtaydi. Musiqangiz bilan aralashadi.';

  @override
  String get ambientOff => 'O‘chiq';

  @override
  String get ambientRain => 'Yomg‘ir';

  @override
  String get ambientWaves => 'To‘lqinlar';

  @override
  String get ambientFireplace => 'Kamin';

  @override
  String get ambientBrownNoise => 'Jigarrang shovqin';

  @override
  String get ambientPinkNoise => 'Pushti shovqin';

  @override
  String get yearHeatmapTitle => 'Sizning yilingiz';

  @override
  String get yearHeatmapHint =>
      'Har bir katak — bir kun; qanchalik yorqin bo‘lsa, shuncha ko‘p fokus. Binafsha kunlarni ketma-ketlik himoyasi saqlab qolgan.';

  @override
  String get yearHeatmapLocked =>
      'VIP: bir yillik fokus bir qarashda, oylik hisobot va ketma-ketlik himoyasi.';

  @override
  String get exportReport => 'Oylik hisobot (CSV)';

  @override
  String get reportFailed => 'Hisobotni yaratib bo‘lmadi.';

  @override
  String get streakProtected =>
      'Ketma-ketlik himoyasi o‘tkazib yuborilgan kunni saqlab qoldi';

  @override
  String get vipBenefitStats => 'Yil xaritasi va oylik hisobot';

  @override
  String get vipBenefitAmbient =>
      'Fokus ovozlari: yomg‘ir, to‘lqinlar, kamin, shovqin';

  @override
  String get vipBenefitFreeze =>
      'Ketma-ketlik himoyasi: haftasiga bitta o‘tkazib yuborilgan kun kechiriladi';

  @override
  String flipStartingIn(int seconds) {
    return '$seconds soniyadan keyin boshlanadi…';
  }

  @override
  String pickupsCount(int count) {
    return 'Ko‘tarishlar: $count';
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
      other: 'Telefon $countString marta ko‘tarildi',
      zero: 'Telefon bir marta ham ko‘tarilmadi',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Qat’iy rejim';

  @override
  String get restartSession => 'Qaytadan boshlash';

  @override
  String get flipIntroTitle1 => 'Telefonni ekrani pastga qaratib qo‘ying';

  @override
  String get flipIntroBody1 =>
      'Taymer faqat ekran stolga qaragan paytda ishlaydi. Hozir sinab ko‘ring.';

  @override
  String get flipIntroSensorWaiting => 'Ag‘darishingiz kutilmoqda…';

  @override
  String get flipIntroSensorOk => 'Sensor ishlayapti — telefon ekrani pastda';

  @override
  String get flipIntroNoSensor =>
      'Sensor javob bermayapti (kitob g‘ilof uni to‘sib qo‘yishi mumkin). Seanslarni qo‘lda boshlashingiz mumkin.';

  @override
  String get flipIntroTitle2 => 'Ko‘tarsangiz — fokus to‘xtaydi';

  @override
  String get flipIntroBody2 =>
      'Har bir ko‘tarish taymerni to‘xtatadi va hisoblanadi. Telefonni qaytarib qo‘ysangiz, davom etadi.';

  @override
  String get flipIntroTitle3 => 'Nima hisoblanadi';

  @override
  String get flipIntroBody3 =>
      'Statistika va ketma-ketlikka faqat ekrani pastda o‘tgan vaqt yoziladi. Tanaffusda ag‘darish shart emas. Qat’iy rejimda telefonni qaytarishga 10 soniya bor, aks holda seans muvaffaqiyatsiz bo‘ladi.';

  @override
  String get flipIntroDone => 'Tushunarli';

  @override
  String get flipIntroSkip => 'O‘tkazib yuborish';

  @override
  String get flipIntroSetting => 'Ag‘darish qanday ishlaydi';

  @override
  String get flipIntroSettingSubtitle => 'Sensor sinovi bilan qisqa tanishuv';

  @override
  String get breakNoFlip => 'Dam oling — telefonni olsangiz bo‘ladi';
}
