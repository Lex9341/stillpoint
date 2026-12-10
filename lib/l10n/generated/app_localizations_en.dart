// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Home';

  @override
  String get focus => 'Focus';

  @override
  String get stats => 'Stats';

  @override
  String get statsLoadFailed => 'Couldn\'t load statistics.';

  @override
  String get account => 'Account';

  @override
  String get themes => 'Themes';

  @override
  String get settings => 'Settings';

  @override
  String get start => 'Start';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get clear => 'Stop and save';

  @override
  String get done => 'Done';

  @override
  String get today => 'Today';

  @override
  String get week => 'Last 7 days';

  @override
  String get month => 'Month';

  @override
  String get allTime => 'All time';

  @override
  String get recentSessions => 'Recent sessions';

  @override
  String get latestSessions => 'Latest sessions';

  @override
  String get partial => 'Partial';

  @override
  String get finished => 'Finished';

  @override
  String get completed => 'Completed';

  @override
  String get freePlan => 'Free plan';

  @override
  String get free => 'FREE';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Sound';

  @override
  String get testSound => 'Test sound';

  @override
  String get soundSoftBell => 'Soft Bell';

  @override
  String get soundDigitalPing => 'Digital Ping';

  @override
  String get soundCalmChime => 'Calm Chime';

  @override
  String get soundSilent => 'Silent';

  @override
  String get vibration => 'Vibration';

  @override
  String get keepScreenAwake => 'Keep screen awake';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Timer';

  @override
  String get breakLabel => 'Break';

  @override
  String get cycles => 'Cycles';

  @override
  String get chooseTimeDescription =>
      'Choose a time and give it your full attention.';

  @override
  String get custom => 'Custom';

  @override
  String get customTime => 'Custom time';

  @override
  String get minutesInput => 'Minutes';

  @override
  String get cancel => 'Cancel';

  @override
  String get set => 'Set';

  @override
  String get completedTimeEmpty => 'Your completed time will appear here.';

  @override
  String get focusDescription =>
      'Pomodoro cycles: focused time followed by a short break.';

  @override
  String get sessionPlan => 'Session plan';

  @override
  String cycleProgress(int current, int total) {
    return 'Cycle $current of $total';
  }

  @override
  String get sessionComplete => 'Session complete';

  @override
  String get focusComplete => 'Focus complete';

  @override
  String get statsDescription =>
      'Time as it happened. Nothing more, nothing less.';

  @override
  String get bestDay => 'Best day';

  @override
  String bestDayWithDate(String date) {
    return 'Best day · $date';
  }

  @override
  String get averagePerActiveDay => 'Average per active day';

  @override
  String get sessions => 'Sessions';

  @override
  String get partialSessions => 'Partial sessions';

  @override
  String get noSessionsYet => 'No sessions yet.';

  @override
  String get flipFocusUser => 'Stillpoint user';

  @override
  String get personalize => 'Personalize';

  @override
  String get darkGrey => 'Dark Grey';

  @override
  String get softLight => 'Soft Light';

  @override
  String get cleanGrey => 'Clean Grey';

  @override
  String get amberGold => 'Amber Gold';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'Unlock VIP';

  @override
  String get vipUnlocked => 'VIP unlocked';

  @override
  String get vipDescriptionReal =>
      'One-time purchase. Unlocks detailed stats, focus sounds, streak freeze, premium themes, extra sounds and unlimited labels.';

  @override
  String get vipUnlockedDescription =>
      'Year heatmap and report are in Stats, focus sounds in Settings → Sound, themes in Personalize → Themes. Streak freeze works automatically.';

  @override
  String get signInToUpgrade =>
      'Sign in to your account first to purchase VIP.';

  @override
  String get purchasePending => 'Finishing purchase...';

  @override
  String get localDataOnly => 'Local data only';

  @override
  String get privacyIntro =>
      'This policy describes how Stillpoint handles data in the current beta.';

  @override
  String get privacyAccountsOptional =>
      'Creating an account is optional. Stillpoint works fully offline without one.';

  @override
  String get privacyLocalStorage =>
      'Timer sessions, focus sessions, statistics, theme, language, and settings always stay on the user\'s device first, whether or not an account exists.';

  @override
  String get privacyDataStoredOnServer =>
      'If you create an account, the server stores your email address, a hashed password (never the plain-text password), your timer/focus session history including the labels you give sessions, and - only if you buy VIP - your purchase token, product id, and entitlement status.';

  @override
  String get privacyBackendSync =>
      'Signed-in sessions sync to our server so your history is available if you sign in on another device. This only happens after you explicitly create an account or sign in.';

  @override
  String get privacyAccountDeletion =>
      'You can permanently delete your account and all of its server-side data at any time from Account -> Delete account.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint offers one optional one-time purchase (VIP lifetime unlock) through Google Play. Google Play handles your payment directly - Stillpoint never sees your card details. The purchase is verified with Google Play\'s servers before VIP is unlocked. No subscriptions are offered.';

  @override
  String get privacyNoAnalytics =>
      'The app does not include analytics or crash reporting.';

  @override
  String get privacyLocalDeviceApis =>
      'Sound, vibration, keep-screen-awake, notifications, the home-screen widget and the motion sensor (for flip mode) use local device APIs. Motion data is read only during a flip-mode session - on Android also with the screen off, through a background service that always shows a notification - is processed on the device and is never stored or sent.';

  @override
  String get privacyFutureFeatures =>
      'If analytics or crash reporting are ever added, this policy will be updated first.';

  @override
  String get privacyNoSale => 'The app does not sell personal data.';

  @override
  String get privacyFutureUpdate =>
      'You can delete local data on this device by clearing app data or uninstalling the app; this is separate from deleting your account on the server.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
      zero: '0 min',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Current streak';

  @override
  String get bestStreak => 'Best streak';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
      zero: '0 days',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Daily focus time (30 days)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String minutesValue(int count) {
    return '$count min';
  }

  @override
  String get customTimeInvalid => 'Enter a number between 1 and 1440.';

  @override
  String get history => 'History';

  @override
  String get viewAll => 'View all';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAll => 'Delete all';

  @override
  String get deleteSessionConfirmTitle => 'Delete this session?';

  @override
  String get deleteSessionConfirmMessage =>
      'This removes the session from your local history. This can\'t be undone.';

  @override
  String get deleteAllConfirmTitle => 'Delete all sessions?';

  @override
  String get deleteAllConfirmMessage =>
      'This removes all local timer and focus history. This can\'t be undone.';

  @override
  String get sessionDeleted => 'Session deleted';

  @override
  String get allSessionsDeleted => 'All sessions deleted';

  @override
  String get historyEmpty =>
      'No sessions yet. Finished and stopped sessions appear here.';

  @override
  String get historyFilterEmpty => 'No sessions match these filters.';

  @override
  String get export => 'Export';

  @override
  String get import => 'Import';

  @override
  String get exportSuccess => 'Sessions exported.';

  @override
  String get exportFailed => 'Export failed.';

  @override
  String get importConfirmTitle => 'Import sessions?';

  @override
  String get importConfirmMessage =>
      'Sessions from the chosen file will be added to your local history. Sessions already present (by id) are skipped.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported sessions',
      one: '1 session',
      zero: 'No new sessions',
    );
    return '$_temp0 imported, $skipped skipped.';
  }

  @override
  String get importFailed => 'Import failed.';

  @override
  String get importCancelled => 'Import cancelled.';

  @override
  String get addPreset => 'Add preset';

  @override
  String get presetAlreadyExists => 'That preset already exists.';

  @override
  String get presetRemoved => 'Preset removed.';

  @override
  String get undo => 'Undo';

  @override
  String get resumeSessionTitle => 'Continue your session?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint found an unfinished session that didn\'t get saved last time.';

  @override
  String get resumeAction => 'Continue';

  @override
  String get discardAction => 'Discard';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign in';

  @override
  String get needAccount => 'Need an account? Create one';

  @override
  String signedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get signOut => 'Sign out';

  @override
  String get accountSyncNote =>
      'Sessions saved from now on will sync to your account across devices.';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get deleteAccountConfirmMessage =>
      'This permanently deletes your account and all sessions stored on the server. Local history on this device is not affected unless you also clear it from History. Enter your password to confirm.';

  @override
  String get accountDeleted => 'Account deleted.';

  @override
  String get notifTimerRunningTitle => 'Timer running';

  @override
  String get notifFocusRunningTitle => 'Focus in progress';

  @override
  String get notifBreakRunningTitle => 'Break in progress';

  @override
  String get notifRunningBody => 'Tap to return to Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Focus block $cycle of $total done';
  }

  @override
  String get notifBreakStartedBody =>
      'Time for a break: stand up, stretch, breathe.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Break over: focus block $cycle of $total';
  }

  @override
  String get notifFocusStartedBody =>
      'Flip your phone face down and get back to it.';

  @override
  String get notifFinishedTitle => 'Session complete';

  @override
  String get notifFinishedBody => 'Great work! Your focus time is saved.';

  @override
  String get reminderTitle => 'Time to focus';

  @override
  String get reminderBody =>
      'A short focus session today keeps the habit going.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Today\'s goal: $minutes min of focus.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Keep your $days-day streak going!',
      one: 'Keep your 1-day streak going!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Session notifications';

  @override
  String get notificationsSettingSubtitle =>
      'Countdown and alerts while the app is in background';

  @override
  String get exactAlarmsSetting => 'Precise alerts';

  @override
  String get exactAlarmsOn => 'Alerts fire exactly on time';

  @override
  String get exactAlarmsOff => 'Allow so battery saving can\'t delay alerts';

  @override
  String get exactAlarmDialogTitle => 'Get alerts exactly on time';

  @override
  String get exactAlarmDialogBody =>
      'To save battery, Android may delay the end-of-session alert by several minutes. Allow “Alarms & reminders” for Stillpoint so it rings on time.';

  @override
  String get allowAction => 'Allow';

  @override
  String get notNowAction => 'Not now';

  @override
  String get flipModeSetting => 'Flip to focus';

  @override
  String get flipModeSettingSubtitle =>
      'Starts when the phone is face down, pauses when it\'s picked up';

  @override
  String get dailyGoalSetting => 'Daily goal';

  @override
  String get dailyGoalOff => 'Off';

  @override
  String get remindersSetting => 'Daily reminder';

  @override
  String get reminderTimeSetting => 'Reminder time';

  @override
  String get flipToStartTitle => 'Flip your phone face down';

  @override
  String get flipToStartBody =>
      'The timer starts as soon as the screen faces the table.';

  @override
  String get startWithoutFlip => 'Start without flipping';

  @override
  String get phonePickedUpTitle => 'Phone picked up';

  @override
  String get phonePickedUpBody =>
      'Focus is paused. Flip the phone back down to continue.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interruptions',
      one: '1 interruption',
      zero: 'No interruptions',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done of $goal min';
  }

  @override
  String get goalReached => 'Goal reached!';

  @override
  String goalRemaining(int minutes) {
    return '$minutes min to go';
  }

  @override
  String focusedTodayValue(int minutes) {
    return '$minutes min focused today';
  }

  @override
  String get setDailyGoal => 'Set a daily goal';

  @override
  String get tagLabel => 'Label';

  @override
  String get tagNone => 'No label';

  @override
  String get tagWork => 'Work';

  @override
  String get tagStudy => 'Study';

  @override
  String get tagReading => 'Reading';

  @override
  String get addTag => 'New label';

  @override
  String get tagNameHint => 'Label name';

  @override
  String get tagDuplicate => 'That label already exists';

  @override
  String get tagInvalid => 'Enter 1 to 24 characters';

  @override
  String tagLimitReached(int limit) {
    return 'The free version has up to $limit labels. VIP removes the limit.';
  }

  @override
  String removeTagTitle(String name) {
    return 'Remove label “$name”?';
  }

  @override
  String get removeTagMessage => 'Past sessions keep their label.';

  @override
  String get removeAction => 'Remove';

  @override
  String get byTagTitle => 'By label';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String achievementUnlocked(String name) {
    return 'Achievement unlocked: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked of $total';
  }

  @override
  String get achFirstFocus => 'First focus';

  @override
  String get achFirstFocusDesc => 'Finish your first session';

  @override
  String get achSessions10 => 'Warming up';

  @override
  String get achSessions10Desc => 'Finish 10 sessions';

  @override
  String get achSessions50 => 'Regular';

  @override
  String get achSessions50Desc => 'Finish 50 sessions';

  @override
  String get achSessions100 => 'Centurion';

  @override
  String get achSessions100Desc => 'Finish 100 sessions';

  @override
  String get achHours1 => 'First hour';

  @override
  String get achHours1Desc => 'Focus for 1 hour in total';

  @override
  String get achHours10 => 'Ten hours';

  @override
  String get achHours10Desc => 'Focus for 10 hours in total';

  @override
  String get achHours50 => 'Deep diver';

  @override
  String get achHours50Desc => 'Focus for 50 hours in total';

  @override
  String get achHours100 => 'Master of focus';

  @override
  String get achHours100Desc => 'Focus for 100 hours in total';

  @override
  String get achStreak3 => 'On a roll';

  @override
  String get achStreak3Desc => 'Focus 3 days in a row';

  @override
  String get achStreak7 => 'Week strong';

  @override
  String get achStreak7Desc => 'Focus 7 days in a row';

  @override
  String get achStreak30 => 'Unstoppable';

  @override
  String get achStreak30Desc => 'Focus 30 days in a row';

  @override
  String get achDeepWork => 'Deep work';

  @override
  String get achDeepWorkDesc => 'Finish a single session of 60+ minutes';

  @override
  String get achEarlyBird => 'Early bird';

  @override
  String get achEarlyBirdDesc => 'Finish a session before 9 AM';

  @override
  String get achNightOwl => 'Night owl';

  @override
  String get achNightOwlDesc => 'Finish a session after 10 PM';

  @override
  String get achGoalWeek => 'Goal getter';

  @override
  String get achGoalWeekDesc => 'Reach your daily goal on 7 days';

  @override
  String get shareWeek => 'Share my week';

  @override
  String get shareAction => 'Share';

  @override
  String get shareCardTitle => 'My focus week';

  @override
  String get shareCardFooter => 'Stillpoint · Pomodoro & focus timer';

  @override
  String shareText(String hours) {
    return 'My focus week in Stillpoint: $hours. Try it:';
  }

  @override
  String get shareFailed => 'Couldn\'t share right now';

  @override
  String get forestNight => 'Forest Night';

  @override
  String get oceanDeep => 'Ocean Deep';

  @override
  String get soundSingingBowl => 'Singing bowl';

  @override
  String get soundWoodBlock => 'Wood block';

  @override
  String get vipOnly => 'Available with VIP';

  @override
  String get vipBenefitThemes => '3 premium themes';

  @override
  String get vipBenefitSounds => '2 extra completion sounds';

  @override
  String get vipBenefitTags => 'Unlimited session labels';

  @override
  String widgetStart(int minutes) {
    return 'Start $minutes min';
  }

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get vipPendingPayment =>
      'Payment is pending. VIP unlocks automatically once Google confirms it.';

  @override
  String get vipNotFound => 'No VIP purchase found on this Google account.';

  @override
  String upgradeToVipPrice(String price) {
    return 'Unlock VIP · $price';
  }

  @override
  String get storeUnavailable => 'Google Play is not available on this device.';

  @override
  String get vipUnavailable => 'VIP is not available for purchase yet.';

  @override
  String get vipOneTime => 'One-time purchase. No subscription.';

  @override
  String get purchaseFailed => 'The purchase did not go through.';

  @override
  String get modeCountdown => 'Timer';

  @override
  String get modeStopwatch => 'Stopwatch';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Intervals';

  @override
  String get modeMulti => 'Multi-timer';

  @override
  String get modeScenario => 'Scenario';

  @override
  String get stageTimer => 'Timer';

  @override
  String get stagePrepare => 'Get ready';

  @override
  String get stageWork => 'Work';

  @override
  String get stageRest => 'Rest';

  @override
  String get stageLongRest => 'Long break';

  @override
  String get stageCooldown => 'Cool-down';

  @override
  String get stageWarmUp => 'Warm-up';

  @override
  String get stageLearn => 'Learn';

  @override
  String get stageReview => 'Review';

  @override
  String get stageSet => 'Set';

  @override
  String get stageInhale => 'Inhale';

  @override
  String get stageHold => 'Hold';

  @override
  String get stageExhale => 'Exhale';

  @override
  String get stageSettle => 'Settle in';

  @override
  String get stageMeditate => 'Meditate';

  @override
  String get stageReturn => 'Come back';

  @override
  String get stageStretch => 'Stretch';

  @override
  String get stagePlanDay => 'Plan the day';

  @override
  String get stageRead => 'Read';

  @override
  String get stageRound => 'Round';

  @override
  String get categoryWork => 'Work';

  @override
  String get categoryStudy => 'Study';

  @override
  String get categorySport => 'Sport';

  @override
  String get categoryCooking => 'Cooking';

  @override
  String get categoryRest => 'Rest';

  @override
  String get categorySleep => 'Sleep';

  @override
  String get categoryMeditation => 'Meditation';

  @override
  String get categoryGames => 'Games';

  @override
  String get categoryHome => 'Home';

  @override
  String get categoryOther => 'Other';

  @override
  String get statusReady => 'Ready';

  @override
  String get statusRunning => 'Running';

  @override
  String get statusPaused => 'Paused';

  @override
  String get statusWaiting => 'Waiting for you';

  @override
  String get statusFinished => 'Finished';

  @override
  String get reasonCompleted => 'Completed';

  @override
  String get reasonStopped => 'Stopped early';

  @override
  String get tplPomodoro => 'Classic Pomodoro';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 min work with 5 min breaks, then a 15 min break';

  @override
  String get tplDeepWork => 'Deep work';

  @override
  String get tplDeepWorkDesc => '3 × 50 min of focus with 10 min breaks';

  @override
  String get tplStudy => 'Study session';

  @override
  String get tplStudyDesc => '3 × 45 min learning blocks and a 15 min review';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Warm-up, 10 rounds of 40 s work / 20 s rest, cool-down';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 rounds of 20 s all-out / 10 s rest';

  @override
  String get tplStrength => 'Strength sets';

  @override
  String get tplStrengthDesc =>
      '5 sets with 90 s rest; waits for you after each set';

  @override
  String get tplEggs => 'Boiled eggs';

  @override
  String get tplEggsDesc => 'Medium-boiled; a reminder one minute before';

  @override
  String get tplTea => 'Tea';

  @override
  String get tplPasta => 'Pasta';

  @override
  String get tplBreathing => 'Box breathing';

  @override
  String get tplBreathingDesc =>
      'Inhale, hold, exhale, hold — 4 s each, 8 rounds';

  @override
  String get tplMeditation => 'Meditation';

  @override
  String get tplMeditationDesc => '10 minutes with a gentle start and end';

  @override
  String get tplNap => 'Power nap';

  @override
  String get tplNapDesc => '20 minutes, so you wake up fresh';

  @override
  String get tplSleep => 'Wind down';

  @override
  String get tplSleepDesc => '30 minutes to unwind before sleep';

  @override
  String get tplMorning => 'Morning routine';

  @override
  String get tplMorningDesc => 'Stretch, plan the day, read';

  @override
  String get tplGameRounds => 'Game rounds';

  @override
  String get tplGameRoundsDesc => '3 rounds of 3 min; waits between rounds';

  @override
  String get tplCleaning => 'Quick tidy-up';

  @override
  String get tplCleaningDesc => '15 minutes of focused cleaning';

  @override
  String timeRemaining(String time) {
    return '$time remaining';
  }

  @override
  String elapsedTime(String time) {
    return '$time elapsed';
  }

  @override
  String get resetAction => 'Reset';

  @override
  String get resetTimerTitle => 'Reset this timer?';

  @override
  String get resetTimerMessage =>
      'It goes back to the start. Time spent so far is saved to history.';

  @override
  String get finishAction => 'Finish';

  @override
  String get finishTimerTitle => 'Finish now?';

  @override
  String get finishTimerMessage =>
      'The timer stops and is saved to history as stopped early.';

  @override
  String get nextAction => 'Next';

  @override
  String get repeatAction => 'Repeat';

  @override
  String get lapAction => 'Lap';

  @override
  String get minusMinute => '−1 min';

  @override
  String get plusMinute => '+1 min';

  @override
  String get plusFiveMinutes => '+5 min';

  @override
  String get skipStage => 'Skip';

  @override
  String get fullscreen => 'Fullscreen';

  @override
  String get exitFullscreen => 'Exit fullscreen';

  @override
  String get holdToReset => 'Press and hold to reset';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Session $current of $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count sessions done';
  }

  @override
  String roundOf(int current, int total) {
    return 'Round $current of $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Cycle $current of $total';
  }

  @override
  String cycleNumber(int current) {
    return 'Cycle $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Next: $name, $duration';
  }

  @override
  String get overallProgress => 'Overall progress';

  @override
  String totalLeft(String time) {
    return '$time left in total';
  }

  @override
  String lapNumber(int number) {
    return 'Lap $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laps',
      one: '1 lap',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Lap';

  @override
  String get lapTotal => 'Total';

  @override
  String get lapDiff => 'Difference';

  @override
  String get lapBest => 'Best';

  @override
  String get lapWorst => 'Slowest';

  @override
  String get lapAverage => 'Average';

  @override
  String get noLapsYet => 'Press Lap to record split times.';

  @override
  String get sortByNumber => 'Sort by number';

  @override
  String get sortByLapTime => 'Sort by lap time';

  @override
  String get copyAction => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get renameAction => 'Rename';

  @override
  String get timerNameHint => 'Name (optional)';

  @override
  String get save => 'Save';

  @override
  String get ok => 'OK';

  @override
  String get timerGone => 'This timer is no longer running.';

  @override
  String get tooManyTimers => 'Too many timers. Remove finished ones first.';

  @override
  String durationSeconds(int count) {
    return '$count s';
  }

  @override
  String get unitHours => 'hours';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 'sec';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String get tapToType => 'Tap to type a duration';

  @override
  String get enterDuration => 'Enter duration';

  @override
  String get typeDigits => 'Type digits';

  @override
  String get keypadHint => 'Digits fill from the right: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Clear';

  @override
  String get deleteDigit => 'Delete digit';

  @override
  String timerDoneTitle(String name) {
    return '$name is done';
  }

  @override
  String get timerDoneBody => 'Open the app to repeat, extend or close it.';

  @override
  String stageEndedTitle(String name) {
    return '$name: stage over';
  }

  @override
  String get stageWaitingBody => 'Tap Next in the app to continue.';

  @override
  String get nextStageStarted => 'Next stage started';

  @override
  String get packMinimal => 'Minimal';

  @override
  String get packDigital => 'Digital';

  @override
  String get packSoft => 'Soft';

  @override
  String get packSport => 'Sport';

  @override
  String get eventStart => 'Start';

  @override
  String get eventWarning => 'Warning before end';

  @override
  String get eventLastSeconds => 'Last 3 seconds';

  @override
  String get eventFinish => 'Finish';

  @override
  String get eventWorkStart => 'Work starts';

  @override
  String get eventRestStart => 'Rest starts';

  @override
  String get ringThin => 'Thin';

  @override
  String get ringThick => 'Thick';

  @override
  String get ringDouble => 'Double';

  @override
  String get ringMinimal => 'Minimal';

  @override
  String get ringGlow => 'Glow';

  @override
  String get timersTab => 'Timers';

  @override
  String get activeSessionsAction => 'Active timers';

  @override
  String get libraryAction => 'Library';

  @override
  String get historyStatsAction => 'Timer history & stats';

  @override
  String get timerSettingsAction => 'Timer settings';

  @override
  String get importExportAction => 'Import / export';

  @override
  String get newTimerAction => 'New timer';

  @override
  String get quickPresetsTitle => 'Quick presets';

  @override
  String get editPresetsAction => 'Edit presets';

  @override
  String get addPresetAction => 'Add preset';

  @override
  String get presetLabelHint => 'Label (optional)';

  @override
  String get presetLimitReached => 'You can keep up to 30 presets.';

  @override
  String get suggestedTitle => 'Suggested for you';

  @override
  String suggestionReason(int count) {
    return 'Started $count times';
  }

  @override
  String get suggestionsExplain =>
      'Suggestions come only from timers you start here and stay on this device.';

  @override
  String get nameLabel => 'Name';

  @override
  String get categoryLabel => 'Category';

  @override
  String get repeatLabel => 'Repeat';

  @override
  String get repeatOnce => 'Once';

  @override
  String repeatTimes(int count) {
    return '$count times';
  }

  @override
  String get repeatForever => 'Until stopped';

  @override
  String get warningsLabel => 'Warn before the end';

  @override
  String get customWarning => 'Custom…';

  @override
  String get setDurationFirst => 'Set a duration first.';

  @override
  String get pomodoroWorkLabel => 'Work';

  @override
  String get pomodoroShortLabel => 'Short break';

  @override
  String get pomodoroLongLabel => 'Long break';

  @override
  String get pomodoroBeforeLongLabel => 'Sessions before a long break';

  @override
  String get pomodoroCyclesLabel => 'Cycles';

  @override
  String get autoStartNextLabel => 'Start the next stage automatically';

  @override
  String get projectLabel => 'Project';

  @override
  String get taskLabel => 'Current task';

  @override
  String todayWork(String duration) {
    return 'Today: $duration of work';
  }

  @override
  String get skipBreakAction => 'Skip break';

  @override
  String get endCycleAction => 'End cycle';

  @override
  String get workoutsTitle => 'Workouts';

  @override
  String get newWorkoutAction => 'New workout';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stages',
      one: '1 stage',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'repeats until stopped';

  @override
  String get multiEmpty =>
      'No timers yet. Add several to run them side by side — each one is independent.';

  @override
  String get addTimerAction => 'Add timer';

  @override
  String get searchTimersHint => 'Search timers';

  @override
  String get pauseAllAction => 'Pause all';

  @override
  String get colorLabel => 'Color';

  @override
  String get showAllTimers => 'Back to setup';

  @override
  String get currentTimerTitle => 'Current timer';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more timers running',
      one: '1 more timer running',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Active timers';

  @override
  String get noActiveTimers => 'Nothing is running right now.';

  @override
  String nextToFinish(String name, String time) {
    return 'Next to finish: $name in $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running running · $paused paused';
  }

  @override
  String get sortByEndTime => 'Sort by end time';

  @override
  String get groupByCategory => 'Group by category';

  @override
  String get clearFinishedAction => 'Clear finished';

  @override
  String get libraryTitle => 'Library';

  @override
  String get templatesTitle => 'Templates';

  @override
  String get myProgramsTitle => 'My programs';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get allFilter => 'All';

  @override
  String get searchProgramsHint => 'Search by name';

  @override
  String get newProgramAction => 'New program';

  @override
  String get editAction => 'Edit';

  @override
  String get duplicateAction => 'Duplicate';

  @override
  String deleteProgramTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get deleteProgramMessage =>
      'Timers already running from it keep going.';

  @override
  String get addFavoriteAction => 'Add to favorites';

  @override
  String get removeFavoriteAction => 'Remove from favorites';

  @override
  String copyName(String name) {
    return '$name (copy)';
  }

  @override
  String get emptyLibrary => 'Nothing matches. Try another search or category.';

  @override
  String get saveAsProgramAction => 'Save as program';

  @override
  String get programSaved => 'Saved to your library';

  @override
  String get moveAction => 'Move to category';

  @override
  String get editorNewTitle => 'New program';

  @override
  String get editorEditTitle => 'Edit program';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get iconLabel => 'Icon';

  @override
  String get typeLabel => 'Type';

  @override
  String get addBlockAction => 'Add block';

  @override
  String get addStageAction => 'Add stage';

  @override
  String blockTitle(int number) {
    return 'Block $number';
  }

  @override
  String get blockRepeatLabel => 'Repeat block';

  @override
  String get stageNameHint => 'Stage name (optional)';

  @override
  String get programRepeatLabel => 'Repeat whole program';

  @override
  String get autoAdvanceLabel => 'Continue automatically';

  @override
  String get autoAdvanceHint =>
      'When off, it waits for you at the end of every stage.';

  @override
  String get previewTitle => 'Preview';

  @override
  String totalDurationLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String get nameRequired => 'Give it a name.';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get removeStageAction => 'Remove stage';

  @override
  String get removeBlockAction => 'Remove block';

  @override
  String get moveUpAction => 'Move up';

  @override
  String get moveDownAction => 'Move down';

  @override
  String get startNowAction => 'Start now';

  @override
  String get editorIntro =>
      'A program is a list of stages. Group stages into a block to repeat them, e.g. 40 s work + 20 s rest × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name finished';
  }

  @override
  String get howDidItGo => 'How did it go? (optional, only for you)';

  @override
  String get noteHint => 'Add a note';

  @override
  String get closeAction => 'Close';

  @override
  String rateValue(int rating) {
    return '$rating of 5';
  }

  @override
  String get activityTitle => 'Timer history';

  @override
  String get overviewTab => 'Overview';

  @override
  String get historyTab => 'History';

  @override
  String get totalTimeLabel => 'Total time';

  @override
  String get completedLabel => 'Completed';

  @override
  String get stoppedLabel => 'Stopped early';

  @override
  String get averageLabel => 'Average';

  @override
  String get longestLabel => 'Longest';

  @override
  String get byModeTitle => 'By mode';

  @override
  String get byCategoryTitle => 'By category';

  @override
  String get dailyTitle => 'Last 14 days';

  @override
  String get weeklyTitle => 'Last 8 weeks';

  @override
  String get monthlyTitle => 'Last 6 months';

  @override
  String get periodCompareTitle => 'This week vs last week';

  @override
  String get topProgramsTitle => 'Most used';

  @override
  String get noActivityYet =>
      'Nothing here yet. Finished and stopped timers appear here.';

  @override
  String get completedFilter => 'Completed';

  @override
  String get stoppedFilter => 'Stopped';

  @override
  String get newestSort => 'Newest';

  @override
  String get longestSort => 'Longest';

  @override
  String get searchHistoryHint => 'Search history';

  @override
  String get deleteEntryTitle => 'Delete this entry?';

  @override
  String get clearActivityTitle => 'Delete all timer history?';

  @override
  String get clearActivityMessage =>
      'This removes every entry in timer history from this device. Focus sessions are not affected.';

  @override
  String get plannedLabel => 'Planned';

  @override
  String get actualLabel => 'Actual';

  @override
  String get startedLabel => 'Started';

  @override
  String get endedLabel => 'Ended';

  @override
  String get resultLabel => 'Result';

  @override
  String get stagesLabel => 'Stages';

  @override
  String get workTimeLabel => 'Work time';

  @override
  String get exportCsvAction => 'Export CSV';

  @override
  String get ratingLabel => 'Your rating';

  @override
  String get noteLabel => 'Note';

  @override
  String changeUp(int percent) {
    return '+$percent% vs last week';
  }

  @override
  String changeDown(int percent) {
    return '−$percent% vs last week';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries couldn\'t be read and were skipped.',
      one: '1 entry couldn\'t be read and was skipped.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Sounds';

  @override
  String get soundPackLabel => 'Sound set';

  @override
  String get volumeLabel => 'Volume';

  @override
  String get previewAction => 'Preview';

  @override
  String get vibrationSection => 'Vibration';

  @override
  String get appearanceSection => 'Appearance';

  @override
  String get ringStyleLabel => 'Progress bar';

  @override
  String get ringThicknessLabel => 'Bar thickness';

  @override
  String get digitSizeLabel => 'Digit size';

  @override
  String get showHundredthsLabel => 'Hundredths on the stopwatch';

  @override
  String get reduceMotionLabel => 'Reduce motion';

  @override
  String get suggestionsSection => 'Suggestions';

  @override
  String get smartSuggestionsLabel => 'Suggest timers you use often';

  @override
  String get clearSuggestionsAction => 'Clear suggestion history';

  @override
  String get dataSection => 'Data';

  @override
  String get resetToolkitSettings => 'Reset timer settings';

  @override
  String get resetToolkitMessage =>
      'Sounds, presets and appearance go back to defaults. History and programs stay.';

  @override
  String get deleteActivityAction => 'Delete timer history';

  @override
  String get soundSystemNote =>
      'Sounds follow the phone\'s volume and silent / Do Not Disturb mode.';

  @override
  String get vipPackNote => 'Soft and Sport sets are part of VIP.';

  @override
  String get exportWhatTitle => 'What to export';

  @override
  String get exportEverything => 'Everything';

  @override
  String get exportSettingsOnly => 'Settings';

  @override
  String get exportPresetsOnly => 'Quick presets';

  @override
  String get exportProgramsOnly => 'Programs';

  @override
  String get exportHistoryOnly => 'History';

  @override
  String get exportPeriodLabel => 'History period';

  @override
  String get periodAll => 'All time';

  @override
  String get periodLast30 => 'Last 30 days';

  @override
  String get periodLast7 => 'Last 7 days';

  @override
  String get exportSaved => 'Saved.';

  @override
  String get importPreviewTitle => 'Import this file?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count programs',
      one: '1 program',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count history entries',
      one: '1 history entry',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Timer settings and presets (replace current)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are invalid and will be skipped',
      one: '1 item is invalid and will be skipped',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Imported $added, skipped $skipped.';
  }

  @override
  String get importInvalidFile =>
      'This file isn\'t a Stillpoint timer export or is damaged.';

  @override
  String get importAction => 'Import';

  @override
  String get nothingToImport => 'Nothing to import in this file.';

  @override
  String get themeMidnight => 'Midnight';

  @override
  String get themeAmoled => 'AMOLED black';

  @override
  String get themeViolet => 'Violet';

  @override
  String get themeMono => 'Monochrome';

  @override
  String get themeMint => 'Mint';

  @override
  String get moreOptions => 'More options';

  @override
  String get restoreDefaultsAction => 'Restore defaults';

  @override
  String get themeSystem => 'As in system';

  @override
  String get themeSystemHint =>
      'Signal palette, light or dark like your device';

  @override
  String endsAt(String time) {
    return 'Ends at $time';
  }

  @override
  String get moreActions => 'More';

  @override
  String get stopAction => 'Stop';

  @override
  String get settingsSectionTimer => 'Timer';

  @override
  String get settingsSectionSound => 'Sound & vibration';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionAbout => 'About';

  @override
  String get timerSettingsHint =>
      'Progress bar, digits, sounds per event, data';

  @override
  String get tapToShowControls => 'Tap to show controls';

  @override
  String get soundBloom => 'Bloom';

  @override
  String get packSignal => 'Signal';

  @override
  String get finishSoundLabel => 'Finish sound';

  @override
  String get stageSoundsLabel => 'Stage sounds';

  @override
  String get stageSoundsHint => 'Start, next stage, last seconds';

  @override
  String get perEventSoundsLabel => 'Sounds per event';

  @override
  String get strictModeSetting => 'Strict mode';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Pick the phone up for more than $seconds s and the session fails — its time won\'t count';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Put it back: $seconds s';
  }

  @override
  String get strictGraceBody =>
      'Flip the phone face down again or this session fails and its focus time is lost.';

  @override
  String get strictGiveUp => 'Give up';

  @override
  String get strictFailedTitle => 'Session failed';

  @override
  String get strictFailedBody =>
      'The phone stayed in your hand too long. This time doesn\'t count toward your stats or streak.';

  @override
  String get reasonFailed => 'Failed (strict mode)';

  @override
  String get ambientSoundLabel => 'Focus sound';

  @override
  String get ambientSoundHint =>
      'Plays during focus, pauses on breaks. Mixes with your own music.';

  @override
  String get ambientOff => 'Off';

  @override
  String get ambientRain => 'Rain';

  @override
  String get ambientWaves => 'Waves';

  @override
  String get ambientFireplace => 'Fireplace';

  @override
  String get ambientBrownNoise => 'Brown noise';

  @override
  String get ambientPinkNoise => 'Pink noise';

  @override
  String get yearHeatmapTitle => 'Your year';

  @override
  String get yearHeatmapHint =>
      'Each square is a day; the brighter, the more focus. Purple days were saved by the streak freeze.';

  @override
  String get yearHeatmapLocked =>
      'VIP: a year of focus at a glance, a monthly report and streak freeze.';

  @override
  String get exportReport => 'Monthly report (CSV)';

  @override
  String get reportFailed => 'Couldn\'t create the report.';

  @override
  String get streakProtected => 'Streak freeze saved a missed day';

  @override
  String get vipBenefitStats => 'Year heatmap and monthly report';

  @override
  String get vipBenefitAmbient => 'Focus sounds: rain, waves, fireplace, noise';

  @override
  String get vipBenefitFreeze =>
      'Streak freeze: one missed day a week is forgiven';

  @override
  String flipStartingIn(int seconds) {
    return 'Starting in $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Pickups: $count';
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
      other: 'Phone picked up $countString times',
      one: 'Phone picked up once',
      zero: 'Phone never picked up',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Strict mode';

  @override
  String get restartSession => 'Start again';

  @override
  String get flipIntroTitle1 => 'Put the phone face down';

  @override
  String get flipIntroBody1 =>
      'The timer runs only while the screen faces the table. Try it now.';

  @override
  String get flipIntroSensorWaiting => 'Waiting for the flip…';

  @override
  String get flipIntroSensorOk => 'Sensor works — the phone is face down';

  @override
  String get flipIntroNoSensor =>
      'The sensor isn\'t answering (a folio case can block it). You can still start sessions by hand.';

  @override
  String get flipIntroTitle2 => 'Pick it up — focus pauses';

  @override
  String get flipIntroBody2 =>
      'Every pickup pauses the timer and is counted. Put the phone back down and it goes on.';

  @override
  String get flipIntroTitle3 => 'What counts';

  @override
  String get flipIntroBody3 =>
      'Only face-down time goes to your stats and streak. Breaks don\'t need a flip. In strict mode you have 10 seconds to put the phone back, or the session fails.';

  @override
  String get flipIntroDone => 'Got it';

  @override
  String get flipIntroSkip => 'Skip';

  @override
  String get flipIntroSetting => 'How flipping works';

  @override
  String get flipIntroSettingSubtitle => 'A short tour with a sensor test';

  @override
  String get breakNoFlip => 'Take a break — you can use the phone';
}
