// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'होम';

  @override
  String get focus => 'फ़ोकस';

  @override
  String get stats => 'आँकड़े';

  @override
  String get statsLoadFailed => 'आँकड़े लोड नहीं हो सके।';

  @override
  String get account => 'खाता';

  @override
  String get themes => 'थीम';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get start => 'शुरू करें';

  @override
  String get pause => 'रोकें';

  @override
  String get resume => 'फिर शुरू करें';

  @override
  String get clear => 'रोकें और सेव करें';

  @override
  String get done => 'हो गया';

  @override
  String get today => 'आज';

  @override
  String get week => 'पिछले 7 दिन';

  @override
  String get month => 'महीना';

  @override
  String get allTime => 'कुल';

  @override
  String get recentSessions => 'हाल के सत्र';

  @override
  String get latestSessions => 'नवीनतम सत्र';

  @override
  String get partial => 'अधूरा';

  @override
  String get finished => 'पूरा';

  @override
  String get completed => 'पूरा हुआ';

  @override
  String get freePlan => 'मुफ़्त प्लान';

  @override
  String get free => 'मुफ़्त';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'ध्वनि';

  @override
  String get testSound => 'ध्वनि जाँचें';

  @override
  String get soundSoftBell => 'हल्की घंटी';

  @override
  String get soundDigitalPing => 'डिजिटल पिंग';

  @override
  String get soundCalmChime => 'शांत झंकार';

  @override
  String get soundSilent => 'मौन';

  @override
  String get vibration => 'कंपन';

  @override
  String get keepScreenAwake => 'स्क्रीन चालू रखें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get language => 'भाषा';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'टाइमर';

  @override
  String get breakLabel => 'ब्रेक';

  @override
  String get cycles => 'चक्र';

  @override
  String get chooseTimeDescription => 'समय चुनें और उस पर पूरा ध्यान दें।';

  @override
  String get custom => 'कस्टम';

  @override
  String get customTime => 'कस्टम समय';

  @override
  String get minutesInput => 'मिनट';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get set => 'सेट करें';

  @override
  String get completedTimeEmpty => 'आपका पूरा किया गया समय यहाँ दिखेगा।';

  @override
  String get focusDescription => 'पोमोडोरो चक्र: फ़ोकस का समय, फिर छोटा ब्रेक।';

  @override
  String get sessionPlan => 'सत्र योजना';

  @override
  String cycleProgress(int current, int total) {
    return 'चक्र $current / $total';
  }

  @override
  String get sessionComplete => 'सत्र पूरा हुआ';

  @override
  String get focusComplete => 'फ़ोकस पूरा हुआ';

  @override
  String get statsDescription => 'समय जैसा बीता, वैसा ही। न ज़्यादा, न कम।';

  @override
  String get bestDay => 'सबसे अच्छा दिन';

  @override
  String bestDayWithDate(String date) {
    return 'सबसे अच्छा दिन · $date';
  }

  @override
  String get averagePerActiveDay => 'हर सक्रिय दिन का औसत';

  @override
  String get sessions => 'सत्र';

  @override
  String get partialSessions => 'अधूरे सत्र';

  @override
  String get noSessionsYet => 'अभी कोई सत्र नहीं।';

  @override
  String get flipFocusUser => 'Stillpoint उपयोगकर्ता';

  @override
  String get personalize => 'निजीकरण';

  @override
  String get darkGrey => 'गहरा स्लेटी';

  @override
  String get softLight => 'हल्की रोशनी';

  @override
  String get cleanGrey => 'साफ़ स्लेटी';

  @override
  String get amberGold => 'एम्बर गोल्ड';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'VIP अनलॉक करें';

  @override
  String get vipUnlocked => 'VIP अनलॉक हो गया';

  @override
  String get vipDescriptionReal =>
      'एक बार की ख़रीद। विस्तृत आँकड़े, फ़ोकस ध्वनियाँ, स्ट्रीक सुरक्षा, प्रीमियम थीम, अतिरिक्त ध्वनियाँ और असीमित लेबल खोलती है।';

  @override
  String get vipUnlockedDescription =>
      'साल का हीटमैप और रिपोर्ट आँकड़ों में, फ़ोकस ध्वनियाँ सेटिंग्स → ध्वनि में, थीम पर्सनलाइज़ → थीम में हैं। स्ट्रीक सुरक्षा अपने आप काम करती है।';

  @override
  String get signInToUpgrade =>
      'VIP ख़रीदने के लिए पहले अपने खाते में साइन इन करें।';

  @override
  String get purchasePending => 'ख़रीद पूरी हो रही है...';

  @override
  String get localDataOnly => 'केवल स्थानीय डेटा';

  @override
  String get privacyIntro =>
      'यह नीति बताती है कि Stillpoint मौजूदा संस्करण में डेटा कैसे संभालता है।';

  @override
  String get privacyAccountsOptional =>
      'खाता बनाना वैकल्पिक है। Stillpoint बिना खाते के पूरी तरह ऑफ़लाइन काम करता है।';

  @override
  String get privacyLocalStorage =>
      'टाइमर सत्र, फ़ोकस सत्र, आँकड़े, थीम, भाषा और सेटिंग्स हमेशा पहले डिवाइस पर ही रहती हैं, चाहे खाता हो या न हो।';

  @override
  String get privacyDataStoredOnServer =>
      'अगर आप खाता बनाते हैं, तो सर्वर आपका ईमेल पता, हैश किया हुआ पासवर्ड (कभी भी सादा पासवर्ड नहीं), लेबल सहित आपके टाइमर और फ़ोकस सत्रों का इतिहास, और केवल VIP ख़रीदने पर आपका ख़रीद टोकन, प्रोडक्ट id और एक्सेस स्थिति सहेजता है।';

  @override
  String get privacyBackendSync =>
      'साइन इन होने पर सत्र हमारे सर्वर से सिंक होते हैं, ताकि आपका इतिहास दूसरे डिवाइस पर भी उपलब्ध रहे। यह तभी होता है जब आप स्पष्ट रूप से खाता बनाते हैं या साइन इन करते हैं।';

  @override
  String get privacyAccountDeletion =>
      'आप कभी भी खाता -> खाता हटाएँ से अपना खाता और सर्वर पर उसका सारा डेटा स्थायी रूप से हटा सकते हैं।';

  @override
  String get privacyVipPurchase =>
      'Stillpoint Google Play के ज़रिए एक वैकल्पिक, एक बार की ख़रीद (आजीवन VIP) देता है। भुगतान सीधे Google Play संभालता है — Stillpoint आपके कार्ड का विवरण कभी नहीं देखता। VIP अनलॉक होने से पहले ख़रीद को Google Play के सर्वर से सत्यापित किया जाता है। कोई सदस्यता नहीं है।';

  @override
  String get privacyNoAnalytics =>
      'ऐप में एनालिटिक्स या क्रैश रिपोर्टिंग नहीं है।';

  @override
  String get privacyLocalDeviceApis =>
      'ध्वनि, कंपन, स्क्रीन चालू रखना, सूचनाएँ, होम-स्क्रीन विजेट और मोशन सेंसर (फ़्लिप मोड के लिए) डिवाइस के स्थानीय API का उपयोग करते हैं। मोशन डेटा केवल फ़्लिप मोड वाले सत्र के दौरान पढ़ा जाता है (Android पर स्क्रीन बंद होने पर भी, एक बैकग्राउंड सेवा के ज़रिए जो हमेशा सूचना दिखाती है), डिवाइस पर ही प्रोसेस होता है और कभी सहेजा या भेजा नहीं जाता।';

  @override
  String get privacyFutureFeatures =>
      'अगर कभी एनालिटिक्स या क्रैश रिपोर्टिंग जोड़ी गई, तो यह नीति पहले अपडेट की जाएगी।';

  @override
  String get privacyNoSale => 'ऐप निजी डेटा नहीं बेचता।';

  @override
  String get privacyFutureUpdate =>
      'आप ऐप का डेटा साफ़ करके या ऐप अनइंस्टॉल करके इस डिवाइस का स्थानीय डेटा हटा सकते हैं; यह सर्वर पर खाता हटाने से अलग है।';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
      zero: '0 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'मौजूदा सिलसिला';

  @override
  String get bestStreak => 'सबसे लंबा सिलसिला';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
      zero: '0 दिन',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'दैनिक फ़ोकस समय (30 दिन)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घं',
      one: '1 घं',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours घं $minutes मिनट';
  }

  @override
  String minutesValue(int count) {
    return '$count मिनट';
  }

  @override
  String get customTimeInvalid => '1 से 1440 के बीच कोई संख्या डालें।';

  @override
  String get history => 'इतिहास';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get deleteAll => 'सभी हटाएँ';

  @override
  String get deleteSessionConfirmTitle => 'यह सत्र हटाएँ?';

  @override
  String get deleteSessionConfirmMessage =>
      'यह सत्र आपके स्थानीय इतिहास से हट जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteAllConfirmTitle => 'सभी सत्र हटाएँ?';

  @override
  String get deleteAllConfirmMessage =>
      'टाइमर और फ़ोकस का पूरा स्थानीय इतिहास हट जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get sessionDeleted => 'सत्र हटाया गया';

  @override
  String get allSessionsDeleted => 'सभी सत्र हटाए गए';

  @override
  String get historyEmpty =>
      'अभी कोई सत्र नहीं। पूरे और रोके गए सत्र यहाँ दिखेंगे।';

  @override
  String get historyFilterEmpty => 'इन फ़िल्टर से कोई सत्र मेल नहीं खाता।';

  @override
  String get export => 'एक्सपोर्ट';

  @override
  String get import => 'इंपोर्ट';

  @override
  String get exportSuccess => 'सत्र एक्सपोर्ट हो गए।';

  @override
  String get exportFailed => 'एक्सपोर्ट विफल रहा।';

  @override
  String get importConfirmTitle => 'सत्र इंपोर्ट करें?';

  @override
  String get importConfirmMessage =>
      'चुनी गई फ़ाइल के सत्र आपके स्थानीय इतिहास में जोड़े जाएँगे। पहले से मौजूद सत्र (id के अनुसार) छोड़ दिए जाएँगे।';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported सत्र इंपोर्ट हुए',
      one: '1 सत्र इंपोर्ट हुआ',
      zero: 'कोई नया सत्र इंपोर्ट नहीं हुआ',
    );
    return '$_temp0, $skipped छोड़े गए।';
  }

  @override
  String get importFailed => 'इंपोर्ट विफल रहा।';

  @override
  String get importCancelled => 'इंपोर्ट रद्द किया गया।';

  @override
  String get addPreset => 'प्रीसेट जोड़ें';

  @override
  String get presetAlreadyExists => 'यह प्रीसेट पहले से मौजूद है।';

  @override
  String get presetRemoved => 'प्रीसेट हटाया गया।';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String get resumeSessionTitle => 'अपना सत्र जारी रखें?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint को एक अधूरा सत्र मिला जो पिछली बार सेव नहीं हुआ था।';

  @override
  String get resumeAction => 'जारी रखें';

  @override
  String get discardAction => 'छोड़ें';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get createAccount => 'खाता बनाएँ';

  @override
  String get alreadyHaveAccount => 'पहले से खाता है? साइन इन करें';

  @override
  String get needAccount => 'खाता नहीं है? बनाएँ';

  @override
  String signedInAs(String email) {
    return '$email के रूप में साइन इन';
  }

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get accountSyncNote =>
      'अब से सेव किए गए सत्र आपके सभी डिवाइस पर आपके खाते से सिंक होंगे।';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountConfirmTitle => 'अपना खाता हटाएँ?';

  @override
  String get deleteAccountConfirmMessage =>
      'इससे आपका खाता और सर्वर पर सहेजे सभी सत्र स्थायी रूप से हट जाएँगे। इस डिवाइस का स्थानीय इतिहास तब तक नहीं हटेगा जब तक आप उसे इतिहास से भी साफ़ न करें। पुष्टि के लिए अपना पासवर्ड डालें।';

  @override
  String get accountDeleted => 'खाता हटाया गया।';

  @override
  String get notifTimerRunningTitle => 'टाइमर चल रहा है';

  @override
  String get notifFocusRunningTitle => 'फ़ोकस जारी है';

  @override
  String get notifBreakRunningTitle => 'ब्रेक जारी है';

  @override
  String get notifRunningBody => 'Stillpoint पर लौटने के लिए टैप करें';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'फ़ोकस ब्लॉक $cycle / $total पूरा';
  }

  @override
  String get notifBreakStartedBody =>
      'ब्रेक का समय: उठें, स्ट्रेच करें, साँस लें।';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'ब्रेक ख़त्म: फ़ोकस ब्लॉक $cycle / $total';
  }

  @override
  String get notifFocusStartedBody => 'फ़ोन को उल्टा रखें और फिर से जुट जाएँ।';

  @override
  String get notifFinishedTitle => 'सत्र पूरा हुआ';

  @override
  String get notifFinishedBody => 'बढ़िया! आपका फ़ोकस समय सेव हो गया।';

  @override
  String get reminderTitle => 'फ़ोकस का समय';

  @override
  String get reminderBody => 'आज का एक छोटा फ़ोकस सत्र आदत को बनाए रखता है।';

  @override
  String reminderGoalBody(int minutes) {
    return 'आज का लक्ष्य: $minutes मिनट फ़ोकस।';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'अपना $days दिन का सिलसिला जारी रखें!',
      one: 'अपना 1 दिन का सिलसिला जारी रखें!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'सत्र सूचनाएँ';

  @override
  String get notificationsSettingSubtitle =>
      'ऐप बैकग्राउंड में हो तब उलटी गिनती और अलर्ट';

  @override
  String get exactAlarmsSetting => 'सटीक अलर्ट';

  @override
  String get exactAlarmsOn => 'अलर्ट ठीक समय पर आते हैं';

  @override
  String get exactAlarmsOff =>
      'अनुमति दें ताकि बैटरी सेवर अलर्ट में देरी न करे';

  @override
  String get exactAlarmDialogTitle => 'अलर्ट बिल्कुल समय पर';

  @override
  String get exactAlarmDialogBody =>
      'बैटरी बचाने के लिए Android सत्र ख़त्म होने के अलर्ट में कुछ मिनट की देरी कर सकता है। समय पर बजने के लिए Stillpoint को \"अलार्म और रिमाइंडर\" की अनुमति दें।';

  @override
  String get allowAction => 'अनुमति दें';

  @override
  String get notNowAction => 'अभी नहीं';

  @override
  String get flipModeSetting => 'पलटें और फ़ोकस करें';

  @override
  String get flipModeSettingSubtitle =>
      'फ़ोन उल्टा रखने पर शुरू होता है, उठाने पर रुक जाता है';

  @override
  String get dailyGoalSetting => 'दैनिक लक्ष्य';

  @override
  String get dailyGoalOff => 'बंद';

  @override
  String get remindersSetting => 'दैनिक रिमाइंडर';

  @override
  String get reminderTimeSetting => 'रिमाइंडर का समय';

  @override
  String get flipToStartTitle => 'अपना फ़ोन उल्टा रखें';

  @override
  String get flipToStartBody =>
      'जैसे ही स्क्रीन मेज़ की ओर होगी, टाइमर शुरू हो जाएगा।';

  @override
  String get startWithoutFlip => 'बिना पलटे शुरू करें';

  @override
  String get phonePickedUpTitle => 'फ़ोन उठाया गया';

  @override
  String get phonePickedUpBody =>
      'फ़ोकस रुका हुआ है। जारी रखने के लिए फ़ोन को फिर से उल्टा रखें।';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रुकावटें',
      one: '1 रुकावट',
      zero: 'कोई रुकावट नहीं',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$goal में से $done मिनट';
  }

  @override
  String get goalReached => 'लक्ष्य पूरा!';

  @override
  String goalRemaining(int minutes) {
    return '$minutes मिनट बाकी';
  }

  @override
  String focusedTodayValue(int minutes) {
    return 'आज $minutes मिनट फ़ोकस';
  }

  @override
  String get setDailyGoal => 'दैनिक लक्ष्य तय करें';

  @override
  String get tagLabel => 'लेबल';

  @override
  String get tagNone => 'कोई लेबल नहीं';

  @override
  String get tagWork => 'काम';

  @override
  String get tagStudy => 'पढ़ाई';

  @override
  String get tagReading => 'पठन';

  @override
  String get addTag => 'नया लेबल';

  @override
  String get tagNameHint => 'लेबल का नाम';

  @override
  String get tagDuplicate => 'यह लेबल पहले से मौजूद है';

  @override
  String get tagInvalid => '1 से 24 अक्षर डालें';

  @override
  String tagLimitReached(int limit) {
    return 'मुफ़्त संस्करण में अधिकतम $limit लेबल हैं। VIP यह सीमा हटाता है।';
  }

  @override
  String removeTagTitle(String name) {
    return 'लेबल \"$name\" हटाएँ?';
  }

  @override
  String get removeTagMessage => 'पिछले सत्रों का लेबल बना रहेगा।';

  @override
  String get removeAction => 'हटाएँ';

  @override
  String get byTagTitle => 'लेबल के अनुसार';

  @override
  String get achievementsTitle => 'उपलब्धियाँ';

  @override
  String achievementUnlocked(String name) {
    return 'उपलब्धि अनलॉक: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$total में से $unlocked';
  }

  @override
  String get achFirstFocus => 'पहला फ़ोकस';

  @override
  String get achFirstFocusDesc => 'अपना पहला सत्र पूरा करें';

  @override
  String get achSessions10 => 'वार्म-अप';

  @override
  String get achSessions10Desc => '10 सत्र पूरे करें';

  @override
  String get achSessions50 => 'निरंतरता';

  @override
  String get achSessions50Desc => '50 सत्र पूरे करें';

  @override
  String get achSessions100 => 'शतकवीर';

  @override
  String get achSessions100Desc => '100 सत्र पूरे करें';

  @override
  String get achHours1 => 'पहला घंटा';

  @override
  String get achHours1Desc => 'कुल 1 घंटा फ़ोकस करें';

  @override
  String get achHours10 => 'दस घंटे';

  @override
  String get achHours10Desc => 'कुल 10 घंटे फ़ोकस करें';

  @override
  String get achHours50 => 'गहरी डुबकी';

  @override
  String get achHours50Desc => 'कुल 50 घंटे फ़ोकस करें';

  @override
  String get achHours100 => 'फ़ोकस मास्टर';

  @override
  String get achHours100Desc => 'कुल 100 घंटे फ़ोकस करें';

  @override
  String get achStreak3 => 'लय में';

  @override
  String get achStreak3Desc => 'लगातार 3 दिन फ़ोकस करें';

  @override
  String get achStreak7 => 'पूरा हफ़्ता';

  @override
  String get achStreak7Desc => 'लगातार 7 दिन फ़ोकस करें';

  @override
  String get achStreak30 => 'अजेय';

  @override
  String get achStreak30Desc => 'लगातार 30 दिन फ़ोकस करें';

  @override
  String get achDeepWork => 'गहन काम';

  @override
  String get achDeepWorkDesc => '60 मिनट या उससे लंबा एक सत्र पूरा करें';

  @override
  String get achEarlyBird => 'सुबह का पंछी';

  @override
  String get achEarlyBirdDesc => 'सुबह 9 बजे से पहले एक सत्र पूरा करें';

  @override
  String get achNightOwl => 'रात का उल्लू';

  @override
  String get achNightOwlDesc => 'रात 10 बजे के बाद एक सत्र पूरा करें';

  @override
  String get achGoalWeek => 'लक्ष्य साधक';

  @override
  String get achGoalWeekDesc => '7 दिन अपना दैनिक लक्ष्य पूरा करें';

  @override
  String get shareWeek => 'मेरा हफ़्ता शेयर करें';

  @override
  String get shareAction => 'शेयर करें';

  @override
  String get shareCardTitle => 'मेरा फ़ोकस हफ़्ता';

  @override
  String get shareCardFooter => 'Stillpoint · पोमोडोरो और फ़ोकस टाइमर';

  @override
  String shareText(String hours) {
    return 'Stillpoint में मेरा फ़ोकस हफ़्ता: $hours। आप भी आज़माएँ:';
  }

  @override
  String get shareFailed => 'अभी शेयर नहीं हो सका';

  @override
  String get forestNight => 'जंगल की रात';

  @override
  String get oceanDeep => 'गहरा समुद्र';

  @override
  String get soundSingingBowl => 'सिंगिंग बाउल';

  @override
  String get soundWoodBlock => 'लकड़ी का ब्लॉक';

  @override
  String get vipOnly => 'VIP के साथ उपलब्ध';

  @override
  String get vipBenefitThemes => '3 प्रीमियम थीम';

  @override
  String get vipBenefitSounds => '2 अतिरिक्त समाप्ति ध्वनियाँ';

  @override
  String get vipBenefitTags => 'असीमित सत्र लेबल';

  @override
  String widgetStart(int minutes) {
    return '$minutes मिनट शुरू करें';
  }

  @override
  String get restorePurchases => 'खरीदारी पुनर्स्थापित करें';

  @override
  String get vipPendingPayment =>
      'भुगतान लंबित है। Google की पुष्टि होते ही VIP खुल जाएगा।';

  @override
  String get vipNotFound => 'इस Google खाते में VIP खरीद नहीं मिली।';

  @override
  String upgradeToVipPrice(String price) {
    return 'VIP खोलें · $price';
  }

  @override
  String get storeUnavailable => 'इस डिवाइस पर Google Play उपलब्ध नहीं है।';

  @override
  String get vipUnavailable => 'VIP अभी खरीद के लिए उपलब्ध नहीं है।';

  @override
  String get vipOneTime => 'एक बार की खरीद। कोई सदस्यता नहीं।';

  @override
  String get purchaseFailed => 'खरीदारी पूरी नहीं हुई।';

  @override
  String get modeCountdown => 'टाइमर';

  @override
  String get modeStopwatch => 'स्टॉपवॉच';

  @override
  String get modePomodoro => 'पोमोडोरो';

  @override
  String get modeInterval => 'इंटरवल';

  @override
  String get modeMulti => 'मल्टी-टाइमर';

  @override
  String get modeScenario => 'रूटीन';

  @override
  String get stageTimer => 'टाइमर';

  @override
  String get stagePrepare => 'तैयार हो जाएँ';

  @override
  String get stageWork => 'काम';

  @override
  String get stageRest => 'आराम';

  @override
  String get stageLongRest => 'लंबा ब्रेक';

  @override
  String get stageCooldown => 'कूल-डाउन';

  @override
  String get stageWarmUp => 'वार्म-अप';

  @override
  String get stageLearn => 'सीखना';

  @override
  String get stageReview => 'दोहराना';

  @override
  String get stageSet => 'सेट';

  @override
  String get stageInhale => 'साँस लें';

  @override
  String get stageHold => 'रोकें';

  @override
  String get stageExhale => 'साँस छोड़ें';

  @override
  String get stageSettle => 'स्थिर हों';

  @override
  String get stageMeditate => 'ध्यान';

  @override
  String get stageReturn => 'वापस आएँ';

  @override
  String get stageStretch => 'स्ट्रेचिंग';

  @override
  String get stagePlanDay => 'दिन की योजना';

  @override
  String get stageRead => 'पढ़ना';

  @override
  String get stageRound => 'राउंड';

  @override
  String get categoryWork => 'काम';

  @override
  String get categoryStudy => 'पढ़ाई';

  @override
  String get categorySport => 'खेल';

  @override
  String get categoryCooking => 'खाना बनाना';

  @override
  String get categoryRest => 'आराम';

  @override
  String get categorySleep => 'नींद';

  @override
  String get categoryMeditation => 'ध्यान';

  @override
  String get categoryGames => 'गेम';

  @override
  String get categoryHome => 'घर';

  @override
  String get categoryOther => 'अन्य';

  @override
  String get statusReady => 'तैयार';

  @override
  String get statusRunning => 'चल रहा है';

  @override
  String get statusPaused => 'रुका हुआ';

  @override
  String get statusWaiting => 'आपका इंतज़ार';

  @override
  String get statusFinished => 'समाप्त';

  @override
  String get reasonCompleted => 'पूरा हुआ';

  @override
  String get reasonStopped => 'पहले रोका गया';

  @override
  String get tplPomodoro => 'क्लासिक पोमोडोरो';

  @override
  String get tplPomodoroDesc =>
      '5 मिनट के ब्रेक के साथ 4 × 25 मिनट काम, फिर 15 मिनट ब्रेक';

  @override
  String get tplDeepWork => 'गहन काम';

  @override
  String get tplDeepWorkDesc => '10 मिनट के ब्रेक के साथ 3 × 50 मिनट फ़ोकस';

  @override
  String get tplStudy => 'पढ़ाई सत्र';

  @override
  String get tplStudyDesc => '45 मिनट के 3 ब्लॉक और 15 मिनट दोहराना';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'वार्म-अप, 40 से. काम / 20 से. आराम के 10 राउंड, कूल-डाउन';

  @override
  String get tplTabata => 'टबाटा';

  @override
  String get tplTabataDesc => '20 से. पूरी ताक़त / 10 से. आराम के 8 राउंड';

  @override
  String get tplStrength => 'स्ट्रेंथ सेट';

  @override
  String get tplStrengthDesc =>
      '90 से. आराम के साथ 5 सेट; हर सेट के बाद इंतज़ार करता है';

  @override
  String get tplEggs => 'उबले अंडे';

  @override
  String get tplEggsDesc => 'मध्यम उबले; एक मिनट पहले याद दिलाना';

  @override
  String get tplTea => 'चाय';

  @override
  String get tplPasta => 'पास्ता';

  @override
  String get tplBreathing => 'बॉक्स ब्रीदिंग';

  @override
  String get tplBreathingDesc =>
      'साँस लें, रोकें, छोड़ें, रोकें — हर एक 4 से., 8 राउंड';

  @override
  String get tplMeditation => 'ध्यान';

  @override
  String get tplMeditationDesc => 'सहज शुरुआत और अंत के साथ 10 मिनट';

  @override
  String get tplNap => 'पावर नैप';

  @override
  String get tplNapDesc => 'ताज़ा जागने के लिए 20 मिनट';

  @override
  String get tplSleep => 'सोने से पहले';

  @override
  String get tplSleepDesc => 'सोने से पहले आराम के लिए 30 मिनट';

  @override
  String get tplMorning => 'सुबह का रूटीन';

  @override
  String get tplMorningDesc => 'स्ट्रेचिंग, दिन की योजना, पढ़ना';

  @override
  String get tplGameRounds => 'गेम राउंड';

  @override
  String get tplGameRoundsDesc => '3 मिनट के 3 राउंड; राउंड के बीच इंतज़ार';

  @override
  String get tplCleaning => 'जल्दी सफ़ाई';

  @override
  String get tplCleaningDesc => '15 मिनट की ध्यान से सफ़ाई';

  @override
  String timeRemaining(String time) {
    return '$time बाकी';
  }

  @override
  String elapsedTime(String time) {
    return '$time बीते';
  }

  @override
  String get resetAction => 'रीसेट';

  @override
  String get resetTimerTitle => 'यह टाइमर रीसेट करें?';

  @override
  String get resetTimerMessage =>
      'यह शुरुआत पर लौट आएगा। अब तक का समय इतिहास में सहेजा जाएगा।';

  @override
  String get finishAction => 'समाप्त करें';

  @override
  String get finishTimerTitle => 'अभी समाप्त करें?';

  @override
  String get finishTimerMessage =>
      'टाइमर रुक जाएगा और इतिहास में पहले रोका गया के रूप में सहेजा जाएगा।';

  @override
  String get nextAction => 'अगला';

  @override
  String get repeatAction => 'दोहराएँ';

  @override
  String get lapAction => 'लैप';

  @override
  String get minusMinute => '−1 मिनट';

  @override
  String get plusMinute => '+1 मिनट';

  @override
  String get plusFiveMinutes => '+5 मिनट';

  @override
  String get skipStage => 'छोड़ें';

  @override
  String get fullscreen => 'फ़ुल स्क्रीन';

  @override
  String get exitFullscreen => 'फ़ुल स्क्रीन से बाहर';

  @override
  String get holdToReset => 'रीसेट करने के लिए दबाकर रखें';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'सत्र $current / $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count सत्र पूरे';
  }

  @override
  String roundOf(int current, int total) {
    return 'राउंड $current / $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'चक्र $current / $total';
  }

  @override
  String cycleNumber(int current) {
    return 'चक्र $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'अगला: $name, $duration';
  }

  @override
  String get overallProgress => 'कुल प्रगति';

  @override
  String totalLeft(String time) {
    return 'कुल $time बाकी';
  }

  @override
  String lapNumber(int number) {
    return 'लैप $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लैप',
      one: '1 लैप',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'लैप';

  @override
  String get lapTotal => 'कुल';

  @override
  String get lapDiff => 'अंतर';

  @override
  String get lapBest => 'सबसे अच्छा';

  @override
  String get lapWorst => 'सबसे धीमा';

  @override
  String get lapAverage => 'औसत';

  @override
  String get noLapsYet => 'बीच के समय दर्ज करने के लिए लैप दबाएँ।';

  @override
  String get sortByNumber => 'नंबर से क्रमबद्ध करें';

  @override
  String get sortByLapTime => 'लैप समय से क्रमबद्ध करें';

  @override
  String get copyAction => 'कॉपी करें';

  @override
  String get copied => 'कॉपी हो गया';

  @override
  String get renameAction => 'नाम बदलें';

  @override
  String get timerNameHint => 'नाम (वैकल्पिक)';

  @override
  String get save => 'सहेजें';

  @override
  String get ok => 'ठीक है';

  @override
  String get timerGone => 'यह टाइमर अब नहीं चल रहा है।';

  @override
  String get tooManyTimers => 'बहुत ज़्यादा टाइमर। पहले समाप्त टाइमर हटाएँ।';

  @override
  String durationSeconds(int count) {
    return '$count से.';
  }

  @override
  String get unitHours => 'घंटे';

  @override
  String get unitMinutes => 'मिनट';

  @override
  String get unitSeconds => 'सेकंड';

  @override
  String get increase => 'बढ़ाएँ';

  @override
  String get decrease => 'घटाएँ';

  @override
  String get tapToType => 'अवधि टाइप करने के लिए टैप करें';

  @override
  String get enterDuration => 'अवधि दर्ज करें';

  @override
  String get typeDigits => 'अंक टाइप करें';

  @override
  String get keypadHint => 'अंक दाईं ओर से भरते हैं: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'साफ़ करें';

  @override
  String get deleteDigit => 'अंक मिटाएँ';

  @override
  String timerDoneTitle(String name) {
    return '$name पूरा हुआ';
  }

  @override
  String get timerDoneBody => 'दोहराने, बढ़ाने या बंद करने के लिए ऐप खोलें।';

  @override
  String stageEndedTitle(String name) {
    return '$name: चरण समाप्त';
  }

  @override
  String get stageWaitingBody => 'जारी रखने के लिए ऐप में अगला दबाएँ।';

  @override
  String get nextStageStarted => 'अगला चरण शुरू हुआ';

  @override
  String get packMinimal => 'मिनिमल';

  @override
  String get packDigital => 'डिजिटल';

  @override
  String get packSoft => 'कोमल';

  @override
  String get packSport => 'स्पोर्ट';

  @override
  String get eventStart => 'शुरुआत';

  @override
  String get eventWarning => 'अंत से पहले चेतावनी';

  @override
  String get eventLastSeconds => 'आख़िरी 3 सेकंड';

  @override
  String get eventFinish => 'समाप्ति';

  @override
  String get eventWorkStart => 'काम शुरू';

  @override
  String get eventRestStart => 'आराम शुरू';

  @override
  String get ringThin => 'पतला';

  @override
  String get ringThick => 'मोटा';

  @override
  String get ringDouble => 'दोहरा';

  @override
  String get ringMinimal => 'मिनिमल';

  @override
  String get ringGlow => 'चमक';

  @override
  String get timersTab => 'टाइमर';

  @override
  String get activeSessionsAction => 'सक्रिय टाइमर';

  @override
  String get libraryAction => 'लाइब्रेरी';

  @override
  String get historyStatsAction => 'टाइमर इतिहास और आँकड़े';

  @override
  String get timerSettingsAction => 'टाइमर सेटिंग';

  @override
  String get importExportAction => 'इंपोर्ट / एक्सपोर्ट';

  @override
  String get newTimerAction => 'नया टाइमर';

  @override
  String get quickPresetsTitle => 'त्वरित प्रीसेट';

  @override
  String get editPresetsAction => 'संपादित करें';

  @override
  String get addPresetAction => 'प्रीसेट जोड़ें';

  @override
  String get presetLabelHint => 'लेबल (वैकल्पिक)';

  @override
  String get presetLimitReached => 'आप 30 प्रीसेट तक रख सकते हैं।';

  @override
  String get suggestedTitle => 'आपके लिए';

  @override
  String suggestionReason(int count) {
    return '$count बार शुरू किया';
  }

  @override
  String get suggestionsExplain =>
      'सुझाव केवल यहाँ शुरू किए गए टाइमर से बनते हैं और इसी डिवाइस पर रहते हैं।';

  @override
  String get nameLabel => 'नाम';

  @override
  String get categoryLabel => 'श्रेणी';

  @override
  String get repeatLabel => 'दोहराएँ';

  @override
  String get repeatOnce => 'एक बार';

  @override
  String repeatTimes(int count) {
    return '$count बार';
  }

  @override
  String get repeatForever => 'रोकने तक';

  @override
  String get warningsLabel => 'अंत से पहले चेतावनी दें';

  @override
  String get customWarning => 'कस्टम…';

  @override
  String get setDurationFirst => 'पहले अवधि सेट करें।';

  @override
  String get pomodoroWorkLabel => 'काम';

  @override
  String get pomodoroShortLabel => 'छोटा ब्रेक';

  @override
  String get pomodoroLongLabel => 'लंबा ब्रेक';

  @override
  String get pomodoroBeforeLongLabel => 'लंबे ब्रेक से पहले सत्र';

  @override
  String get pomodoroCyclesLabel => 'चक्र';

  @override
  String get autoStartNextLabel => 'अगला चरण अपने आप शुरू करें';

  @override
  String get projectLabel => 'प्रोजेक्ट';

  @override
  String get taskLabel => 'मौजूदा काम';

  @override
  String todayWork(String duration) {
    return 'आज: $duration काम';
  }

  @override
  String get skipBreakAction => 'ब्रेक छोड़ें';

  @override
  String get endCycleAction => 'चक्र समाप्त करें';

  @override
  String get workoutsTitle => 'वर्कआउट';

  @override
  String get newWorkoutAction => 'नया वर्कआउट';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चरण',
      one: '1 चरण',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'रोकने तक दोहराता है';

  @override
  String get multiEmpty =>
      'अभी कोई टाइमर नहीं। साथ-साथ चलाने के लिए कई जोड़ें — हर एक स्वतंत्र है।';

  @override
  String get addTimerAction => 'टाइमर जोड़ें';

  @override
  String get searchTimersHint => 'टाइमर खोजें';

  @override
  String get pauseAllAction => 'सभी रोकें';

  @override
  String get colorLabel => 'रंग';

  @override
  String get showAllTimers => 'सेटअप पर लौटें';

  @override
  String get currentTimerTitle => 'मौजूदा टाइमर';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और टाइमर चल रहे हैं',
      one: '1 और टाइमर चल रहा है',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'सक्रिय टाइमर';

  @override
  String get noActiveTimers => 'अभी कुछ नहीं चल रहा।';

  @override
  String nextToFinish(String name, String time) {
    return 'सबसे पहले ख़त्म: $name, $time में';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running चल रहे · $paused रुके';
  }

  @override
  String get sortByEndTime => 'समाप्ति समय से क्रमबद्ध करें';

  @override
  String get groupByCategory => 'श्रेणी के अनुसार समूह';

  @override
  String get clearFinishedAction => 'समाप्त हटाएँ';

  @override
  String get libraryTitle => 'लाइब्रेरी';

  @override
  String get templatesTitle => 'टेम्पलेट';

  @override
  String get myProgramsTitle => 'मेरे प्रोग्राम';

  @override
  String get favoritesTitle => 'पसंदीदा';

  @override
  String get allFilter => 'सभी';

  @override
  String get searchProgramsHint => 'नाम से खोजें';

  @override
  String get newProgramAction => 'नया प्रोग्राम';

  @override
  String get editAction => 'संपादित करें';

  @override
  String get duplicateAction => 'डुप्लिकेट';

  @override
  String deleteProgramTitle(String name) {
    return '“$name” हटाएँ?';
  }

  @override
  String get deleteProgramMessage => 'इससे पहले से चल रहे टाइमर चलते रहेंगे।';

  @override
  String get addFavoriteAction => 'पसंदीदा में जोड़ें';

  @override
  String get removeFavoriteAction => 'पसंदीदा से हटाएँ';

  @override
  String copyName(String name) {
    return '$name (कॉपी)';
  }

  @override
  String get emptyLibrary => 'कुछ नहीं मिला। दूसरी खोज या श्रेणी आज़माएँ।';

  @override
  String get saveAsProgramAction => 'प्रोग्राम के रूप में सहेजें';

  @override
  String get programSaved => 'आपकी लाइब्रेरी में सहेजा गया';

  @override
  String get moveAction => 'श्रेणी बदलें';

  @override
  String get editorNewTitle => 'नया प्रोग्राम';

  @override
  String get editorEditTitle => 'प्रोग्राम संपादित करें';

  @override
  String get descriptionLabel => 'विवरण';

  @override
  String get iconLabel => 'आइकन';

  @override
  String get typeLabel => 'प्रकार';

  @override
  String get addBlockAction => 'ब्लॉक जोड़ें';

  @override
  String get addStageAction => 'चरण जोड़ें';

  @override
  String blockTitle(int number) {
    return 'ब्लॉक $number';
  }

  @override
  String get blockRepeatLabel => 'ब्लॉक दोहराएँ';

  @override
  String get stageNameHint => 'चरण का नाम (वैकल्पिक)';

  @override
  String get programRepeatLabel => 'पूरा प्रोग्राम दोहराएँ';

  @override
  String get autoAdvanceLabel => 'अपने आप जारी रखें';

  @override
  String get autoAdvanceHint =>
      'बंद होने पर यह हर चरण के अंत में आपका इंतज़ार करता है।';

  @override
  String get previewTitle => 'पूर्वावलोकन';

  @override
  String totalDurationLabel(String duration) {
    return 'कुल: $duration';
  }

  @override
  String get nameRequired => 'नाम दें।';

  @override
  String get discardChangesTitle => 'बदलाव छोड़ें?';

  @override
  String get removeStageAction => 'चरण हटाएँ';

  @override
  String get removeBlockAction => 'ब्लॉक हटाएँ';

  @override
  String get moveUpAction => 'ऊपर ले जाएँ';

  @override
  String get moveDownAction => 'नीचे ले जाएँ';

  @override
  String get startNowAction => 'अभी शुरू करें';

  @override
  String get editorIntro =>
      'प्रोग्राम चरणों की सूची है। दोहराने के लिए चरणों को ब्लॉक में रखें, जैसे 40 से. काम + 20 से. आराम × 10।';

  @override
  String timerFinishedTitle(String name) {
    return '$name पूरा हुआ';
  }

  @override
  String get howDidItGo => 'कैसा रहा? (वैकल्पिक, सिर्फ़ आपके लिए)';

  @override
  String get noteHint => 'नोट जोड़ें';

  @override
  String get closeAction => 'बंद करें';

  @override
  String rateValue(int rating) {
    return '5 में से $rating';
  }

  @override
  String get activityTitle => 'टाइमर इतिहास';

  @override
  String get overviewTab => 'सारांश';

  @override
  String get historyTab => 'इतिहास';

  @override
  String get totalTimeLabel => 'कुल समय';

  @override
  String get completedLabel => 'पूरे हुए';

  @override
  String get stoppedLabel => 'पहले रोके गए';

  @override
  String get averageLabel => 'औसत';

  @override
  String get longestLabel => 'सबसे लंबा';

  @override
  String get byModeTitle => 'मोड के अनुसार';

  @override
  String get byCategoryTitle => 'श्रेणी के अनुसार';

  @override
  String get dailyTitle => '14 दिन';

  @override
  String get weeklyTitle => '8 सप्ताह';

  @override
  String get monthlyTitle => '6 महीने';

  @override
  String get periodCompareTitle => 'यह सप्ताह बनाम पिछला सप्ताह';

  @override
  String get topProgramsTitle => 'सबसे ज़्यादा इस्तेमाल';

  @override
  String get noActivityYet =>
      'अभी कुछ नहीं। समाप्त और रोके गए टाइमर यहाँ दिखेंगे।';

  @override
  String get completedFilter => 'पूरे हुए';

  @override
  String get stoppedFilter => 'रोके गए';

  @override
  String get newestSort => 'सबसे नए';

  @override
  String get longestSort => 'सबसे लंबे';

  @override
  String get searchHistoryHint => 'इतिहास खोजें';

  @override
  String get deleteEntryTitle => 'यह प्रविष्टि हटाएँ?';

  @override
  String get clearActivityTitle => 'पूरा टाइमर इतिहास हटाएँ?';

  @override
  String get clearActivityMessage =>
      'इस डिवाइस से टाइमर इतिहास की सभी प्रविष्टियाँ हट जाएँगी। फ़ोकस सत्रों पर असर नहीं पड़ेगा।';

  @override
  String get plannedLabel => 'योजना';

  @override
  String get actualLabel => 'वास्तविक';

  @override
  String get startedLabel => 'शुरू';

  @override
  String get endedLabel => 'समाप्त';

  @override
  String get resultLabel => 'परिणाम';

  @override
  String get stagesLabel => 'चरण';

  @override
  String get workTimeLabel => 'काम का समय';

  @override
  String get exportCsvAction => 'CSV एक्सपोर्ट करें';

  @override
  String get ratingLabel => 'आपकी रेटिंग';

  @override
  String get noteLabel => 'नोट';

  @override
  String changeUp(int percent) {
    return 'पिछले सप्ताह से +$percent%';
  }

  @override
  String changeDown(int percent) {
    return 'पिछले सप्ताह से −$percent%';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्र',
      one: '1 सत्र',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रविष्टियाँ पढ़ी नहीं जा सकीं और छोड़ दी गईं।',
      one: '1 प्रविष्टि पढ़ी नहीं जा सकी और छोड़ दी गई।',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'ध्वनियाँ';

  @override
  String get soundPackLabel => 'ध्वनि सेट';

  @override
  String get volumeLabel => 'आवाज़';

  @override
  String get previewAction => 'सुनें';

  @override
  String get vibrationSection => 'कंपन';

  @override
  String get appearanceSection => 'रूप';

  @override
  String get ringStyleLabel => 'प्रगति पट्टी';

  @override
  String get ringThicknessLabel => 'पट्टी की मोटाई';

  @override
  String get digitSizeLabel => 'अंकों का आकार';

  @override
  String get showHundredthsLabel => 'स्टॉपवॉच पर सेकंड के सौवें भाग';

  @override
  String get reduceMotionLabel => 'एनिमेशन कम करें';

  @override
  String get suggestionsSection => 'सुझाव';

  @override
  String get smartSuggestionsLabel => 'अक्सर इस्तेमाल होने वाले टाइमर सुझाएँ';

  @override
  String get clearSuggestionsAction => 'सुझाव इतिहास साफ़ करें';

  @override
  String get dataSection => 'डेटा';

  @override
  String get resetToolkitSettings => 'टाइमर सेटिंग रीसेट करें';

  @override
  String get resetToolkitMessage =>
      'ध्वनियाँ, प्रीसेट और रूप डिफ़ॉल्ट पर लौट आएँगे। इतिहास और प्रोग्राम बने रहेंगे।';

  @override
  String get deleteActivityAction => 'टाइमर इतिहास हटाएँ';

  @override
  String get soundSystemNote =>
      'ध्वनियाँ फ़ोन की आवाज़ और साइलेंट / परेशान न करें मोड का पालन करती हैं।';

  @override
  String get vipPackNote => 'कोमल और स्पोर्ट सेट VIP का हिस्सा हैं।';

  @override
  String get exportWhatTitle => 'क्या एक्सपोर्ट करें';

  @override
  String get exportEverything => 'सब कुछ';

  @override
  String get exportSettingsOnly => 'सेटिंग';

  @override
  String get exportPresetsOnly => 'त्वरित प्रीसेट';

  @override
  String get exportProgramsOnly => 'प्रोग्राम';

  @override
  String get exportHistoryOnly => 'इतिहास';

  @override
  String get exportPeriodLabel => 'इतिहास की अवधि';

  @override
  String get periodAll => 'पूरा समय';

  @override
  String get periodLast30 => 'पिछले 30 दिन';

  @override
  String get periodLast7 => 'पिछले 7 दिन';

  @override
  String get exportSaved => 'सहेजा गया।';

  @override
  String get importPreviewTitle => 'यह फ़ाइल इंपोर्ट करें?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रोग्राम',
      one: '1 प्रोग्राम',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इतिहास प्रविष्टियाँ',
      one: '1 इतिहास प्रविष्टि',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'टाइमर सेटिंग और प्रीसेट (मौजूदा की जगह लेंगे)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम अमान्य हैं और छोड़े जाएँगे',
      one: '1 आइटम अमान्य है और छोड़ा जाएगा',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'इंपोर्ट हुए $added, छोड़े गए $skipped।';
  }

  @override
  String get importInvalidFile =>
      'यह फ़ाइल Stillpoint टाइमर एक्सपोर्ट नहीं है या खराब है।';

  @override
  String get importAction => 'इंपोर्ट करें';

  @override
  String get nothingToImport => 'इस फ़ाइल में इंपोर्ट करने लायक कुछ नहीं है।';

  @override
  String get themeMidnight => 'आधी रात';

  @override
  String get themeAmoled => 'AMOLED काला';

  @override
  String get themeViolet => 'बैंगनी';

  @override
  String get themeMono => 'मोनोक्रोम';

  @override
  String get themeMint => 'मिंट';

  @override
  String get moreOptions => 'और विकल्प';

  @override
  String get restoreDefaultsAction => 'डिफ़ॉल्ट वापस लाएँ';

  @override
  String get themeSystem => 'सिस्टम जैसा';

  @override
  String get themeSystemHint => 'Signal पैलेट, डिवाइस के अनुसार हल्का या गहरा';

  @override
  String endsAt(String time) {
    return '$time पर समाप्त';
  }

  @override
  String get moreActions => 'और';

  @override
  String get stopAction => 'रोकें';

  @override
  String get settingsSectionTimer => 'टाइमर';

  @override
  String get settingsSectionSound => 'ध्वनि और कंपन';

  @override
  String get settingsSectionNotifications => 'सूचनाएँ';

  @override
  String get settingsSectionAppearance => 'रूप';

  @override
  String get settingsSectionAbout => 'ऐप के बारे में';

  @override
  String get timerSettingsHint => 'प्रगति पट्टी, अंक, घटना ध्वनियाँ, डेटा';

  @override
  String get tapToShowControls => 'नियंत्रण दिखाने के लिए टैप करें';

  @override
  String get soundBloom => 'खिलना';

  @override
  String get packSignal => 'सिग्नल';

  @override
  String get finishSoundLabel => 'समाप्ति ध्वनि';

  @override
  String get stageSoundsLabel => 'चरण ध्वनियाँ';

  @override
  String get stageSoundsHint => 'शुरुआत, अगला चरण, आखिरी सेकंड';

  @override
  String get perEventSoundsLabel => 'हर घटना की ध्वनि';

  @override
  String get strictModeSetting => 'सख़्त मोड';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'फ़ोन $seconds सेकंड से ज़्यादा हाथ में रहा तो सत्र विफल हो जाएगा और उसका समय नहीं गिना जाएगा';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'वापस रखें: $seconds सेकंड';
  }

  @override
  String get strictGraceBody =>
      'फ़ोन को फिर से उल्टा रखें, वरना यह सत्र विफल हो जाएगा और फ़ोकस का समय खो जाएगा।';

  @override
  String get strictGiveUp => 'हार मानें';

  @override
  String get strictFailedTitle => 'सत्र विफल';

  @override
  String get strictFailedBody =>
      'फ़ोन बहुत देर तक आपके हाथ में रहा। यह समय आँकड़ों और लगातार दिनों में नहीं गिना जाएगा।';

  @override
  String get reasonFailed => 'विफल (सख़्त मोड)';

  @override
  String get ambientSoundLabel => 'फ़ोकस ध्वनि';

  @override
  String get ambientSoundHint =>
      'फ़ोकस के दौरान बजती है, ब्रेक में रुक जाती है। आपके संगीत के साथ मिल जाती है।';

  @override
  String get ambientOff => 'बंद';

  @override
  String get ambientRain => 'बारिश';

  @override
  String get ambientWaves => 'लहरें';

  @override
  String get ambientFireplace => 'अलाव';

  @override
  String get ambientBrownNoise => 'ब्राउन नॉइज़';

  @override
  String get ambientPinkNoise => 'पिंक नॉइज़';

  @override
  String get yearHeatmapTitle => 'आपका साल';

  @override
  String get yearHeatmapHint =>
      'हर खाना एक दिन है; जितना चमकीला, उतना ज़्यादा फ़ोकस। बैंगनी दिन स्ट्रीक सुरक्षा ने बचाए।';

  @override
  String get yearHeatmapLocked =>
      'VIP: एक नज़र में साल भर का फ़ोकस, मासिक रिपोर्ट और स्ट्रीक सुरक्षा।';

  @override
  String get exportReport => 'मासिक रिपोर्ट (CSV)';

  @override
  String get reportFailed => 'रिपोर्ट नहीं बन सकी।';

  @override
  String get streakProtected => 'स्ट्रीक सुरक्षा ने छूटा हुआ दिन बचाया';

  @override
  String get vipBenefitStats => 'साल का हीटमैप और मासिक रिपोर्ट';

  @override
  String get vipBenefitAmbient => 'फ़ोकस ध्वनियाँ: बारिश, लहरें, अलाव, नॉइज़';

  @override
  String get vipBenefitFreeze => 'स्ट्रीक सुरक्षा: हफ़्ते में एक छूटा दिन माफ़';

  @override
  String flipStartingIn(int seconds) {
    return '$seconds सेकंड में शुरू…';
  }

  @override
  String pickupsCount(int count) {
    return 'उठाया गया: $count';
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
      other: 'फ़ोन $countString बार उठाया',
      one: 'फ़ोन एक बार उठाया',
      zero: 'फ़ोन एक बार भी नहीं उठाया',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'सख़्त मोड';

  @override
  String get restartSession => 'फिर से शुरू करें';

  @override
  String get flipIntroTitle1 => 'फ़ोन को स्क्रीन नीचे करके रखें';

  @override
  String get flipIntroBody1 =>
      'टाइमर तभी चलता है जब स्क्रीन मेज़ की ओर हो। अभी आज़माएँ।';

  @override
  String get flipIntroSensorWaiting => 'फ़ोन पलटने का इंतज़ार…';

  @override
  String get flipIntroSensorOk => 'सेंसर काम कर रहा है — फ़ोन उल्टा रखा है';

  @override
  String get flipIntroNoSensor =>
      'सेंसर जवाब नहीं दे रहा (फ़्लिप कवर उसे ढक सकता है)। आप फिर भी सत्र हाथ से शुरू कर सकते हैं।';

  @override
  String get flipIntroTitle2 => 'उठाया — फ़ोकस रुका';

  @override
  String get flipIntroBody2 =>
      'हर बार उठाने पर टाइमर रुकता है और गिना जाता है। फ़ोन वापस रखें, टाइमर चलता रहेगा।';

  @override
  String get flipIntroTitle3 => 'क्या गिना जाता है';

  @override
  String get flipIntroBody3 =>
      'आँकड़ों और लगातार दिनों में सिर्फ़ उल्टा रखा समय गिना जाता है। ब्रेक में पलटना ज़रूरी नहीं। सख़्त मोड में फ़ोन वापस रखने के लिए 10 सेकंड हैं, वरना सत्र विफल हो जाता है।';

  @override
  String get flipIntroDone => 'समझ गया';

  @override
  String get flipIntroSkip => 'छोड़ें';

  @override
  String get flipIntroSetting => 'फ़ोन पलटना कैसे काम करता है';

  @override
  String get flipIntroSettingSubtitle => 'सेंसर जाँच के साथ छोटा परिचय';

  @override
  String get breakNoFlip => 'आराम करें — फ़ोन इस्तेमाल कर सकते हैं';
}
