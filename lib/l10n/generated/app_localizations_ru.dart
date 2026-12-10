// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Главная';

  @override
  String get focus => 'Фокус';

  @override
  String get stats => 'Статистика';

  @override
  String get statsLoadFailed => 'Не удалось загрузить статистику.';

  @override
  String get account => 'Аккаунт';

  @override
  String get themes => 'Темы';

  @override
  String get settings => 'Настройки';

  @override
  String get start => 'Начать';

  @override
  String get pause => 'Пауза';

  @override
  String get resume => 'Продолжить';

  @override
  String get clear => 'Остановить и сохранить';

  @override
  String get done => 'Готово';

  @override
  String get today => 'Сегодня';

  @override
  String get week => 'Последние 7 дней';

  @override
  String get month => 'Месяц';

  @override
  String get allTime => 'Всё время';

  @override
  String get recentSessions => 'Недавние сессии';

  @override
  String get latestSessions => 'Последние сессии';

  @override
  String get partial => 'Частично';

  @override
  String get finished => 'Завершено';

  @override
  String get completed => 'Выполнено';

  @override
  String get freePlan => 'Бесплатный план';

  @override
  String get free => 'БЕСПЛАТНО';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Звук';

  @override
  String get testSound => 'Проверить звук';

  @override
  String get soundSoftBell => 'Мягкий колокольчик';

  @override
  String get soundDigitalPing => 'Цифровой сигнал';

  @override
  String get soundCalmChime => 'Спокойный перезвон';

  @override
  String get soundSilent => 'Без звука';

  @override
  String get vibration => 'Вибрация';

  @override
  String get keepScreenAwake => 'Не выключать экран';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get language => 'Язык';

  @override
  String get systemDefault => 'Системный язык';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Таймер';

  @override
  String get breakLabel => 'Отдых';

  @override
  String get cycles => 'Циклы';

  @override
  String get chooseTimeDescription =>
      'Выберите время и полностью сосредоточьтесь на нём.';

  @override
  String get custom => 'Своё';

  @override
  String get customTime => 'Своё время';

  @override
  String get minutesInput => 'Минуты';

  @override
  String get cancel => 'Отмена';

  @override
  String get set => 'Выбрать';

  @override
  String get completedTimeEmpty => 'Здесь появится выполненное вами время.';

  @override
  String get focusDescription =>
      'Циклы Помодоро: время фокуса, затем короткий перерыв.';

  @override
  String get sessionPlan => 'План сессии';

  @override
  String cycleProgress(int current, int total) {
    return 'Цикл $current из $total';
  }

  @override
  String get sessionComplete => 'Сессия завершена';

  @override
  String get focusComplete => 'Фокус завершён';

  @override
  String get statsDescription => 'Только факты о потраченном времени.';

  @override
  String get bestDay => 'Лучший день';

  @override
  String bestDayWithDate(String date) {
    return 'Лучший день · $date';
  }

  @override
  String get averagePerActiveDay => 'Среднее за активный день';

  @override
  String get sessions => 'Сессии';

  @override
  String get partialSessions => 'Частичные сессии';

  @override
  String get noSessionsYet => 'Сессий пока нет.';

  @override
  String get flipFocusUser => 'Пользователь Stillpoint';

  @override
  String get personalize => 'Персонализация';

  @override
  String get darkGrey => 'Тёмно-серая';

  @override
  String get softLight => 'Мягкая светлая';

  @override
  String get cleanGrey => 'Чистая серая';

  @override
  String get amberGold => 'Янтарно-золотая';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'Открыть VIP';

  @override
  String get vipUnlocked => 'VIP открыт';

  @override
  String get vipDescriptionReal =>
      'Разовая покупка. Открывает подробную статистику, звуки фокуса, защиту серии, премиум-темы, дополнительные звуки и неограниченные метки.';

  @override
  String get vipUnlockedDescription =>
      'Карта года и отчёт — в Статистике, звуки фокуса — в Настройках → Звук, темы — в Персонализации → Темы. Защита серии работает сама.';

  @override
  String get signInToUpgrade => 'Сначала войдите в аккаунт, чтобы купить VIP.';

  @override
  String get purchasePending => 'Завершаем покупку…';

  @override
  String get localDataOnly => 'Только локальные данные';

  @override
  String get privacyIntro =>
      'Эта политика описывает работу Stillpoint с данными в текущей бете.';

  @override
  String get privacyAccountsOptional =>
      'Создание аккаунта необязательно. Stillpoint полностью работает и без него, в офлайн-режиме.';

  @override
  String get privacyLocalStorage =>
      'Сессии таймера, сессии фокуса, статистика, тема, язык и настройки всегда сначала остаются на устройстве пользователя, независимо от наличия аккаунта.';

  @override
  String get privacyDataStoredOnServer =>
      'Если вы создаёте аккаунт, сервер хранит ваш адрес электронной почты, хешированный пароль (никогда не пароль в открытом виде), историю сессий таймера и фокуса вместе с метками сессий и — только при покупке VIP — токен покупки, идентификатор товара и статус доступа.';

  @override
  String get privacyBackendSync =>
      'Сессии при входе в аккаунт синхронизируются с нашим сервером, чтобы история была доступна при входе на другом устройстве. Это происходит только после того, как вы явно создали аккаунт или вошли в него.';

  @override
  String get privacyAccountDeletion =>
      'Вы можете в любой момент навсегда удалить свой аккаунт и все данные на сервере в разделе Аккаунт → Удалить аккаунт.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint предлагает одну опциональную разовую покупку (пожизненный VIP) через Google Play. Google Play обрабатывает платёж напрямую — Stillpoint никогда не видит данные вашей карты. Покупка проверяется на серверах Google Play перед разблокировкой VIP. Подписок нет.';

  @override
  String get privacyNoAnalytics =>
      'В приложении нет аналитики или отправки отчётов о сбоях.';

  @override
  String get privacyLocalDeviceApis =>
      'Звук, вибрация, удержание экрана, уведомления, виджет главного экрана и датчик движения (для режима переворота) используют локальные API устройства. Данные датчика читаются только во время сессии в режиме переворота (на Android — и при выключенном экране, через фоновую службу, которая всегда показывает уведомление), обрабатываются на устройстве и никогда не сохраняются и не передаются.';

  @override
  String get privacyFutureFeatures =>
      'Если когда-нибудь появятся аналитика или отчёты о сбоях, эта политика будет сначала обновлена.';

  @override
  String get privacyNoSale => 'Приложение не продаёт персональные данные.';

  @override
  String get privacyFutureUpdate =>
      'Локальные данные на этом устройстве можно удалить через очистку данных приложения или его удаление; это отдельно от удаления аккаунта на сервере.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      many: '$count мин',
      few: '$count мин',
      one: '$count мин',
      zero: '0 мин',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Текущая серия';

  @override
  String get bestStreak => 'Лучшая серия';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
      zero: '0 дней',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Фокус по дням (30 дней)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч',
      many: '$count ч',
      few: '$count ч',
      one: '$count ч',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String minutesValue(int count) {
    return '$count мин';
  }

  @override
  String get customTimeInvalid => 'Введите число от 1 до 1440.';

  @override
  String get history => 'История';

  @override
  String get viewAll => 'Показать все';

  @override
  String get delete => 'Удалить';

  @override
  String get deleteAll => 'Удалить все';

  @override
  String get deleteSessionConfirmTitle => 'Удалить эту сессию?';

  @override
  String get deleteSessionConfirmMessage =>
      'Сессия будет удалена из локальной истории. Это действие нельзя отменить.';

  @override
  String get deleteAllConfirmTitle => 'Удалить все сессии?';

  @override
  String get deleteAllConfirmMessage =>
      'Вся локальная история таймера и фокуса будет удалена. Это действие нельзя отменить.';

  @override
  String get sessionDeleted => 'Сессия удалена';

  @override
  String get allSessionsDeleted => 'Все сессии удалены';

  @override
  String get historyEmpty =>
      'Сессий пока нет. Завершённые и остановленные сессии появятся здесь.';

  @override
  String get historyFilterEmpty => 'Нет сессий, подходящих под фильтры.';

  @override
  String get export => 'Экспорт';

  @override
  String get import => 'Импорт';

  @override
  String get exportSuccess => 'Сессии экспортированы.';

  @override
  String get exportFailed => 'Не удалось экспортировать.';

  @override
  String get importConfirmTitle => 'Импортировать сессии?';

  @override
  String get importConfirmMessage =>
      'Сессии из выбранного файла будут добавлены к локальной истории. Уже существующие (по id) будут пропущены.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported',
      zero: '0',
    );
    return 'Импортировано: $_temp0, пропущено: $skipped.';
  }

  @override
  String get importFailed => 'Не удалось импортировать.';

  @override
  String get importCancelled => 'Импорт отменён.';

  @override
  String get addPreset => 'Добавить пресет';

  @override
  String get presetAlreadyExists => 'Такой пресет уже есть.';

  @override
  String get presetRemoved => 'Пресет удалён.';

  @override
  String get undo => 'Отменить';

  @override
  String get resumeSessionTitle => 'Продолжить сессию?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint нашёл незавершённую сессию, которая не была сохранена в прошлый раз.';

  @override
  String get resumeAction => 'Продолжить';

  @override
  String get discardAction => 'Отклонить';

  @override
  String get email => 'Электронная почта';

  @override
  String get password => 'Пароль';

  @override
  String get signIn => 'Войти';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт? Войти';

  @override
  String get needAccount => 'Нет аккаунта? Создать';

  @override
  String signedInAs(String email) {
    return 'Вы вошли как $email';
  }

  @override
  String get signOut => 'Выйти';

  @override
  String get accountSyncNote =>
      'Сохранённые сессии теперь будут синхронизироваться с вашим аккаунтом на всех устройствах.';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountConfirmTitle => 'Удалить ваш аккаунт?';

  @override
  String get deleteAccountConfirmMessage =>
      'Это навсегда удалит ваш аккаунт и все сессии, хранящиеся на сервере. Локальная история на этом устройстве не затрагивается, если вы отдельно не удалите её в разделе «История». Введите пароль для подтверждения.';

  @override
  String get accountDeleted => 'Аккаунт удалён.';

  @override
  String get notifTimerRunningTitle => 'Таймер идёт';

  @override
  String get notifFocusRunningTitle => 'Идёт фокус';

  @override
  String get notifBreakRunningTitle => 'Идёт перерыв';

  @override
  String get notifRunningBody => 'Нажмите, чтобы вернуться во Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Фокус-блок $cycle из $total завершён';
  }

  @override
  String get notifBreakStartedBody =>
      'Время перерыва: встаньте, разомнитесь, подышите.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Перерыв окончен: фокус-блок $cycle из $total';
  }

  @override
  String get notifFocusStartedBody =>
      'Переверните телефон экраном вниз и продолжайте.';

  @override
  String get notifFinishedTitle => 'Сессия завершена';

  @override
  String get notifFinishedBody => 'Отличная работа! Время фокуса сохранено.';

  @override
  String get reminderTitle => 'Время сфокусироваться';

  @override
  String get reminderBody => 'Короткая сессия сегодня поддержит привычку.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Цель на сегодня: $minutes мин фокуса.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Не прерывайте серию: $days дня!',
      many: 'Не прерывайте серию: $days дней!',
      few: 'Не прерывайте серию: $days дня!',
      one: 'Не прерывайте серию: $days день!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Уведомления о сессии';

  @override
  String get notificationsSettingSubtitle =>
      'Отсчёт и сигналы, когда приложение свёрнуто';

  @override
  String get exactAlarmsSetting => 'Точные сигналы';

  @override
  String get exactAlarmsOn => 'Сигналы приходят точно вовремя';

  @override
  String get exactAlarmsOff =>
      'Разрешите, чтобы экономия батареи не задерживала сигналы';

  @override
  String get exactAlarmDialogTitle => 'Сигналы точно вовремя';

  @override
  String get exactAlarmDialogBody =>
      'Ради экономии батареи Android может задержать сигнал об окончании сессии на несколько минут. Разрешите Stillpoint «Будильники и напоминания», чтобы сигнал звучал вовремя.';

  @override
  String get allowAction => 'Разрешить';

  @override
  String get notNowAction => 'Не сейчас';

  @override
  String get flipModeSetting => 'Переверни и фокусируйся';

  @override
  String get flipModeSettingSubtitle =>
      'Старт, когда телефон лежит экраном вниз; пауза, если его поднять';

  @override
  String get dailyGoalSetting => 'Дневная цель';

  @override
  String get dailyGoalOff => 'Выкл.';

  @override
  String get remindersSetting => 'Ежедневное напоминание';

  @override
  String get reminderTimeSetting => 'Время напоминания';

  @override
  String get flipToStartTitle => 'Переверните телефон экраном вниз';

  @override
  String get flipToStartBody =>
      'Таймер запустится, как только экран окажется на столе.';

  @override
  String get startWithoutFlip => 'Начать без переворота';

  @override
  String get phonePickedUpTitle => 'Телефон поднят';

  @override
  String get phonePickedUpBody =>
      'Фокус на паузе. Переверните телефон обратно, чтобы продолжить.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прерывания',
      many: '$count прерываний',
      few: '$count прерывания',
      one: '$count прерывание',
      zero: 'Без прерываний',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done из $goal мин';
  }

  @override
  String get goalReached => 'Цель выполнена!';

  @override
  String goalRemaining(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String focusedTodayValue(int minutes) {
    return 'Сегодня $minutes мин фокуса';
  }

  @override
  String get setDailyGoal => 'Задать дневную цель';

  @override
  String get tagLabel => 'Метка';

  @override
  String get tagNone => 'Без метки';

  @override
  String get tagWork => 'Работа';

  @override
  String get tagStudy => 'Учёба';

  @override
  String get tagReading => 'Чтение';

  @override
  String get addTag => 'Новая метка';

  @override
  String get tagNameHint => 'Название метки';

  @override
  String get tagDuplicate => 'Такая метка уже есть';

  @override
  String get tagInvalid => 'Введите от 1 до 24 символов';

  @override
  String tagLimitReached(int limit) {
    return 'В бесплатной версии до $limit меток. VIP снимает ограничение.';
  }

  @override
  String removeTagTitle(String name) {
    return 'Удалить метку «$name»?';
  }

  @override
  String get removeTagMessage => 'У прошлых сессий метка сохранится.';

  @override
  String get removeAction => 'Удалить';

  @override
  String get byTagTitle => 'По меткам';

  @override
  String get achievementsTitle => 'Достижения';

  @override
  String achievementUnlocked(String name) {
    return 'Достижение открыто: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked из $total';
  }

  @override
  String get achFirstFocus => 'Первый фокус';

  @override
  String get achFirstFocusDesc => 'Завершите первую сессию';

  @override
  String get achSessions10 => 'Разогрев';

  @override
  String get achSessions10Desc => 'Завершите 10 сессий';

  @override
  String get achSessions50 => 'Постоянство';

  @override
  String get achSessions50Desc => 'Завершите 50 сессий';

  @override
  String get achSessions100 => 'Центурион';

  @override
  String get achSessions100Desc => 'Завершите 100 сессий';

  @override
  String get achHours1 => 'Первый час';

  @override
  String get achHours1Desc => 'Наберите 1 час фокуса';

  @override
  String get achHours10 => 'Десять часов';

  @override
  String get achHours10Desc => 'Наберите 10 часов фокуса';

  @override
  String get achHours50 => 'Глубокое погружение';

  @override
  String get achHours50Desc => 'Наберите 50 часов фокуса';

  @override
  String get achHours100 => 'Мастер фокуса';

  @override
  String get achHours100Desc => 'Наберите 100 часов фокуса';

  @override
  String get achStreak3 => 'В ритме';

  @override
  String get achStreak3Desc => 'Фокусируйтесь 3 дня подряд';

  @override
  String get achStreak7 => 'Неделя без пропусков';

  @override
  String get achStreak7Desc => 'Фокусируйтесь 7 дней подряд';

  @override
  String get achStreak30 => 'Неудержимый';

  @override
  String get achStreak30Desc => 'Фокусируйтесь 30 дней подряд';

  @override
  String get achDeepWork => 'Глубокая работа';

  @override
  String get achDeepWorkDesc => 'Завершите одну сессию от 60 минут';

  @override
  String get achEarlyBird => 'Ранняя пташка';

  @override
  String get achEarlyBirdDesc => 'Завершите сессию до 9 утра';

  @override
  String get achNightOwl => 'Сова';

  @override
  String get achNightOwlDesc => 'Завершите сессию после 22:00';

  @override
  String get achGoalWeek => 'Целеустремлённость';

  @override
  String get achGoalWeekDesc => 'Выполните дневную цель 7 дней';

  @override
  String get shareWeek => 'Поделиться неделей';

  @override
  String get shareAction => 'Поделиться';

  @override
  String get shareCardTitle => 'Моя неделя фокуса';

  @override
  String get shareCardFooter => 'Stillpoint · таймер Помодоро и фокуса';

  @override
  String shareText(String hours) {
    return 'Моя неделя фокуса во Stillpoint: $hours. Попробуйте:';
  }

  @override
  String get shareFailed => 'Не удалось поделиться';

  @override
  String get forestNight => 'Лесная ночь';

  @override
  String get oceanDeep => 'Глубина океана';

  @override
  String get soundSingingBowl => 'Поющая чаша';

  @override
  String get soundWoodBlock => 'Деревянный блок';

  @override
  String get vipOnly => 'Доступно с VIP';

  @override
  String get vipBenefitThemes => '3 премиум-темы';

  @override
  String get vipBenefitSounds => '2 дополнительных звука завершения';

  @override
  String get vipBenefitTags => 'Неограниченные метки сессий';

  @override
  String widgetStart(int minutes) {
    return 'Старт $minutes мин';
  }

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get vipPendingPayment =>
      'Оплата ожидается. VIP откроется сам, как только Google её подтвердит.';

  @override
  String get vipNotFound => 'Покупка VIP не найдена в этом аккаунте Google.';

  @override
  String upgradeToVipPrice(String price) {
    return 'Открыть VIP · $price';
  }

  @override
  String get storeUnavailable => 'Google Play недоступен на этом устройстве.';

  @override
  String get vipUnavailable => 'VIP пока недоступен для покупки.';

  @override
  String get vipOneTime => 'Разовая покупка. Без подписки.';

  @override
  String get purchaseFailed => 'Покупка не прошла.';

  @override
  String get modeCountdown => 'Таймер';

  @override
  String get modeStopwatch => 'Секундомер';

  @override
  String get modePomodoro => 'Помодоро';

  @override
  String get modeInterval => 'Интервалы';

  @override
  String get modeMulti => 'Мульти-таймер';

  @override
  String get modeScenario => 'Сценарий';

  @override
  String get stageTimer => 'Таймер';

  @override
  String get stagePrepare => 'Подготовка';

  @override
  String get stageWork => 'Работа';

  @override
  String get stageRest => 'Отдых';

  @override
  String get stageLongRest => 'Длинный перерыв';

  @override
  String get stageCooldown => 'Заминка';

  @override
  String get stageWarmUp => 'Разминка';

  @override
  String get stageLearn => 'Изучение';

  @override
  String get stageReview => 'Повторение';

  @override
  String get stageSet => 'Подход';

  @override
  String get stageInhale => 'Вдох';

  @override
  String get stageHold => 'Задержка';

  @override
  String get stageExhale => 'Выдох';

  @override
  String get stageSettle => 'Настрой';

  @override
  String get stageMeditate => 'Медитация';

  @override
  String get stageReturn => 'Возвращение';

  @override
  String get stageStretch => 'Растяжка';

  @override
  String get stagePlanDay => 'План на день';

  @override
  String get stageRead => 'Чтение';

  @override
  String get stageRound => 'Раунд';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryStudy => 'Учёба';

  @override
  String get categorySport => 'Спорт';

  @override
  String get categoryCooking => 'Кухня';

  @override
  String get categoryRest => 'Отдых';

  @override
  String get categorySleep => 'Сон';

  @override
  String get categoryMeditation => 'Медитация';

  @override
  String get categoryGames => 'Игры';

  @override
  String get categoryHome => 'Дом';

  @override
  String get categoryOther => 'Другое';

  @override
  String get statusReady => 'Готов';

  @override
  String get statusRunning => 'Идёт';

  @override
  String get statusPaused => 'На паузе';

  @override
  String get statusWaiting => 'Ждёт вас';

  @override
  String get statusFinished => 'Завершён';

  @override
  String get reasonCompleted => 'Выполнено';

  @override
  String get reasonStopped => 'Остановлено досрочно';

  @override
  String get tplPomodoro => 'Классический Помодоро';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 мин работы с перерывами по 5 мин, затем перерыв 15 мин';

  @override
  String get tplDeepWork => 'Глубокая работа';

  @override
  String get tplDeepWorkDesc => '3 × 50 мин фокуса с перерывами по 10 мин';

  @override
  String get tplStudy => 'Учебная сессия';

  @override
  String get tplStudyDesc => '3 блока по 45 мин и 15 мин на повторение';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Разминка, 10 раундов 40 с работы / 20 с отдыха, заминка';

  @override
  String get tplTabata => 'Табата';

  @override
  String get tplTabataDesc => '8 раундов: 20 с на максимум / 10 с отдыха';

  @override
  String get tplStrength => 'Силовые подходы';

  @override
  String get tplStrengthDesc =>
      '5 подходов с отдыхом 90 с; после каждого подхода ждёт вас';

  @override
  String get tplEggs => 'Варёные яйца';

  @override
  String get tplEggsDesc => 'В мешочек; напоминание за минуту';

  @override
  String get tplTea => 'Чай';

  @override
  String get tplPasta => 'Паста';

  @override
  String get tplBreathing => 'Квадратное дыхание';

  @override
  String get tplBreathingDesc =>
      'Вдох, задержка, выдох, задержка — по 4 с, 8 раундов';

  @override
  String get tplMeditation => 'Медитация';

  @override
  String get tplMeditationDesc => '10 минут с мягким началом и завершением';

  @override
  String get tplNap => 'Короткий сон';

  @override
  String get tplNapDesc => '20 минут, чтобы проснуться бодрым';

  @override
  String get tplSleep => 'Перед сном';

  @override
  String get tplSleepDesc => '30 минут, чтобы расслабиться перед сном';

  @override
  String get tplMorning => 'Утренний распорядок';

  @override
  String get tplMorningDesc => 'Растяжка, план на день, чтение';

  @override
  String get tplGameRounds => 'Игровые раунды';

  @override
  String get tplGameRoundsDesc => '3 раунда по 3 мин; ждёт между раундами';

  @override
  String get tplCleaning => 'Быстрая уборка';

  @override
  String get tplCleaningDesc => '15 минут сосредоточенной уборки';

  @override
  String timeRemaining(String time) {
    return 'Осталось $time';
  }

  @override
  String elapsedTime(String time) {
    return 'Прошло $time';
  }

  @override
  String get resetAction => 'Сбросить';

  @override
  String get resetTimerTitle => 'Сбросить таймер?';

  @override
  String get resetTimerMessage =>
      'Он вернётся к началу. Уже прошедшее время сохранится в истории.';

  @override
  String get finishAction => 'Завершить';

  @override
  String get finishTimerTitle => 'Завершить сейчас?';

  @override
  String get finishTimerMessage =>
      'Таймер остановится и сохранится в истории как остановленный досрочно.';

  @override
  String get nextAction => 'Далее';

  @override
  String get repeatAction => 'Повторить';

  @override
  String get lapAction => 'Круг';

  @override
  String get minusMinute => '−1 мин';

  @override
  String get plusMinute => '+1 мин';

  @override
  String get plusFiveMinutes => '+5 мин';

  @override
  String get skipStage => 'Пропустить';

  @override
  String get fullscreen => 'Полный экран';

  @override
  String get exitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get holdToReset => 'Нажмите и удерживайте, чтобы сбросить';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Сессия $current из $total';
  }

  @override
  String pomodoroDone(int count) {
    return 'Завершено сессий: $count';
  }

  @override
  String roundOf(int current, int total) {
    return 'Раунд $current из $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Цикл $current из $total';
  }

  @override
  String cycleNumber(int current) {
    return 'Цикл $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Далее: $name, $duration';
  }

  @override
  String get overallProgress => 'Общий прогресс';

  @override
  String totalLeft(String time) {
    return 'Всего осталось $time';
  }

  @override
  String lapNumber(int number) {
    return 'Круг $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count круга',
      many: '$count кругов',
      few: '$count круга',
      one: '$count круг',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Круг';

  @override
  String get lapTotal => 'Всего';

  @override
  String get lapDiff => 'Разница';

  @override
  String get lapBest => 'Лучший';

  @override
  String get lapWorst => 'Худший';

  @override
  String get lapAverage => 'Среднее';

  @override
  String get noLapsYet => 'Нажмите «Круг», чтобы записать промежуточное время.';

  @override
  String get sortByNumber => 'Сортировать по номеру';

  @override
  String get sortByLapTime => 'Сортировать по времени круга';

  @override
  String get copyAction => 'Копировать';

  @override
  String get copied => 'Скопировано';

  @override
  String get renameAction => 'Переименовать';

  @override
  String get timerNameHint => 'Название (необязательно)';

  @override
  String get save => 'Сохранить';

  @override
  String get ok => 'ОК';

  @override
  String get timerGone => 'Этот таймер больше не работает.';

  @override
  String get tooManyTimers =>
      'Слишком много таймеров. Сначала уберите завершённые.';

  @override
  String durationSeconds(int count) {
    return '$count с';
  }

  @override
  String get unitHours => 'часы';

  @override
  String get unitMinutes => 'мин';

  @override
  String get unitSeconds => 'сек';

  @override
  String get increase => 'Увеличить';

  @override
  String get decrease => 'Уменьшить';

  @override
  String get tapToType => 'Нажмите, чтобы ввести время';

  @override
  String get enterDuration => 'Введите время';

  @override
  String get typeDigits => 'Введите цифры';

  @override
  String get keypadHint => 'Цифры заполняются справа: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Очистить';

  @override
  String get deleteDigit => 'Стереть цифру';

  @override
  String timerDoneTitle(String name) {
    return '$name: готово';
  }

  @override
  String get timerDoneBody =>
      'Откройте приложение, чтобы повторить, продлить или закрыть.';

  @override
  String stageEndedTitle(String name) {
    return '$name: этап завершён';
  }

  @override
  String get stageWaitingBody =>
      'Нажмите «Далее» в приложении, чтобы продолжить.';

  @override
  String get nextStageStarted => 'Начался следующий этап';

  @override
  String get packMinimal => 'Минималистичный';

  @override
  String get packDigital => 'Цифровой';

  @override
  String get packSoft => 'Мягкий';

  @override
  String get packSport => 'Спортивный';

  @override
  String get eventStart => 'Старт';

  @override
  String get eventWarning => 'Предупреждение перед концом';

  @override
  String get eventLastSeconds => 'Последние 3 секунды';

  @override
  String get eventFinish => 'Завершение';

  @override
  String get eventWorkStart => 'Начало работы';

  @override
  String get eventRestStart => 'Начало отдыха';

  @override
  String get ringThin => 'Тонкое';

  @override
  String get ringThick => 'Толстое';

  @override
  String get ringDouble => 'Двойное';

  @override
  String get ringMinimal => 'Минимальное';

  @override
  String get ringGlow => 'Свечение';

  @override
  String get timersTab => 'Таймеры';

  @override
  String get activeSessionsAction => 'Активные таймеры';

  @override
  String get libraryAction => 'Библиотека';

  @override
  String get historyStatsAction => 'История и статистика таймеров';

  @override
  String get timerSettingsAction => 'Настройки таймеров';

  @override
  String get importExportAction => 'Импорт / экспорт';

  @override
  String get newTimerAction => 'Новый таймер';

  @override
  String get quickPresetsTitle => 'Быстрые пресеты';

  @override
  String get editPresetsAction => 'Изменить';

  @override
  String get addPresetAction => 'Добавить пресет';

  @override
  String get presetLabelHint => 'Подпись (необязательно)';

  @override
  String get presetLimitReached => 'Можно хранить до 30 пресетов.';

  @override
  String get suggestedTitle => 'Для вас';

  @override
  String suggestionReason(int count) {
    return 'Запускали $count раз';
  }

  @override
  String get suggestionsExplain =>
      'Подсказки строятся только по таймерам, запущенным здесь, и хранятся на этом устройстве.';

  @override
  String get nameLabel => 'Название';

  @override
  String get categoryLabel => 'Категория';

  @override
  String get repeatLabel => 'Повтор';

  @override
  String get repeatOnce => 'Один раз';

  @override
  String repeatTimes(int count) {
    return '$count раз';
  }

  @override
  String get repeatForever => 'До остановки';

  @override
  String get warningsLabel => 'Предупредить до конца';

  @override
  String get customWarning => 'Своё…';

  @override
  String get setDurationFirst => 'Сначала задайте время.';

  @override
  String get pomodoroWorkLabel => 'Работа';

  @override
  String get pomodoroShortLabel => 'Короткий перерыв';

  @override
  String get pomodoroLongLabel => 'Длинный перерыв';

  @override
  String get pomodoroBeforeLongLabel => 'Сессий до длинного перерыва';

  @override
  String get pomodoroCyclesLabel => 'Циклы';

  @override
  String get autoStartNextLabel => 'Запускать следующий этап автоматически';

  @override
  String get projectLabel => 'Проект';

  @override
  String get taskLabel => 'Текущая задача';

  @override
  String todayWork(String duration) {
    return 'Сегодня: $duration работы';
  }

  @override
  String get skipBreakAction => 'Пропустить перерыв';

  @override
  String get endCycleAction => 'Завершить цикл';

  @override
  String get workoutsTitle => 'Тренировки';

  @override
  String get newWorkoutAction => 'Новая тренировка';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count этапа',
      many: '$count этапов',
      few: '$count этапа',
      one: '$count этап',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'повторяется до остановки';

  @override
  String get multiEmpty =>
      'Таймеров пока нет. Добавьте несколько, чтобы они шли параллельно — каждый независимо.';

  @override
  String get addTimerAction => 'Добавить таймер';

  @override
  String get searchTimersHint => 'Поиск таймеров';

  @override
  String get pauseAllAction => 'Пауза для всех';

  @override
  String get colorLabel => 'Цвет';

  @override
  String get showAllTimers => 'К настройке';

  @override
  String get currentTimerTitle => 'Текущий таймер';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Идут ещё $count таймера',
      many: 'Идут ещё $count таймеров',
      few: 'Идут ещё $count таймера',
      one: 'Идёт ещё $count таймер',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Активные таймеры';

  @override
  String get noActiveTimers => 'Сейчас ничего не запущено.';

  @override
  String nextToFinish(String name, String time) {
    return 'Ближайшее завершение: $name через $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return 'Идут: $running · на паузе: $paused';
  }

  @override
  String get sortByEndTime => 'Сортировать по времени окончания';

  @override
  String get groupByCategory => 'Группировать по категориям';

  @override
  String get clearFinishedAction => 'Убрать завершённые';

  @override
  String get libraryTitle => 'Библиотека';

  @override
  String get templatesTitle => 'Шаблоны';

  @override
  String get myProgramsTitle => 'Мои программы';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get allFilter => 'Все';

  @override
  String get searchProgramsHint => 'Поиск по названию';

  @override
  String get newProgramAction => 'Новая программа';

  @override
  String get editAction => 'Изменить';

  @override
  String get duplicateAction => 'Дублировать';

  @override
  String deleteProgramTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get deleteProgramMessage =>
      'Уже запущенные по ней таймеры продолжат работу.';

  @override
  String get addFavoriteAction => 'В избранное';

  @override
  String get removeFavoriteAction => 'Убрать из избранного';

  @override
  String copyName(String name) {
    return '$name (копия)';
  }

  @override
  String get emptyLibrary =>
      'Ничего не найдено. Попробуйте другой запрос или категорию.';

  @override
  String get saveAsProgramAction => 'Сохранить как программу';

  @override
  String get programSaved => 'Сохранено в библиотеку';

  @override
  String get moveAction => 'Сменить категорию';

  @override
  String get editorNewTitle => 'Новая программа';

  @override
  String get editorEditTitle => 'Изменение программы';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get iconLabel => 'Иконка';

  @override
  String get typeLabel => 'Тип';

  @override
  String get addBlockAction => 'Добавить блок';

  @override
  String get addStageAction => 'Добавить этап';

  @override
  String blockTitle(int number) {
    return 'Блок $number';
  }

  @override
  String get blockRepeatLabel => 'Повторить блок';

  @override
  String get stageNameHint => 'Название этапа (необязательно)';

  @override
  String get programRepeatLabel => 'Повторить всю программу';

  @override
  String get autoAdvanceLabel => 'Продолжать автоматически';

  @override
  String get autoAdvanceHint =>
      'Если выключено, программа ждёт вас в конце каждого этапа.';

  @override
  String get previewTitle => 'Предпросмотр';

  @override
  String totalDurationLabel(String duration) {
    return 'Всего: $duration';
  }

  @override
  String get nameRequired => 'Дайте название.';

  @override
  String get discardChangesTitle => 'Отменить изменения?';

  @override
  String get removeStageAction => 'Удалить этап';

  @override
  String get removeBlockAction => 'Удалить блок';

  @override
  String get moveUpAction => 'Выше';

  @override
  String get moveDownAction => 'Ниже';

  @override
  String get startNowAction => 'Запустить сейчас';

  @override
  String get editorIntro =>
      'Программа — это список этапов. Объедините этапы в блок, чтобы повторять их, например 40 с работы + 20 с отдыха × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name: завершено';
  }

  @override
  String get howDidItGo => 'Как прошло? (необязательно, только для вас)';

  @override
  String get noteHint => 'Добавить заметку';

  @override
  String get closeAction => 'Закрыть';

  @override
  String rateValue(int rating) {
    return '$rating из 5';
  }

  @override
  String get activityTitle => 'История таймеров';

  @override
  String get overviewTab => 'Обзор';

  @override
  String get historyTab => 'История';

  @override
  String get totalTimeLabel => 'Всего времени';

  @override
  String get completedLabel => 'Выполнено';

  @override
  String get stoppedLabel => 'Остановлено';

  @override
  String get averageLabel => 'В среднем';

  @override
  String get longestLabel => 'Самая долгая';

  @override
  String get byModeTitle => 'По режимам';

  @override
  String get byCategoryTitle => 'По категориям';

  @override
  String get dailyTitle => '14 дней';

  @override
  String get weeklyTitle => '8 недель';

  @override
  String get monthlyTitle => '6 месяцев';

  @override
  String get periodCompareTitle => 'Эта неделя и прошлая';

  @override
  String get topProgramsTitle => 'Чаще всего';

  @override
  String get noActivityYet =>
      'Пока пусто. Здесь появятся завершённые и остановленные таймеры.';

  @override
  String get completedFilter => 'Выполненные';

  @override
  String get stoppedFilter => 'Остановленные';

  @override
  String get newestSort => 'Сначала новые';

  @override
  String get longestSort => 'Сначала долгие';

  @override
  String get searchHistoryHint => 'Поиск по истории';

  @override
  String get deleteEntryTitle => 'Удалить запись?';

  @override
  String get clearActivityTitle => 'Удалить всю историю таймеров?';

  @override
  String get clearActivityMessage =>
      'Все записи истории таймеров будут удалены с этого устройства. Фокус-сессии не затрагиваются.';

  @override
  String get plannedLabel => 'План';

  @override
  String get actualLabel => 'Фактически';

  @override
  String get startedLabel => 'Начало';

  @override
  String get endedLabel => 'Конец';

  @override
  String get resultLabel => 'Результат';

  @override
  String get stagesLabel => 'Этапы';

  @override
  String get workTimeLabel => 'Время работы';

  @override
  String get exportCsvAction => 'Экспорт CSV';

  @override
  String get ratingLabel => 'Ваша оценка';

  @override
  String get noteLabel => 'Заметка';

  @override
  String changeUp(int percent) {
    return '+$percent% к прошлой неделе';
  }

  @override
  String changeDown(int percent) {
    return '−$percent% к прошлой неделе';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сессии',
      many: '$count сессий',
      few: '$count сессии',
      one: '$count сессия',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи не удалось прочитать, они пропущены.',
      many: '$count записей не удалось прочитать, они пропущены.',
      few: '$count записи не удалось прочитать, они пропущены.',
      one: '$count запись не удалось прочитать, она пропущена.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Звуки';

  @override
  String get soundPackLabel => 'Набор звуков';

  @override
  String get volumeLabel => 'Громкость';

  @override
  String get previewAction => 'Прослушать';

  @override
  String get vibrationSection => 'Вибрация';

  @override
  String get appearanceSection => 'Внешний вид';

  @override
  String get ringStyleLabel => 'Полоса прогресса';

  @override
  String get ringThicknessLabel => 'Толщина полосы';

  @override
  String get digitSizeLabel => 'Размер цифр';

  @override
  String get showHundredthsLabel => 'Сотые доли на секундомере';

  @override
  String get reduceMotionLabel => 'Меньше анимации';

  @override
  String get suggestionsSection => 'Подсказки';

  @override
  String get smartSuggestionsLabel => 'Предлагать часто используемые таймеры';

  @override
  String get clearSuggestionsAction => 'Очистить историю подсказок';

  @override
  String get dataSection => 'Данные';

  @override
  String get resetToolkitSettings => 'Сбросить настройки таймеров';

  @override
  String get resetToolkitMessage =>
      'Звуки, пресеты и внешний вид вернутся к стандартным. История и программы останутся.';

  @override
  String get deleteActivityAction => 'Удалить историю таймеров';

  @override
  String get soundSystemNote =>
      'Звуки следуют громкости телефона и режимам «Без звука» / «Не беспокоить».';

  @override
  String get vipPackNote => 'Наборы «Мягкий» и «Спортивный» входят в VIP.';

  @override
  String get exportWhatTitle => 'Что экспортировать';

  @override
  String get exportEverything => 'Всё';

  @override
  String get exportSettingsOnly => 'Настройки';

  @override
  String get exportPresetsOnly => 'Быстрые пресеты';

  @override
  String get exportProgramsOnly => 'Программы';

  @override
  String get exportHistoryOnly => 'История';

  @override
  String get exportPeriodLabel => 'Период истории';

  @override
  String get periodAll => 'Всё время';

  @override
  String get periodLast30 => 'Последние 30 дней';

  @override
  String get periodLast7 => 'Последние 7 дней';

  @override
  String get exportSaved => 'Сохранено.';

  @override
  String get importPreviewTitle => 'Импортировать этот файл?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count программы',
      many: '$count программ',
      few: '$count программы',
      one: '$count программа',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи истории',
      many: '$count записей истории',
      few: '$count записи истории',
      one: '$count запись истории',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Настройки таймеров и пресеты (заменят текущие)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента некорректны и будут пропущены',
      many: '$count элементов некорректны и будут пропущены',
      few: '$count элемента некорректны и будут пропущены',
      one: '$count элемент некорректен и будет пропущен',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Импортировано: $added, пропущено: $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Этот файл не является экспортом таймеров Stillpoint или повреждён.';

  @override
  String get importAction => 'Импорт';

  @override
  String get nothingToImport => 'В этом файле нечего импортировать.';

  @override
  String get themeMidnight => 'Полночь';

  @override
  String get themeAmoled => 'AMOLED-чёрная';

  @override
  String get themeViolet => 'Фиолетовая';

  @override
  String get themeMono => 'Монохромная';

  @override
  String get themeMint => 'Мятная';

  @override
  String get moreOptions => 'Дополнительно';

  @override
  String get restoreDefaultsAction => 'Вернуть стандартные';

  @override
  String get themeSystem => 'Как в системе';

  @override
  String get themeSystemHint =>
      'Палитра Signal, светлая или тёмная — как на устройстве';

  @override
  String endsAt(String time) {
    return 'Закончится в $time';
  }

  @override
  String get moreActions => 'Ещё';

  @override
  String get stopAction => 'Стоп';

  @override
  String get settingsSectionTimer => 'Таймер';

  @override
  String get settingsSectionSound => 'Звук и вибрация';

  @override
  String get settingsSectionNotifications => 'Уведомления';

  @override
  String get settingsSectionAppearance => 'Оформление';

  @override
  String get settingsSectionAbout => 'О приложении';

  @override
  String get timerSettingsHint =>
      'Полоса прогресса, цифры, звуки по событиям, данные';

  @override
  String get tapToShowControls => 'Нажмите, чтобы показать кнопки';

  @override
  String get soundBloom => 'Расцвет';

  @override
  String get packSignal => 'Сигнал';

  @override
  String get finishSoundLabel => 'Сигнал окончания';

  @override
  String get stageSoundsLabel => 'Звуки этапов';

  @override
  String get stageSoundsHint => 'Старт, смена этапа, последние секунды';

  @override
  String get perEventSoundsLabel => 'Звуки по событиям';

  @override
  String get strictModeSetting => 'Строгий режим';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Если держать телефон в руках дольше $seconds с, сессия провалится и её время не засчитается';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Положите обратно: $seconds с';
  }

  @override
  String get strictGraceBody =>
      'Переверните телефон экраном вниз, иначе сессия провалится и время фокуса пропадёт.';

  @override
  String get strictGiveUp => 'Сдаться';

  @override
  String get strictFailedTitle => 'Сессия провалена';

  @override
  String get strictFailedBody =>
      'Телефон слишком долго был в руках. Это время не пойдёт в статистику и серию.';

  @override
  String get reasonFailed => 'Провалено (строгий режим)';

  @override
  String get ambientSoundLabel => 'Звук фокуса';

  @override
  String get ambientSoundHint =>
      'Играет во время фокуса, затихает на перерывах. Не мешает вашей музыке.';

  @override
  String get ambientOff => 'Выкл.';

  @override
  String get ambientRain => 'Дождь';

  @override
  String get ambientWaves => 'Волны';

  @override
  String get ambientFireplace => 'Камин';

  @override
  String get ambientBrownNoise => 'Коричневый шум';

  @override
  String get ambientPinkNoise => 'Розовый шум';

  @override
  String get yearHeatmapTitle => 'Ваш год';

  @override
  String get yearHeatmapHint =>
      'Каждый квадрат — день; чем ярче, тем больше фокуса. Фиолетовые дни спасла защита серии.';

  @override
  String get yearHeatmapLocked =>
      'VIP: год фокуса одним взглядом, отчёт по месяцам и защита серии.';

  @override
  String get exportReport => 'Отчёт по месяцам (CSV)';

  @override
  String get reportFailed => 'Не удалось создать отчёт.';

  @override
  String get streakProtected => 'Защита серии спасла пропущенный день';

  @override
  String get vipBenefitStats => 'Карта года и отчёт по месяцам';

  @override
  String get vipBenefitAmbient => 'Звуки фокуса: дождь, волны, камин, шум';

  @override
  String get vipBenefitFreeze =>
      'Защита серии: один пропуск в неделю прощается';

  @override
  String flipStartingIn(int seconds) {
    return 'Старт через $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Поднятий: $count';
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
      other: 'Телефон подняли $countString раза',
      many: 'Телефон подняли $countString раз',
      few: 'Телефон подняли $countString раза',
      one: 'Телефон подняли $countString раз',
      zero: 'Телефон ни разу не поднимали',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Строгий режим';

  @override
  String get restartSession => 'Начать заново';

  @override
  String get flipIntroTitle1 => 'Положите телефон экраном вниз';

  @override
  String get flipIntroBody1 =>
      'Таймер идёт, только пока экран смотрит в стол. Попробуйте прямо сейчас.';

  @override
  String get flipIntroSensorWaiting => 'Ждём переворота…';

  @override
  String get flipIntroSensorOk =>
      'Датчик работает — телефон лежит экраном вниз';

  @override
  String get flipIntroNoSensor =>
      'Датчик не отвечает (его может закрывать чехол-книжка). Сессии можно запускать вручную.';

  @override
  String get flipIntroTitle2 => 'Подняли — фокус на паузе';

  @override
  String get flipIntroBody2 =>
      'Каждый подъём ставит таймер на паузу и засчитывается. Положите телефон обратно — время пойдёт дальше.';

  @override
  String get flipIntroTitle3 => 'Что засчитывается';

  @override
  String get flipIntroBody3 =>
      'В статистику и серию идёт только время лицом вниз. Перерывы переворота не требуют. В строгом режиме есть 10 секунд, чтобы вернуть телефон, иначе сессия провалится.';

  @override
  String get flipIntroDone => 'Понятно';

  @override
  String get flipIntroSkip => 'Пропустить';

  @override
  String get flipIntroSetting => 'Как работает переворот';

  @override
  String get flipIntroSettingSubtitle => 'Короткий тур с проверкой датчика';

  @override
  String get breakNoFlip => 'Отдохните — телефон можно взять';
}
