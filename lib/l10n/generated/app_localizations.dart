import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('uz'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Stillpoint'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @focus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focus;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @statsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load statistics.'**
  String get statsLoadFailed;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Stop and save'**
  String get clear;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @allTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get allTime;

  /// No description provided for @recentSessions.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get recentSessions;

  /// No description provided for @latestSessions.
  ///
  /// In en, this message translates to:
  /// **'Latest sessions'**
  String get latestSessions;

  /// No description provided for @partial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get partial;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @freePlan.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get freePlan;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get free;

  /// No description provided for @vip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get vip;

  /// No description provided for @sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// No description provided for @testSound.
  ///
  /// In en, this message translates to:
  /// **'Test sound'**
  String get testSound;

  /// No description provided for @soundSoftBell.
  ///
  /// In en, this message translates to:
  /// **'Soft Bell'**
  String get soundSoftBell;

  /// No description provided for @soundDigitalPing.
  ///
  /// In en, this message translates to:
  /// **'Digital Ping'**
  String get soundDigitalPing;

  /// No description provided for @soundCalmChime.
  ///
  /// In en, this message translates to:
  /// **'Calm Chime'**
  String get soundCalmChime;

  /// No description provided for @soundSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get soundSilent;

  /// No description provided for @vibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @keepScreenAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep screen awake'**
  String get keepScreenAwake;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get russian;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @breakLabel.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get breakLabel;

  /// No description provided for @cycles.
  ///
  /// In en, this message translates to:
  /// **'Cycles'**
  String get cycles;

  /// No description provided for @chooseTimeDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a time and give it your full attention.'**
  String get chooseTimeDescription;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @customTime.
  ///
  /// In en, this message translates to:
  /// **'Custom time'**
  String get customTime;

  /// No description provided for @minutesInput.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutesInput;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @completedTimeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your completed time will appear here.'**
  String get completedTimeEmpty;

  /// No description provided for @focusDescription.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro cycles: focused time followed by a short break.'**
  String get focusDescription;

  /// No description provided for @sessionPlan.
  ///
  /// In en, this message translates to:
  /// **'Session plan'**
  String get sessionPlan;

  /// No description provided for @cycleProgress.
  ///
  /// In en, this message translates to:
  /// **'Cycle {current} of {total}'**
  String cycleProgress(int current, int total);

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get sessionComplete;

  /// No description provided for @focusComplete.
  ///
  /// In en, this message translates to:
  /// **'Focus complete'**
  String get focusComplete;

  /// No description provided for @statsDescription.
  ///
  /// In en, this message translates to:
  /// **'Time as it happened. Nothing more, nothing less.'**
  String get statsDescription;

  /// No description provided for @bestDay.
  ///
  /// In en, this message translates to:
  /// **'Best day'**
  String get bestDay;

  /// No description provided for @bestDayWithDate.
  ///
  /// In en, this message translates to:
  /// **'Best day · {date}'**
  String bestDayWithDate(String date);

  /// No description provided for @averagePerActiveDay.
  ///
  /// In en, this message translates to:
  /// **'Average per active day'**
  String get averagePerActiveDay;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @partialSessions.
  ///
  /// In en, this message translates to:
  /// **'Partial sessions'**
  String get partialSessions;

  /// No description provided for @noSessionsYet.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet.'**
  String get noSessionsYet;

  /// No description provided for @flipFocusUser.
  ///
  /// In en, this message translates to:
  /// **'Stillpoint user'**
  String get flipFocusUser;

  /// No description provided for @personalize.
  ///
  /// In en, this message translates to:
  /// **'Personalize'**
  String get personalize;

  /// No description provided for @darkGrey.
  ///
  /// In en, this message translates to:
  /// **'Dark Grey'**
  String get darkGrey;

  /// No description provided for @softLight.
  ///
  /// In en, this message translates to:
  /// **'Soft Light'**
  String get softLight;

  /// No description provided for @cleanGrey.
  ///
  /// In en, this message translates to:
  /// **'Clean Grey'**
  String get cleanGrey;

  /// No description provided for @amberGold.
  ///
  /// In en, this message translates to:
  /// **'Amber Gold'**
  String get amberGold;

  /// No description provided for @vipThemeCollection.
  ///
  /// In en, this message translates to:
  /// **'Stillpoint VIP'**
  String get vipThemeCollection;

  /// No description provided for @upgradeToVip.
  ///
  /// In en, this message translates to:
  /// **'Unlock VIP'**
  String get upgradeToVip;

  /// No description provided for @vipUnlocked.
  ///
  /// In en, this message translates to:
  /// **'VIP unlocked'**
  String get vipUnlocked;

  /// No description provided for @vipDescriptionReal.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase. Unlocks detailed stats, focus sounds, streak freeze, premium themes, extra sounds and unlimited labels.'**
  String get vipDescriptionReal;

  /// No description provided for @vipUnlockedDescription.
  ///
  /// In en, this message translates to:
  /// **'Year heatmap and report are in Stats, focus sounds in Settings → Sound, themes in Personalize → Themes. Streak freeze works automatically.'**
  String get vipUnlockedDescription;

  /// No description provided for @signInToUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account first to purchase VIP.'**
  String get signInToUpgrade;

  /// No description provided for @purchasePending.
  ///
  /// In en, this message translates to:
  /// **'Finishing purchase...'**
  String get purchasePending;

  /// No description provided for @localDataOnly.
  ///
  /// In en, this message translates to:
  /// **'Local data only'**
  String get localDataOnly;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'This policy describes how Stillpoint handles data in the current beta.'**
  String get privacyIntro;

  /// No description provided for @privacyAccountsOptional.
  ///
  /// In en, this message translates to:
  /// **'Creating an account is optional. Stillpoint works fully offline without one.'**
  String get privacyAccountsOptional;

  /// No description provided for @privacyLocalStorage.
  ///
  /// In en, this message translates to:
  /// **'Timer sessions, focus sessions, statistics, theme, language, and settings always stay on the user\'s device first, whether or not an account exists.'**
  String get privacyLocalStorage;

  /// No description provided for @privacyDataStoredOnServer.
  ///
  /// In en, this message translates to:
  /// **'If you create an account, the server stores your email address, a hashed password (never the plain-text password), your timer/focus session history including the labels you give sessions, and - only if you buy VIP - your purchase token, product id, and entitlement status.'**
  String get privacyDataStoredOnServer;

  /// No description provided for @privacyBackendSync.
  ///
  /// In en, this message translates to:
  /// **'Signed-in sessions sync to our server so your history is available if you sign in on another device. This only happens after you explicitly create an account or sign in.'**
  String get privacyBackendSync;

  /// No description provided for @privacyAccountDeletion.
  ///
  /// In en, this message translates to:
  /// **'You can permanently delete your account and all of its server-side data at any time from Account -> Delete account.'**
  String get privacyAccountDeletion;

  /// No description provided for @privacyVipPurchase.
  ///
  /// In en, this message translates to:
  /// **'Stillpoint offers one optional one-time purchase (VIP lifetime unlock) through Google Play. Google Play handles your payment directly - Stillpoint never sees your card details. The purchase is verified with Google Play\'s servers before VIP is unlocked. No subscriptions are offered.'**
  String get privacyVipPurchase;

  /// No description provided for @privacyNoAnalytics.
  ///
  /// In en, this message translates to:
  /// **'The app does not include analytics or crash reporting.'**
  String get privacyNoAnalytics;

  /// No description provided for @privacyLocalDeviceApis.
  ///
  /// In en, this message translates to:
  /// **'Sound, vibration, keep-screen-awake, notifications, the home-screen widget and the motion sensor (for flip mode) use local device APIs. Motion data is read only during a flip-mode session - on Android also with the screen off, through a background service that always shows a notification - is processed on the device and is never stored or sent.'**
  String get privacyLocalDeviceApis;

  /// No description provided for @privacyFutureFeatures.
  ///
  /// In en, this message translates to:
  /// **'If analytics or crash reporting are ever added, this policy will be updated first.'**
  String get privacyFutureFeatures;

  /// No description provided for @privacyNoSale.
  ///
  /// In en, this message translates to:
  /// **'The app does not sell personal data.'**
  String get privacyNoSale;

  /// No description provided for @privacyFutureUpdate.
  ///
  /// In en, this message translates to:
  /// **'You can delete local data on this device by clearing app data or uninstalling the app; this is separate from deleting your account on the server.'**
  String get privacyFutureUpdate;

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 min} =1{1 min} other{{count} min}}'**
  String durationMinutes(int count);

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreak;

  /// No description provided for @streakDaysValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 days} =1{1 day} other{{count} days}}'**
  String streakDaysValue(int count);

  /// No description provided for @dailyFocusTime.
  ///
  /// In en, this message translates to:
  /// **'Daily focus time (30 days)'**
  String get dailyFocusTime;

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 h} other{{count} h}}'**
  String durationHours(int count);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @minutesValue.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesValue(int count);

  /// No description provided for @customTimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number between 1 and 1440.'**
  String get customTimeInvalid;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get deleteAll;

  /// No description provided for @deleteSessionConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this session?'**
  String get deleteSessionConfirmTitle;

  /// No description provided for @deleteSessionConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes the session from your local history. This can\'t be undone.'**
  String get deleteSessionConfirmMessage;

  /// No description provided for @deleteAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all sessions?'**
  String get deleteAllConfirmTitle;

  /// No description provided for @deleteAllConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes all local timer and focus history. This can\'t be undone.'**
  String get deleteAllConfirmMessage;

  /// No description provided for @sessionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Session deleted'**
  String get sessionDeleted;

  /// No description provided for @allSessionsDeleted.
  ///
  /// In en, this message translates to:
  /// **'All sessions deleted'**
  String get allSessionsDeleted;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet. Finished and stopped sessions appear here.'**
  String get historyEmpty;

  /// No description provided for @historyFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sessions match these filters.'**
  String get historyFilterEmpty;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sessions exported.'**
  String get exportSuccess;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed.'**
  String get exportFailed;

  /// No description provided for @importConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Import sessions?'**
  String get importConfirmTitle;

  /// No description provided for @importConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Sessions from the chosen file will be added to your local history. Sessions already present (by id) are skipped.'**
  String get importConfirmMessage;

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'{imported, plural, =0{No new sessions} =1{1 session} other{{imported} sessions}} imported, {skipped} skipped.'**
  String importSuccess(int imported, int skipped);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed.'**
  String get importFailed;

  /// No description provided for @importCancelled.
  ///
  /// In en, this message translates to:
  /// **'Import cancelled.'**
  String get importCancelled;

  /// No description provided for @addPreset.
  ///
  /// In en, this message translates to:
  /// **'Add preset'**
  String get addPreset;

  /// No description provided for @presetAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'That preset already exists.'**
  String get presetAlreadyExists;

  /// No description provided for @presetRemoved.
  ///
  /// In en, this message translates to:
  /// **'Preset removed.'**
  String get presetRemoved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @resumeSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue your session?'**
  String get resumeSessionTitle;

  /// No description provided for @resumeSessionMessage.
  ///
  /// In en, this message translates to:
  /// **'Stillpoint found an unfinished session that didn\'t get saved last time.'**
  String get resumeSessionMessage;

  /// No description provided for @resumeAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get resumeAction;

  /// No description provided for @discardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardAction;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get alreadyHaveAccount;

  /// No description provided for @needAccount.
  ///
  /// In en, this message translates to:
  /// **'Need an account? Create one'**
  String get needAccount;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String signedInAs(String email);

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @accountSyncNote.
  ///
  /// In en, this message translates to:
  /// **'Sessions saved from now on will sync to your account across devices.'**
  String get accountSyncNote;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and all sessions stored on the server. Local history on this device is not affected unless you also clear it from History. Enter your password to confirm.'**
  String get deleteAccountConfirmMessage;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted.'**
  String get accountDeleted;

  /// No description provided for @notifTimerRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Timer running'**
  String get notifTimerRunningTitle;

  /// No description provided for @notifFocusRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus in progress'**
  String get notifFocusRunningTitle;

  /// No description provided for @notifBreakRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Break in progress'**
  String get notifBreakRunningTitle;

  /// No description provided for @notifRunningBody.
  ///
  /// In en, this message translates to:
  /// **'Tap to return to Stillpoint'**
  String get notifRunningBody;

  /// No description provided for @notifBreakStartedTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus block {cycle} of {total} done'**
  String notifBreakStartedTitle(int cycle, int total);

  /// No description provided for @notifBreakStartedBody.
  ///
  /// In en, this message translates to:
  /// **'Time for a break: stand up, stretch, breathe.'**
  String get notifBreakStartedBody;

  /// No description provided for @notifFocusStartedTitle.
  ///
  /// In en, this message translates to:
  /// **'Break over: focus block {cycle} of {total}'**
  String notifFocusStartedTitle(int cycle, int total);

  /// No description provided for @notifFocusStartedBody.
  ///
  /// In en, this message translates to:
  /// **'Flip your phone face down and get back to it.'**
  String get notifFocusStartedBody;

  /// No description provided for @notifFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get notifFinishedTitle;

  /// No description provided for @notifFinishedBody.
  ///
  /// In en, this message translates to:
  /// **'Great work! Your focus time is saved.'**
  String get notifFinishedBody;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to focus'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'A short focus session today keeps the habit going.'**
  String get reminderBody;

  /// No description provided for @reminderGoalBody.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goal: {minutes} min of focus.'**
  String reminderGoalBody(int minutes);

  /// No description provided for @reminderStreakBody.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Keep your 1-day streak going!} other{Keep your {days}-day streak going!}}'**
  String reminderStreakBody(int days);

  /// No description provided for @notificationsSetting.
  ///
  /// In en, this message translates to:
  /// **'Session notifications'**
  String get notificationsSetting;

  /// No description provided for @notificationsSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Countdown and alerts while the app is in background'**
  String get notificationsSettingSubtitle;

  /// No description provided for @exactAlarmsSetting.
  ///
  /// In en, this message translates to:
  /// **'Precise alerts'**
  String get exactAlarmsSetting;

  /// No description provided for @exactAlarmsOn.
  ///
  /// In en, this message translates to:
  /// **'Alerts fire exactly on time'**
  String get exactAlarmsOn;

  /// No description provided for @exactAlarmsOff.
  ///
  /// In en, this message translates to:
  /// **'Allow so battery saving can\'t delay alerts'**
  String get exactAlarmsOff;

  /// No description provided for @exactAlarmDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Get alerts exactly on time'**
  String get exactAlarmDialogTitle;

  /// No description provided for @exactAlarmDialogBody.
  ///
  /// In en, this message translates to:
  /// **'To save battery, Android may delay the end-of-session alert by several minutes. Allow “Alarms & reminders” for Stillpoint so it rings on time.'**
  String get exactAlarmDialogBody;

  /// No description provided for @allowAction.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allowAction;

  /// No description provided for @notNowAction.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNowAction;

  /// No description provided for @flipModeSetting.
  ///
  /// In en, this message translates to:
  /// **'Flip to focus'**
  String get flipModeSetting;

  /// No description provided for @flipModeSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Starts when the phone is face down, pauses when it\'s picked up'**
  String get flipModeSettingSubtitle;

  /// No description provided for @dailyGoalSetting.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get dailyGoalSetting;

  /// No description provided for @dailyGoalOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get dailyGoalOff;

  /// No description provided for @remindersSetting.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get remindersSetting;

  /// No description provided for @reminderTimeSetting.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get reminderTimeSetting;

  /// No description provided for @flipToStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Flip your phone face down'**
  String get flipToStartTitle;

  /// No description provided for @flipToStartBody.
  ///
  /// In en, this message translates to:
  /// **'The timer starts as soon as the screen faces the table.'**
  String get flipToStartBody;

  /// No description provided for @startWithoutFlip.
  ///
  /// In en, this message translates to:
  /// **'Start without flipping'**
  String get startWithoutFlip;

  /// No description provided for @phonePickedUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone picked up'**
  String get phonePickedUpTitle;

  /// No description provided for @phonePickedUpBody.
  ///
  /// In en, this message translates to:
  /// **'Focus is paused. Flip the phone back down to continue.'**
  String get phonePickedUpBody;

  /// No description provided for @interruptionsValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No interruptions} =1{1 interruption} other{{count} interruptions}}'**
  String interruptionsValue(int count);

  /// No description provided for @goalProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} min'**
  String goalProgress(int done, int goal);

  /// No description provided for @goalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached!'**
  String get goalReached;

  /// No description provided for @goalRemaining.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min to go'**
  String goalRemaining(int minutes);

  /// No description provided for @focusedTodayValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min focused today'**
  String focusedTodayValue(int minutes);

  /// No description provided for @setDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Set a daily goal'**
  String get setDailyGoal;

  /// No description provided for @tagLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get tagLabel;

  /// No description provided for @tagNone.
  ///
  /// In en, this message translates to:
  /// **'No label'**
  String get tagNone;

  /// No description provided for @tagWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get tagWork;

  /// No description provided for @tagStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get tagStudy;

  /// No description provided for @tagReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get tagReading;

  /// No description provided for @addTag.
  ///
  /// In en, this message translates to:
  /// **'New label'**
  String get addTag;

  /// No description provided for @tagNameHint.
  ///
  /// In en, this message translates to:
  /// **'Label name'**
  String get tagNameHint;

  /// No description provided for @tagDuplicate.
  ///
  /// In en, this message translates to:
  /// **'That label already exists'**
  String get tagDuplicate;

  /// No description provided for @tagInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to 24 characters'**
  String get tagInvalid;

  /// No description provided for @tagLimitReached.
  ///
  /// In en, this message translates to:
  /// **'The free version has up to {limit} labels. VIP removes the limit.'**
  String tagLimitReached(int limit);

  /// No description provided for @removeTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove label “{name}”?'**
  String removeTagTitle(String name);

  /// No description provided for @removeTagMessage.
  ///
  /// In en, this message translates to:
  /// **'Past sessions keep their label.'**
  String get removeTagMessage;

  /// No description provided for @removeAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeAction;

  /// No description provided for @byTagTitle.
  ///
  /// In en, this message translates to:
  /// **'By label'**
  String get byTagTitle;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @achievementUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Achievement unlocked: {name}'**
  String achievementUnlocked(String name);

  /// No description provided for @achievementsProgress.
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total}'**
  String achievementsProgress(int unlocked, int total);

  /// No description provided for @achFirstFocus.
  ///
  /// In en, this message translates to:
  /// **'First focus'**
  String get achFirstFocus;

  /// No description provided for @achFirstFocusDesc.
  ///
  /// In en, this message translates to:
  /// **'Finish your first session'**
  String get achFirstFocusDesc;

  /// No description provided for @achSessions10.
  ///
  /// In en, this message translates to:
  /// **'Warming up'**
  String get achSessions10;

  /// No description provided for @achSessions10Desc.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 sessions'**
  String get achSessions10Desc;

  /// No description provided for @achSessions50.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get achSessions50;

  /// No description provided for @achSessions50Desc.
  ///
  /// In en, this message translates to:
  /// **'Finish 50 sessions'**
  String get achSessions50Desc;

  /// No description provided for @achSessions100.
  ///
  /// In en, this message translates to:
  /// **'Centurion'**
  String get achSessions100;

  /// No description provided for @achSessions100Desc.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 sessions'**
  String get achSessions100Desc;

  /// No description provided for @achHours1.
  ///
  /// In en, this message translates to:
  /// **'First hour'**
  String get achHours1;

  /// No description provided for @achHours1Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus for 1 hour in total'**
  String get achHours1Desc;

  /// No description provided for @achHours10.
  ///
  /// In en, this message translates to:
  /// **'Ten hours'**
  String get achHours10;

  /// No description provided for @achHours10Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus for 10 hours in total'**
  String get achHours10Desc;

  /// No description provided for @achHours50.
  ///
  /// In en, this message translates to:
  /// **'Deep diver'**
  String get achHours50;

  /// No description provided for @achHours50Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus for 50 hours in total'**
  String get achHours50Desc;

  /// No description provided for @achHours100.
  ///
  /// In en, this message translates to:
  /// **'Master of focus'**
  String get achHours100;

  /// No description provided for @achHours100Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus for 100 hours in total'**
  String get achHours100Desc;

  /// No description provided for @achStreak3.
  ///
  /// In en, this message translates to:
  /// **'On a roll'**
  String get achStreak3;

  /// No description provided for @achStreak3Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus 3 days in a row'**
  String get achStreak3Desc;

  /// No description provided for @achStreak7.
  ///
  /// In en, this message translates to:
  /// **'Week strong'**
  String get achStreak7;

  /// No description provided for @achStreak7Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus 7 days in a row'**
  String get achStreak7Desc;

  /// No description provided for @achStreak30.
  ///
  /// In en, this message translates to:
  /// **'Unstoppable'**
  String get achStreak30;

  /// No description provided for @achStreak30Desc.
  ///
  /// In en, this message translates to:
  /// **'Focus 30 days in a row'**
  String get achStreak30Desc;

  /// No description provided for @achDeepWork.
  ///
  /// In en, this message translates to:
  /// **'Deep work'**
  String get achDeepWork;

  /// No description provided for @achDeepWorkDesc.
  ///
  /// In en, this message translates to:
  /// **'Finish a single session of 60+ minutes'**
  String get achDeepWorkDesc;

  /// No description provided for @achEarlyBird.
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get achEarlyBird;

  /// No description provided for @achEarlyBirdDesc.
  ///
  /// In en, this message translates to:
  /// **'Finish a session before 9 AM'**
  String get achEarlyBirdDesc;

  /// No description provided for @achNightOwl.
  ///
  /// In en, this message translates to:
  /// **'Night owl'**
  String get achNightOwl;

  /// No description provided for @achNightOwlDesc.
  ///
  /// In en, this message translates to:
  /// **'Finish a session after 10 PM'**
  String get achNightOwlDesc;

  /// No description provided for @achGoalWeek.
  ///
  /// In en, this message translates to:
  /// **'Goal getter'**
  String get achGoalWeek;

  /// No description provided for @achGoalWeekDesc.
  ///
  /// In en, this message translates to:
  /// **'Reach your daily goal on 7 days'**
  String get achGoalWeekDesc;

  /// No description provided for @shareWeek.
  ///
  /// In en, this message translates to:
  /// **'Share my week'**
  String get shareWeek;

  /// No description provided for @shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAction;

  /// No description provided for @shareCardTitle.
  ///
  /// In en, this message translates to:
  /// **'My focus week'**
  String get shareCardTitle;

  /// No description provided for @shareCardFooter.
  ///
  /// In en, this message translates to:
  /// **'Stillpoint · Pomodoro & focus timer'**
  String get shareCardFooter;

  /// No description provided for @shareText.
  ///
  /// In en, this message translates to:
  /// **'My focus week in Stillpoint: {hours}. Try it:'**
  String shareText(String hours);

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share right now'**
  String get shareFailed;

  /// No description provided for @forestNight.
  ///
  /// In en, this message translates to:
  /// **'Forest Night'**
  String get forestNight;

  /// No description provided for @oceanDeep.
  ///
  /// In en, this message translates to:
  /// **'Ocean Deep'**
  String get oceanDeep;

  /// No description provided for @soundSingingBowl.
  ///
  /// In en, this message translates to:
  /// **'Singing bowl'**
  String get soundSingingBowl;

  /// No description provided for @soundWoodBlock.
  ///
  /// In en, this message translates to:
  /// **'Wood block'**
  String get soundWoodBlock;

  /// No description provided for @vipOnly.
  ///
  /// In en, this message translates to:
  /// **'Available with VIP'**
  String get vipOnly;

  /// No description provided for @vipBenefitThemes.
  ///
  /// In en, this message translates to:
  /// **'3 premium themes'**
  String get vipBenefitThemes;

  /// No description provided for @vipBenefitSounds.
  ///
  /// In en, this message translates to:
  /// **'2 extra completion sounds'**
  String get vipBenefitSounds;

  /// No description provided for @vipBenefitTags.
  ///
  /// In en, this message translates to:
  /// **'Unlimited session labels'**
  String get vipBenefitTags;

  /// No description provided for @widgetStart.
  ///
  /// In en, this message translates to:
  /// **'Start {minutes} min'**
  String widgetStart(int minutes);

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @vipPendingPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment is pending. VIP unlocks automatically once Google confirms it.'**
  String get vipPendingPayment;

  /// No description provided for @vipNotFound.
  ///
  /// In en, this message translates to:
  /// **'No VIP purchase found on this Google account.'**
  String get vipNotFound;

  /// No description provided for @upgradeToVipPrice.
  ///
  /// In en, this message translates to:
  /// **'Unlock VIP · {price}'**
  String upgradeToVipPrice(String price);

  /// No description provided for @storeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Play is not available on this device.'**
  String get storeUnavailable;

  /// No description provided for @vipUnavailable.
  ///
  /// In en, this message translates to:
  /// **'VIP is not available for purchase yet.'**
  String get vipUnavailable;

  /// No description provided for @vipOneTime.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase. No subscription.'**
  String get vipOneTime;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase did not go through.'**
  String get purchaseFailed;

  /// No description provided for @modeCountdown.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get modeCountdown;

  /// No description provided for @modeStopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get modeStopwatch;

  /// No description provided for @modePomodoro.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro'**
  String get modePomodoro;

  /// No description provided for @modeInterval.
  ///
  /// In en, this message translates to:
  /// **'Intervals'**
  String get modeInterval;

  /// No description provided for @modeMulti.
  ///
  /// In en, this message translates to:
  /// **'Multi-timer'**
  String get modeMulti;

  /// No description provided for @modeScenario.
  ///
  /// In en, this message translates to:
  /// **'Scenario'**
  String get modeScenario;

  /// No description provided for @stageTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get stageTimer;

  /// No description provided for @stagePrepare.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get stagePrepare;

  /// No description provided for @stageWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get stageWork;

  /// No description provided for @stageRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get stageRest;

  /// No description provided for @stageLongRest.
  ///
  /// In en, this message translates to:
  /// **'Long break'**
  String get stageLongRest;

  /// No description provided for @stageCooldown.
  ///
  /// In en, this message translates to:
  /// **'Cool-down'**
  String get stageCooldown;

  /// No description provided for @stageWarmUp.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get stageWarmUp;

  /// No description provided for @stageLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get stageLearn;

  /// No description provided for @stageReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get stageReview;

  /// No description provided for @stageSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get stageSet;

  /// No description provided for @stageInhale.
  ///
  /// In en, this message translates to:
  /// **'Inhale'**
  String get stageInhale;

  /// No description provided for @stageHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get stageHold;

  /// No description provided for @stageExhale.
  ///
  /// In en, this message translates to:
  /// **'Exhale'**
  String get stageExhale;

  /// No description provided for @stageSettle.
  ///
  /// In en, this message translates to:
  /// **'Settle in'**
  String get stageSettle;

  /// No description provided for @stageMeditate.
  ///
  /// In en, this message translates to:
  /// **'Meditate'**
  String get stageMeditate;

  /// No description provided for @stageReturn.
  ///
  /// In en, this message translates to:
  /// **'Come back'**
  String get stageReturn;

  /// No description provided for @stageStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get stageStretch;

  /// No description provided for @stagePlanDay.
  ///
  /// In en, this message translates to:
  /// **'Plan the day'**
  String get stagePlanDay;

  /// No description provided for @stageRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get stageRead;

  /// No description provided for @stageRound.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get stageRound;

  /// No description provided for @categoryWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get categoryWork;

  /// No description provided for @categoryStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get categoryStudy;

  /// No description provided for @categorySport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get categorySport;

  /// No description provided for @categoryCooking.
  ///
  /// In en, this message translates to:
  /// **'Cooking'**
  String get categoryCooking;

  /// No description provided for @categoryRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get categoryRest;

  /// No description provided for @categorySleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get categorySleep;

  /// No description provided for @categoryMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get categoryMeditation;

  /// No description provided for @categoryGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get categoryGames;

  /// No description provided for @categoryHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get categoryHome;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @statusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get statusReady;

  /// No description provided for @statusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get statusRunning;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you'**
  String get statusWaiting;

  /// No description provided for @statusFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get statusFinished;

  /// No description provided for @reasonCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get reasonCompleted;

  /// No description provided for @reasonStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped early'**
  String get reasonStopped;

  /// No description provided for @tplPomodoro.
  ///
  /// In en, this message translates to:
  /// **'Classic Pomodoro'**
  String get tplPomodoro;

  /// No description provided for @tplPomodoroDesc.
  ///
  /// In en, this message translates to:
  /// **'4 × 25 min work with 5 min breaks, then a 15 min break'**
  String get tplPomodoroDesc;

  /// No description provided for @tplDeepWork.
  ///
  /// In en, this message translates to:
  /// **'Deep work'**
  String get tplDeepWork;

  /// No description provided for @tplDeepWorkDesc.
  ///
  /// In en, this message translates to:
  /// **'3 × 50 min of focus with 10 min breaks'**
  String get tplDeepWorkDesc;

  /// No description provided for @tplStudy.
  ///
  /// In en, this message translates to:
  /// **'Study session'**
  String get tplStudy;

  /// No description provided for @tplStudyDesc.
  ///
  /// In en, this message translates to:
  /// **'3 × 45 min learning blocks and a 15 min review'**
  String get tplStudyDesc;

  /// No description provided for @tplHiit.
  ///
  /// In en, this message translates to:
  /// **'HIIT'**
  String get tplHiit;

  /// No description provided for @tplHiitDesc.
  ///
  /// In en, this message translates to:
  /// **'Warm-up, 10 rounds of 40 s work / 20 s rest, cool-down'**
  String get tplHiitDesc;

  /// No description provided for @tplTabata.
  ///
  /// In en, this message translates to:
  /// **'Tabata'**
  String get tplTabata;

  /// No description provided for @tplTabataDesc.
  ///
  /// In en, this message translates to:
  /// **'8 rounds of 20 s all-out / 10 s rest'**
  String get tplTabataDesc;

  /// No description provided for @tplStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength sets'**
  String get tplStrength;

  /// No description provided for @tplStrengthDesc.
  ///
  /// In en, this message translates to:
  /// **'5 sets with 90 s rest; waits for you after each set'**
  String get tplStrengthDesc;

  /// No description provided for @tplEggs.
  ///
  /// In en, this message translates to:
  /// **'Boiled eggs'**
  String get tplEggs;

  /// No description provided for @tplEggsDesc.
  ///
  /// In en, this message translates to:
  /// **'Medium-boiled; a reminder one minute before'**
  String get tplEggsDesc;

  /// No description provided for @tplTea.
  ///
  /// In en, this message translates to:
  /// **'Tea'**
  String get tplTea;

  /// No description provided for @tplPasta.
  ///
  /// In en, this message translates to:
  /// **'Pasta'**
  String get tplPasta;

  /// No description provided for @tplBreathing.
  ///
  /// In en, this message translates to:
  /// **'Box breathing'**
  String get tplBreathing;

  /// No description provided for @tplBreathingDesc.
  ///
  /// In en, this message translates to:
  /// **'Inhale, hold, exhale, hold — 4 s each, 8 rounds'**
  String get tplBreathingDesc;

  /// No description provided for @tplMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get tplMeditation;

  /// No description provided for @tplMeditationDesc.
  ///
  /// In en, this message translates to:
  /// **'10 minutes with a gentle start and end'**
  String get tplMeditationDesc;

  /// No description provided for @tplNap.
  ///
  /// In en, this message translates to:
  /// **'Power nap'**
  String get tplNap;

  /// No description provided for @tplNapDesc.
  ///
  /// In en, this message translates to:
  /// **'20 minutes, so you wake up fresh'**
  String get tplNapDesc;

  /// No description provided for @tplSleep.
  ///
  /// In en, this message translates to:
  /// **'Wind down'**
  String get tplSleep;

  /// No description provided for @tplSleepDesc.
  ///
  /// In en, this message translates to:
  /// **'30 minutes to unwind before sleep'**
  String get tplSleepDesc;

  /// No description provided for @tplMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning routine'**
  String get tplMorning;

  /// No description provided for @tplMorningDesc.
  ///
  /// In en, this message translates to:
  /// **'Stretch, plan the day, read'**
  String get tplMorningDesc;

  /// No description provided for @tplGameRounds.
  ///
  /// In en, this message translates to:
  /// **'Game rounds'**
  String get tplGameRounds;

  /// No description provided for @tplGameRoundsDesc.
  ///
  /// In en, this message translates to:
  /// **'3 rounds of 3 min; waits between rounds'**
  String get tplGameRoundsDesc;

  /// No description provided for @tplCleaning.
  ///
  /// In en, this message translates to:
  /// **'Quick tidy-up'**
  String get tplCleaning;

  /// No description provided for @tplCleaningDesc.
  ///
  /// In en, this message translates to:
  /// **'15 minutes of focused cleaning'**
  String get tplCleaningDesc;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String timeRemaining(String time);

  /// No description provided for @elapsedTime.
  ///
  /// In en, this message translates to:
  /// **'{time} elapsed'**
  String elapsedTime(String time);

  /// No description provided for @resetAction.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetAction;

  /// No description provided for @resetTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset this timer?'**
  String get resetTimerTitle;

  /// No description provided for @resetTimerMessage.
  ///
  /// In en, this message translates to:
  /// **'It goes back to the start. Time spent so far is saved to history.'**
  String get resetTimerMessage;

  /// No description provided for @finishAction.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finishAction;

  /// No description provided for @finishTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish now?'**
  String get finishTimerTitle;

  /// No description provided for @finishTimerMessage.
  ///
  /// In en, this message translates to:
  /// **'The timer stops and is saved to history as stopped early.'**
  String get finishTimerMessage;

  /// No description provided for @nextAction.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextAction;

  /// No description provided for @repeatAction.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeatAction;

  /// No description provided for @lapAction.
  ///
  /// In en, this message translates to:
  /// **'Lap'**
  String get lapAction;

  /// No description provided for @minusMinute.
  ///
  /// In en, this message translates to:
  /// **'−1 min'**
  String get minusMinute;

  /// No description provided for @plusMinute.
  ///
  /// In en, this message translates to:
  /// **'+1 min'**
  String get plusMinute;

  /// No description provided for @plusFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'+5 min'**
  String get plusFiveMinutes;

  /// No description provided for @skipStage.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipStage;

  /// No description provided for @fullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get fullscreen;

  /// No description provided for @exitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen'**
  String get exitFullscreen;

  /// No description provided for @holdToReset.
  ///
  /// In en, this message translates to:
  /// **'Press and hold to reset'**
  String get holdToReset;

  /// No description provided for @pomodoroSessionOf.
  ///
  /// In en, this message translates to:
  /// **'Session {current} of {total}'**
  String pomodoroSessionOf(int current, int total);

  /// No description provided for @pomodoroDone.
  ///
  /// In en, this message translates to:
  /// **'{count} sessions done'**
  String pomodoroDone(int count);

  /// No description provided for @roundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {current} of {total}'**
  String roundOf(int current, int total);

  /// No description provided for @cycleOf.
  ///
  /// In en, this message translates to:
  /// **'Cycle {current} of {total}'**
  String cycleOf(int current, int total);

  /// No description provided for @cycleNumber.
  ///
  /// In en, this message translates to:
  /// **'Cycle {current}'**
  String cycleNumber(int current);

  /// No description provided for @nextStage.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}, {duration}'**
  String nextStage(String name, String duration);

  /// No description provided for @overallProgress.
  ///
  /// In en, this message translates to:
  /// **'Overall progress'**
  String get overallProgress;

  /// No description provided for @totalLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left in total'**
  String totalLeft(String time);

  /// No description provided for @lapNumber.
  ///
  /// In en, this message translates to:
  /// **'Lap {number}'**
  String lapNumber(int number);

  /// No description provided for @lapsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lap} other{{count} laps}}'**
  String lapsTitle(int count);

  /// No description provided for @lapTime.
  ///
  /// In en, this message translates to:
  /// **'Lap'**
  String get lapTime;

  /// No description provided for @lapTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get lapTotal;

  /// No description provided for @lapDiff.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get lapDiff;

  /// No description provided for @lapBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get lapBest;

  /// No description provided for @lapWorst.
  ///
  /// In en, this message translates to:
  /// **'Slowest'**
  String get lapWorst;

  /// No description provided for @lapAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get lapAverage;

  /// No description provided for @noLapsYet.
  ///
  /// In en, this message translates to:
  /// **'Press Lap to record split times.'**
  String get noLapsYet;

  /// No description provided for @sortByNumber.
  ///
  /// In en, this message translates to:
  /// **'Sort by number'**
  String get sortByNumber;

  /// No description provided for @sortByLapTime.
  ///
  /// In en, this message translates to:
  /// **'Sort by lap time'**
  String get sortByLapTime;

  /// No description provided for @copyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyAction;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @renameAction.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameAction;

  /// No description provided for @timerNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get timerNameHint;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @timerGone.
  ///
  /// In en, this message translates to:
  /// **'This timer is no longer running.'**
  String get timerGone;

  /// No description provided for @tooManyTimers.
  ///
  /// In en, this message translates to:
  /// **'Too many timers. Remove finished ones first.'**
  String get tooManyTimers;

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count} s'**
  String durationSeconds(int count);

  /// No description provided for @unitHours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get unitHours;

  /// No description provided for @unitMinutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get unitMinutes;

  /// No description provided for @unitSeconds.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get unitSeconds;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @tapToType.
  ///
  /// In en, this message translates to:
  /// **'Tap to type a duration'**
  String get tapToType;

  /// No description provided for @enterDuration.
  ///
  /// In en, this message translates to:
  /// **'Enter duration'**
  String get enterDuration;

  /// No description provided for @typeDigits.
  ///
  /// In en, this message translates to:
  /// **'Type digits'**
  String get typeDigits;

  /// No description provided for @keypadHint.
  ///
  /// In en, this message translates to:
  /// **'Digits fill from the right: 1 5 3 0 = 15:30'**
  String get keypadHint;

  /// No description provided for @clearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearAction;

  /// No description provided for @deleteDigit.
  ///
  /// In en, this message translates to:
  /// **'Delete digit'**
  String get deleteDigit;

  /// No description provided for @timerDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} is done'**
  String timerDoneTitle(String name);

  /// No description provided for @timerDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Open the app to repeat, extend or close it.'**
  String get timerDoneBody;

  /// No description provided for @stageEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}: stage over'**
  String stageEndedTitle(String name);

  /// No description provided for @stageWaitingBody.
  ///
  /// In en, this message translates to:
  /// **'Tap Next in the app to continue.'**
  String get stageWaitingBody;

  /// No description provided for @nextStageStarted.
  ///
  /// In en, this message translates to:
  /// **'Next stage started'**
  String get nextStageStarted;

  /// No description provided for @packMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get packMinimal;

  /// No description provided for @packDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get packDigital;

  /// No description provided for @packSoft.
  ///
  /// In en, this message translates to:
  /// **'Soft'**
  String get packSoft;

  /// No description provided for @packSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get packSport;

  /// No description provided for @eventStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get eventStart;

  /// No description provided for @eventWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning before end'**
  String get eventWarning;

  /// No description provided for @eventLastSeconds.
  ///
  /// In en, this message translates to:
  /// **'Last 3 seconds'**
  String get eventLastSeconds;

  /// No description provided for @eventFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get eventFinish;

  /// No description provided for @eventWorkStart.
  ///
  /// In en, this message translates to:
  /// **'Work starts'**
  String get eventWorkStart;

  /// No description provided for @eventRestStart.
  ///
  /// In en, this message translates to:
  /// **'Rest starts'**
  String get eventRestStart;

  /// No description provided for @ringThin.
  ///
  /// In en, this message translates to:
  /// **'Thin'**
  String get ringThin;

  /// No description provided for @ringThick.
  ///
  /// In en, this message translates to:
  /// **'Thick'**
  String get ringThick;

  /// No description provided for @ringDouble.
  ///
  /// In en, this message translates to:
  /// **'Double'**
  String get ringDouble;

  /// No description provided for @ringMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get ringMinimal;

  /// No description provided for @ringGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get ringGlow;

  /// No description provided for @timersTab.
  ///
  /// In en, this message translates to:
  /// **'Timers'**
  String get timersTab;

  /// No description provided for @activeSessionsAction.
  ///
  /// In en, this message translates to:
  /// **'Active timers'**
  String get activeSessionsAction;

  /// No description provided for @libraryAction.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryAction;

  /// No description provided for @historyStatsAction.
  ///
  /// In en, this message translates to:
  /// **'Timer history & stats'**
  String get historyStatsAction;

  /// No description provided for @timerSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'Timer settings'**
  String get timerSettingsAction;

  /// No description provided for @importExportAction.
  ///
  /// In en, this message translates to:
  /// **'Import / export'**
  String get importExportAction;

  /// No description provided for @newTimerAction.
  ///
  /// In en, this message translates to:
  /// **'New timer'**
  String get newTimerAction;

  /// No description provided for @quickPresetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick presets'**
  String get quickPresetsTitle;

  /// No description provided for @editPresetsAction.
  ///
  /// In en, this message translates to:
  /// **'Edit presets'**
  String get editPresetsAction;

  /// No description provided for @addPresetAction.
  ///
  /// In en, this message translates to:
  /// **'Add preset'**
  String get addPresetAction;

  /// No description provided for @presetLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get presetLabelHint;

  /// No description provided for @presetLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to 30 presets.'**
  String get presetLimitReached;

  /// No description provided for @suggestedTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggestedTitle;

  /// No description provided for @suggestionReason.
  ///
  /// In en, this message translates to:
  /// **'Started {count} times'**
  String suggestionReason(int count);

  /// No description provided for @suggestionsExplain.
  ///
  /// In en, this message translates to:
  /// **'Suggestions come only from timers you start here and stay on this device.'**
  String get suggestionsExplain;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @repeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeatLabel;

  /// No description provided for @repeatOnce.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get repeatOnce;

  /// No description provided for @repeatTimes.
  ///
  /// In en, this message translates to:
  /// **'{count} times'**
  String repeatTimes(int count);

  /// No description provided for @repeatForever.
  ///
  /// In en, this message translates to:
  /// **'Until stopped'**
  String get repeatForever;

  /// No description provided for @warningsLabel.
  ///
  /// In en, this message translates to:
  /// **'Warn before the end'**
  String get warningsLabel;

  /// No description provided for @customWarning.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get customWarning;

  /// No description provided for @setDurationFirst.
  ///
  /// In en, this message translates to:
  /// **'Set a duration first.'**
  String get setDurationFirst;

  /// No description provided for @pomodoroWorkLabel.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get pomodoroWorkLabel;

  /// No description provided for @pomodoroShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Short break'**
  String get pomodoroShortLabel;

  /// No description provided for @pomodoroLongLabel.
  ///
  /// In en, this message translates to:
  /// **'Long break'**
  String get pomodoroLongLabel;

  /// No description provided for @pomodoroBeforeLongLabel.
  ///
  /// In en, this message translates to:
  /// **'Sessions before a long break'**
  String get pomodoroBeforeLongLabel;

  /// No description provided for @pomodoroCyclesLabel.
  ///
  /// In en, this message translates to:
  /// **'Cycles'**
  String get pomodoroCyclesLabel;

  /// No description provided for @autoStartNextLabel.
  ///
  /// In en, this message translates to:
  /// **'Start the next stage automatically'**
  String get autoStartNextLabel;

  /// No description provided for @projectLabel.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get projectLabel;

  /// No description provided for @taskLabel.
  ///
  /// In en, this message translates to:
  /// **'Current task'**
  String get taskLabel;

  /// No description provided for @todayWork.
  ///
  /// In en, this message translates to:
  /// **'Today: {duration} of work'**
  String todayWork(String duration);

  /// No description provided for @skipBreakAction.
  ///
  /// In en, this message translates to:
  /// **'Skip break'**
  String get skipBreakAction;

  /// No description provided for @endCycleAction.
  ///
  /// In en, this message translates to:
  /// **'End cycle'**
  String get endCycleAction;

  /// No description provided for @workoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workoutsTitle;

  /// No description provided for @newWorkoutAction.
  ///
  /// In en, this message translates to:
  /// **'New workout'**
  String get newWorkoutAction;

  /// No description provided for @stagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stage} other{{count} stages}}'**
  String stagesCount(int count);

  /// No description provided for @foreverLabel.
  ///
  /// In en, this message translates to:
  /// **'repeats until stopped'**
  String get foreverLabel;

  /// No description provided for @multiEmpty.
  ///
  /// In en, this message translates to:
  /// **'No timers yet. Add several to run them side by side — each one is independent.'**
  String get multiEmpty;

  /// No description provided for @addTimerAction.
  ///
  /// In en, this message translates to:
  /// **'Add timer'**
  String get addTimerAction;

  /// No description provided for @searchTimersHint.
  ///
  /// In en, this message translates to:
  /// **'Search timers'**
  String get searchTimersHint;

  /// No description provided for @pauseAllAction.
  ///
  /// In en, this message translates to:
  /// **'Pause all'**
  String get pauseAllAction;

  /// No description provided for @colorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get colorLabel;

  /// No description provided for @showAllTimers.
  ///
  /// In en, this message translates to:
  /// **'Back to setup'**
  String get showAllTimers;

  /// No description provided for @currentTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Current timer'**
  String get currentTimerTitle;

  /// No description provided for @otherRunningCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more timer running} other{{count} more timers running}}'**
  String otherRunningCount(int count);

  /// No description provided for @activeSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Active timers'**
  String get activeSessionsTitle;

  /// No description provided for @noActiveTimers.
  ///
  /// In en, this message translates to:
  /// **'Nothing is running right now.'**
  String get noActiveTimers;

  /// No description provided for @nextToFinish.
  ///
  /// In en, this message translates to:
  /// **'Next to finish: {name} in {time}'**
  String nextToFinish(String name, String time);

  /// No description provided for @activeSummary.
  ///
  /// In en, this message translates to:
  /// **'{running} running · {paused} paused'**
  String activeSummary(int running, int paused);

  /// No description provided for @sortByEndTime.
  ///
  /// In en, this message translates to:
  /// **'Sort by end time'**
  String get sortByEndTime;

  /// No description provided for @groupByCategory.
  ///
  /// In en, this message translates to:
  /// **'Group by category'**
  String get groupByCategory;

  /// No description provided for @clearFinishedAction.
  ///
  /// In en, this message translates to:
  /// **'Clear finished'**
  String get clearFinishedAction;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryTitle;

  /// No description provided for @templatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get templatesTitle;

  /// No description provided for @myProgramsTitle.
  ///
  /// In en, this message translates to:
  /// **'My programs'**
  String get myProgramsTitle;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @allFilter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allFilter;

  /// No description provided for @searchProgramsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get searchProgramsHint;

  /// No description provided for @newProgramAction.
  ///
  /// In en, this message translates to:
  /// **'New program'**
  String get newProgramAction;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @duplicateAction.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicateAction;

  /// No description provided for @deleteProgramTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String deleteProgramTitle(String name);

  /// No description provided for @deleteProgramMessage.
  ///
  /// In en, this message translates to:
  /// **'Timers already running from it keep going.'**
  String get deleteProgramMessage;

  /// No description provided for @addFavoriteAction.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addFavoriteAction;

  /// No description provided for @removeFavoriteAction.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavoriteAction;

  /// No description provided for @copyName.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String copyName(String name);

  /// No description provided for @emptyLibrary.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches. Try another search or category.'**
  String get emptyLibrary;

  /// No description provided for @saveAsProgramAction.
  ///
  /// In en, this message translates to:
  /// **'Save as program'**
  String get saveAsProgramAction;

  /// No description provided for @programSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your library'**
  String get programSaved;

  /// No description provided for @moveAction.
  ///
  /// In en, this message translates to:
  /// **'Move to category'**
  String get moveAction;

  /// No description provided for @editorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New program'**
  String get editorNewTitle;

  /// No description provided for @editorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit program'**
  String get editorEditTitle;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @iconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get iconLabel;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @addBlockAction.
  ///
  /// In en, this message translates to:
  /// **'Add block'**
  String get addBlockAction;

  /// No description provided for @addStageAction.
  ///
  /// In en, this message translates to:
  /// **'Add stage'**
  String get addStageAction;

  /// No description provided for @blockTitle.
  ///
  /// In en, this message translates to:
  /// **'Block {number}'**
  String blockTitle(int number);

  /// No description provided for @blockRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat block'**
  String get blockRepeatLabel;

  /// No description provided for @stageNameHint.
  ///
  /// In en, this message translates to:
  /// **'Stage name (optional)'**
  String get stageNameHint;

  /// No description provided for @programRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat whole program'**
  String get programRepeatLabel;

  /// No description provided for @autoAdvanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue automatically'**
  String get autoAdvanceLabel;

  /// No description provided for @autoAdvanceHint.
  ///
  /// In en, this message translates to:
  /// **'When off, it waits for you at the end of every stage.'**
  String get autoAdvanceHint;

  /// No description provided for @previewTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewTitle;

  /// No description provided for @totalDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {duration}'**
  String totalDurationLabel(String duration);

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give it a name.'**
  String get nameRequired;

  /// No description provided for @discardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// No description provided for @removeStageAction.
  ///
  /// In en, this message translates to:
  /// **'Remove stage'**
  String get removeStageAction;

  /// No description provided for @removeBlockAction.
  ///
  /// In en, this message translates to:
  /// **'Remove block'**
  String get removeBlockAction;

  /// No description provided for @moveUpAction.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUpAction;

  /// No description provided for @moveDownAction.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDownAction;

  /// No description provided for @startNowAction.
  ///
  /// In en, this message translates to:
  /// **'Start now'**
  String get startNowAction;

  /// No description provided for @editorIntro.
  ///
  /// In en, this message translates to:
  /// **'A program is a list of stages. Group stages into a block to repeat them, e.g. 40 s work + 20 s rest × 10.'**
  String get editorIntro;

  /// No description provided for @timerFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} finished'**
  String timerFinishedTitle(String name);

  /// No description provided for @howDidItGo.
  ///
  /// In en, this message translates to:
  /// **'How did it go? (optional, only for you)'**
  String get howDidItGo;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get noteHint;

  /// No description provided for @closeAction.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeAction;

  /// No description provided for @rateValue.
  ///
  /// In en, this message translates to:
  /// **'{rating} of 5'**
  String rateValue(int rating);

  /// No description provided for @activityTitle.
  ///
  /// In en, this message translates to:
  /// **'Timer history'**
  String get activityTitle;

  /// No description provided for @overviewTab.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTab;

  /// No description provided for @historyTab.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTab;

  /// No description provided for @totalTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get totalTimeLabel;

  /// No description provided for @completedLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedLabel;

  /// No description provided for @stoppedLabel.
  ///
  /// In en, this message translates to:
  /// **'Stopped early'**
  String get stoppedLabel;

  /// No description provided for @averageLabel.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get averageLabel;

  /// No description provided for @longestLabel.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get longestLabel;

  /// No description provided for @byModeTitle.
  ///
  /// In en, this message translates to:
  /// **'By mode'**
  String get byModeTitle;

  /// No description provided for @byCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get byCategoryTitle;

  /// No description provided for @dailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 14 days'**
  String get dailyTitle;

  /// No description provided for @weeklyTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 8 weeks'**
  String get weeklyTitle;

  /// No description provided for @monthlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get monthlyTitle;

  /// No description provided for @periodCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'This week vs last week'**
  String get periodCompareTitle;

  /// No description provided for @topProgramsTitle.
  ///
  /// In en, this message translates to:
  /// **'Most used'**
  String get topProgramsTitle;

  /// No description provided for @noActivityYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet. Finished and stopped timers appear here.'**
  String get noActivityYet;

  /// No description provided for @completedFilter.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedFilter;

  /// No description provided for @stoppedFilter.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get stoppedFilter;

  /// No description provided for @newestSort.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newestSort;

  /// No description provided for @longestSort.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get longestSort;

  /// No description provided for @searchHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Search history'**
  String get searchHistoryHint;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get deleteEntryTitle;

  /// No description provided for @clearActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all timer history?'**
  String get clearActivityTitle;

  /// No description provided for @clearActivityMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes every entry in timer history from this device. Focus sessions are not affected.'**
  String get clearActivityMessage;

  /// No description provided for @plannedLabel.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get plannedLabel;

  /// No description provided for @actualLabel.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get actualLabel;

  /// No description provided for @startedLabel.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get startedLabel;

  /// No description provided for @endedLabel.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get endedLabel;

  /// No description provided for @resultLabel.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultLabel;

  /// No description provided for @stagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get stagesLabel;

  /// No description provided for @workTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Work time'**
  String get workTimeLabel;

  /// No description provided for @exportCsvAction.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsvAction;

  /// No description provided for @ratingLabel.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get ratingLabel;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @changeUp.
  ///
  /// In en, this message translates to:
  /// **'+{percent}% vs last week'**
  String changeUp(int percent);

  /// No description provided for @changeDown.
  ///
  /// In en, this message translates to:
  /// **'−{percent}% vs last week'**
  String changeDown(int percent);

  /// No description provided for @sessionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session} other{{count} sessions}}'**
  String sessionsCount(int count);

  /// No description provided for @skippedEntries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry couldn\'t be read and was skipped.} other{{count} entries couldn\'t be read and were skipped.}}'**
  String skippedEntries(int count);

  /// No description provided for @soundsSection.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get soundsSection;

  /// No description provided for @soundPackLabel.
  ///
  /// In en, this message translates to:
  /// **'Sound set'**
  String get soundPackLabel;

  /// No description provided for @volumeLabel.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volumeLabel;

  /// No description provided for @previewAction.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewAction;

  /// No description provided for @vibrationSection.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibrationSection;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSection;

  /// No description provided for @ringStyleLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress bar'**
  String get ringStyleLabel;

  /// No description provided for @ringThicknessLabel.
  ///
  /// In en, this message translates to:
  /// **'Bar thickness'**
  String get ringThicknessLabel;

  /// No description provided for @digitSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Digit size'**
  String get digitSizeLabel;

  /// No description provided for @showHundredthsLabel.
  ///
  /// In en, this message translates to:
  /// **'Hundredths on the stopwatch'**
  String get showHundredthsLabel;

  /// No description provided for @reduceMotionLabel.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotionLabel;

  /// No description provided for @suggestionsSection.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestionsSection;

  /// No description provided for @smartSuggestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggest timers you use often'**
  String get smartSuggestionsLabel;

  /// No description provided for @clearSuggestionsAction.
  ///
  /// In en, this message translates to:
  /// **'Clear suggestion history'**
  String get clearSuggestionsAction;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get dataSection;

  /// No description provided for @resetToolkitSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset timer settings'**
  String get resetToolkitSettings;

  /// No description provided for @resetToolkitMessage.
  ///
  /// In en, this message translates to:
  /// **'Sounds, presets and appearance go back to defaults. History and programs stay.'**
  String get resetToolkitMessage;

  /// No description provided for @deleteActivityAction.
  ///
  /// In en, this message translates to:
  /// **'Delete timer history'**
  String get deleteActivityAction;

  /// No description provided for @soundSystemNote.
  ///
  /// In en, this message translates to:
  /// **'Sounds follow the phone\'s volume and silent / Do Not Disturb mode.'**
  String get soundSystemNote;

  /// No description provided for @vipPackNote.
  ///
  /// In en, this message translates to:
  /// **'Soft and Sport sets are part of VIP.'**
  String get vipPackNote;

  /// No description provided for @exportWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'What to export'**
  String get exportWhatTitle;

  /// No description provided for @exportEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get exportEverything;

  /// No description provided for @exportSettingsOnly.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get exportSettingsOnly;

  /// No description provided for @exportPresetsOnly.
  ///
  /// In en, this message translates to:
  /// **'Quick presets'**
  String get exportPresetsOnly;

  /// No description provided for @exportProgramsOnly.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get exportProgramsOnly;

  /// No description provided for @exportHistoryOnly.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get exportHistoryOnly;

  /// No description provided for @exportPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'History period'**
  String get exportPeriodLabel;

  /// No description provided for @periodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get periodAll;

  /// No description provided for @periodLast30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get periodLast30;

  /// No description provided for @periodLast7.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get periodLast7;

  /// No description provided for @exportSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get exportSaved;

  /// No description provided for @importPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import this file?'**
  String get importPreviewTitle;

  /// No description provided for @importPreviewPrograms.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 program} other{{count} programs}}'**
  String importPreviewPrograms(int count);

  /// No description provided for @importPreviewRecords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 history entry} other{{count} history entries}}'**
  String importPreviewRecords(int count);

  /// No description provided for @importPreviewSettings.
  ///
  /// In en, this message translates to:
  /// **'Timer settings and presets (replace current)'**
  String get importPreviewSettings;

  /// No description provided for @importPreviewInvalid.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is invalid and will be skipped} other{{count} items are invalid and will be skipped}}'**
  String importPreviewInvalid(int count);

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'Imported {added}, skipped {skipped}.'**
  String importDone(int added, int skipped);

  /// No description provided for @importInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'This file isn\'t a Stillpoint timer export or is damaged.'**
  String get importInvalidFile;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importAction;

  /// No description provided for @nothingToImport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to import in this file.'**
  String get nothingToImport;

  /// No description provided for @themeMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight'**
  String get themeMidnight;

  /// No description provided for @themeAmoled.
  ///
  /// In en, this message translates to:
  /// **'AMOLED black'**
  String get themeAmoled;

  /// No description provided for @themeViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get themeViolet;

  /// No description provided for @themeMono.
  ///
  /// In en, this message translates to:
  /// **'Monochrome'**
  String get themeMono;

  /// No description provided for @themeMint.
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get themeMint;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @restoreDefaultsAction.
  ///
  /// In en, this message translates to:
  /// **'Restore defaults'**
  String get restoreDefaultsAction;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'As in system'**
  String get themeSystem;

  /// No description provided for @themeSystemHint.
  ///
  /// In en, this message translates to:
  /// **'Signal palette, light or dark like your device'**
  String get themeSystemHint;

  /// No description provided for @endsAt.
  ///
  /// In en, this message translates to:
  /// **'Ends at {time}'**
  String endsAt(String time);

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreActions;

  /// No description provided for @stopAction.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopAction;

  /// No description provided for @settingsSectionTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get settingsSectionTimer;

  /// No description provided for @settingsSectionSound.
  ///
  /// In en, this message translates to:
  /// **'Sound & vibration'**
  String get settingsSectionSound;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsSectionAbout;

  /// No description provided for @timerSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Progress bar, digits, sounds per event, data'**
  String get timerSettingsHint;

  /// No description provided for @tapToShowControls.
  ///
  /// In en, this message translates to:
  /// **'Tap to show controls'**
  String get tapToShowControls;

  /// No description provided for @soundBloom.
  ///
  /// In en, this message translates to:
  /// **'Bloom'**
  String get soundBloom;

  /// No description provided for @packSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get packSignal;

  /// No description provided for @finishSoundLabel.
  ///
  /// In en, this message translates to:
  /// **'Finish sound'**
  String get finishSoundLabel;

  /// No description provided for @stageSoundsLabel.
  ///
  /// In en, this message translates to:
  /// **'Stage sounds'**
  String get stageSoundsLabel;

  /// No description provided for @stageSoundsHint.
  ///
  /// In en, this message translates to:
  /// **'Start, next stage, last seconds'**
  String get stageSoundsHint;

  /// No description provided for @perEventSoundsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sounds per event'**
  String get perEventSoundsLabel;

  /// No description provided for @strictModeSetting.
  ///
  /// In en, this message translates to:
  /// **'Strict mode'**
  String get strictModeSetting;

  /// No description provided for @strictModeSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the phone up for more than {seconds} s and the session fails — its time won\'t count'**
  String strictModeSettingSubtitle(int seconds);

  /// No description provided for @strictGraceTitle.
  ///
  /// In en, this message translates to:
  /// **'Put it back: {seconds} s'**
  String strictGraceTitle(int seconds);

  /// No description provided for @strictGraceBody.
  ///
  /// In en, this message translates to:
  /// **'Flip the phone face down again or this session fails and its focus time is lost.'**
  String get strictGraceBody;

  /// No description provided for @strictGiveUp.
  ///
  /// In en, this message translates to:
  /// **'Give up'**
  String get strictGiveUp;

  /// No description provided for @strictFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Session failed'**
  String get strictFailedTitle;

  /// No description provided for @strictFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The phone stayed in your hand too long. This time doesn\'t count toward your stats or streak.'**
  String get strictFailedBody;

  /// No description provided for @reasonFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed (strict mode)'**
  String get reasonFailed;

  /// No description provided for @ambientSoundLabel.
  ///
  /// In en, this message translates to:
  /// **'Focus sound'**
  String get ambientSoundLabel;

  /// No description provided for @ambientSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Plays during focus, pauses on breaks. Mixes with your own music.'**
  String get ambientSoundHint;

  /// No description provided for @ambientOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get ambientOff;

  /// No description provided for @ambientRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get ambientRain;

  /// No description provided for @ambientWaves.
  ///
  /// In en, this message translates to:
  /// **'Waves'**
  String get ambientWaves;

  /// No description provided for @ambientFireplace.
  ///
  /// In en, this message translates to:
  /// **'Fireplace'**
  String get ambientFireplace;

  /// No description provided for @ambientBrownNoise.
  ///
  /// In en, this message translates to:
  /// **'Brown noise'**
  String get ambientBrownNoise;

  /// No description provided for @ambientPinkNoise.
  ///
  /// In en, this message translates to:
  /// **'Pink noise'**
  String get ambientPinkNoise;

  /// No description provided for @yearHeatmapTitle.
  ///
  /// In en, this message translates to:
  /// **'Your year'**
  String get yearHeatmapTitle;

  /// No description provided for @yearHeatmapHint.
  ///
  /// In en, this message translates to:
  /// **'Each square is a day; the brighter, the more focus. Purple days were saved by the streak freeze.'**
  String get yearHeatmapHint;

  /// No description provided for @yearHeatmapLocked.
  ///
  /// In en, this message translates to:
  /// **'VIP: a year of focus at a glance, a monthly report and streak freeze.'**
  String get yearHeatmapLocked;

  /// No description provided for @exportReport.
  ///
  /// In en, this message translates to:
  /// **'Monthly report (CSV)'**
  String get exportReport;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the report.'**
  String get reportFailed;

  /// No description provided for @streakProtected.
  ///
  /// In en, this message translates to:
  /// **'Streak freeze saved a missed day'**
  String get streakProtected;

  /// No description provided for @vipBenefitStats.
  ///
  /// In en, this message translates to:
  /// **'Year heatmap and monthly report'**
  String get vipBenefitStats;

  /// No description provided for @vipBenefitAmbient.
  ///
  /// In en, this message translates to:
  /// **'Focus sounds: rain, waves, fireplace, noise'**
  String get vipBenefitAmbient;

  /// No description provided for @vipBenefitFreeze.
  ///
  /// In en, this message translates to:
  /// **'Streak freeze: one missed day a week is forgiven'**
  String get vipBenefitFreeze;

  /// No description provided for @flipStartingIn.
  ///
  /// In en, this message translates to:
  /// **'Starting in {seconds}…'**
  String flipStartingIn(int seconds);

  /// No description provided for @pickupsCount.
  ///
  /// In en, this message translates to:
  /// **'Pickups: {count}'**
  String pickupsCount(int count);

  /// No description provided for @pickupsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Phone never picked up} =1{Phone picked up once} other{Phone picked up {count} times}}'**
  String pickupsSummary(num count);

  /// No description provided for @strictModeBadge.
  ///
  /// In en, this message translates to:
  /// **'Strict mode'**
  String get strictModeBadge;

  /// No description provided for @restartSession.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get restartSession;

  /// No description provided for @flipIntroTitle1.
  ///
  /// In en, this message translates to:
  /// **'Put the phone face down'**
  String get flipIntroTitle1;

  /// No description provided for @flipIntroBody1.
  ///
  /// In en, this message translates to:
  /// **'The timer runs only while the screen faces the table. Try it now.'**
  String get flipIntroBody1;

  /// No description provided for @flipIntroSensorWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the flip…'**
  String get flipIntroSensorWaiting;

  /// No description provided for @flipIntroSensorOk.
  ///
  /// In en, this message translates to:
  /// **'Sensor works — the phone is face down'**
  String get flipIntroSensorOk;

  /// No description provided for @flipIntroNoSensor.
  ///
  /// In en, this message translates to:
  /// **'The sensor isn\'t answering (a folio case can block it). You can still start sessions by hand.'**
  String get flipIntroNoSensor;

  /// No description provided for @flipIntroTitle2.
  ///
  /// In en, this message translates to:
  /// **'Pick it up — focus pauses'**
  String get flipIntroTitle2;

  /// No description provided for @flipIntroBody2.
  ///
  /// In en, this message translates to:
  /// **'Every pickup pauses the timer and is counted. Put the phone back down and it goes on.'**
  String get flipIntroBody2;

  /// No description provided for @flipIntroTitle3.
  ///
  /// In en, this message translates to:
  /// **'What counts'**
  String get flipIntroTitle3;

  /// No description provided for @flipIntroBody3.
  ///
  /// In en, this message translates to:
  /// **'Only face-down time goes to your stats and streak. Breaks don\'t need a flip. In strict mode you have 10 seconds to put the phone back, or the session fails.'**
  String get flipIntroBody3;

  /// No description provided for @flipIntroDone.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get flipIntroDone;

  /// No description provided for @flipIntroSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get flipIntroSkip;

  /// No description provided for @flipIntroSetting.
  ///
  /// In en, this message translates to:
  /// **'How flipping works'**
  String get flipIntroSetting;

  /// No description provided for @flipIntroSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A short tour with a sensor test'**
  String get flipIntroSettingSubtitle;

  /// No description provided for @breakNoFlip.
  ///
  /// In en, this message translates to:
  /// **'Take a break — you can use the phone'**
  String get breakNoFlip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'pt',
    'ru',
    'tr',
    'uz',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uz':
      return AppLocalizationsUz();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
