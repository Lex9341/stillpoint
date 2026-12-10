import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/ambient_sound.dart';
import '../models/completion_sound.dart';

class AppPreferencesRepository extends ChangeNotifier {
  AppPreferencesRepository();

  static final instance = AppPreferencesRepository();

  static const _themeKey = 'app_theme';
  static const _soundKey = 'sound_enabled';
  static const _completionSoundKey = 'completion_sound';
  static const _vibrationKey = 'vibration_enabled';
  static const _keepAwakeKey = 'keep_screen_awake_enabled';
  static const _languageKey = 'language';
  static const _notificationsKey = 'session_notifications_enabled';
  static const _flipModeKey = 'flip_mode_enabled';
  static const _strictModeKey = 'strict_mode_enabled';
  static const _ambientSoundKey = 'ambient_sound';
  static const _dailyGoalKey = 'daily_goal_minutes';
  static const _remindersKey = 'daily_reminder_enabled';
  static const _reminderTimeKey = 'daily_reminder_minute_of_day';
  static const _lastTimerMinutesKey = 'last_timer_minutes';
  static const _reviewRequestedKey = 'review_requested';
  static const _exactAlarmPromptKey = 'exact_alarm_prompt_shown';
  static const _flipIntroSeenKey = 'flip_intro_seen';
  static const _seenAchievementsKey = 'seen_achievements';

  SharedPreferences? _preferences;
  String themeName = 'system';
  bool soundEnabled = true;
  CompletionSound completionSound = CompletionSound.bloom;
  bool vibrationEnabled = true;
  bool keepScreenAwakeEnabled = false;
  String language = 'system';

  /// Ongoing countdown + end-of-session notifications while the app is in the
  /// background (the in-app sound can't be relied on once Android freezes it).
  bool notificationsEnabled = true;

  /// Start on face-down, pause when the phone is picked up mid-focus.
  bool flipModeEnabled = true;

  /// Flip mode with consequences: a pickup longer than
  /// [strictGraceSeconds] fails the session and its time is lost.
  bool strictModeEnabled = false;
  static const strictGraceSeconds = 10;

  /// Face down this long before a flip session starts: putting the phone
  /// down for a moment (or a wobble while lowering it) is not a start.
  static const flipArmSeconds = 3;

  /// The three-step flip tour (with a sensor test) was shown.
  bool flipIntroSeen = false;

  /// Background sound during focus (VIP).
  AmbientSound ambientSound = AmbientSound.off;
  double get ambientVolume => 0.6;

  /// 0 disables the goal.
  int dailyGoalMinutes = 60;
  bool remindersEnabled = true;

  /// Local time of the daily reminder, as minutes after midnight.
  int reminderMinuteOfDay = 19 * 60;

  /// Last normal-timer length, reused by the home-screen widget's start button.
  int lastTimerMinutes = 25;
  bool reviewRequested = false;
  bool exactAlarmPromptShown = false;

  /// Achievement ids the user has already been told about, so an unlock is
  /// announced once even though achievements are recomputed from history.
  /// Null until the first evaluation, so existing users aren't flooded with
  /// announcements for everything they had already earned before updating.
  Set<String>? seenAchievements;

  Future<void> initialize() async {
    final preferences = _preferences ??= await SharedPreferences.getInstance();
    final storedTheme = preferences.getString(_themeKey);
    if (storedTheme == null) {
      // "As in system" is the default for new installs only. Anyone who
      // already used the app without picking a theme saw Dark Grey before
      // 1.3.1 and keeps it. Stored now, so this is decided exactly once.
      final existingUser = preferences.getKeys().isNotEmpty;
      themeName = existingUser ? 'darkGrey' : 'system';
      await preferences.setString(_themeKey, themeName);
    } else {
      themeName = storedTheme;
    }
    soundEnabled = preferences.getBool(_soundKey) ?? soundEnabled;
    final savedCompletionSound = preferences.getString(_completionSoundKey);
    completionSound = savedCompletionSound == null && !soundEnabled
        ? CompletionSound.silent
        : CompletionSound.fromStorageValue(savedCompletionSound);
    vibrationEnabled = preferences.getBool(_vibrationKey) ?? vibrationEnabled;
    keepScreenAwakeEnabled =
        preferences.getBool(_keepAwakeKey) ?? keepScreenAwakeEnabled;
    language = preferences.getString(_languageKey) ?? language;
    notificationsEnabled =
        preferences.getBool(_notificationsKey) ?? notificationsEnabled;
    flipModeEnabled = preferences.getBool(_flipModeKey) ?? flipModeEnabled;
    strictModeEnabled =
        preferences.getBool(_strictModeKey) ?? strictModeEnabled;
    ambientSound = AmbientSound.fromStorageValue(
      preferences.getString(_ambientSoundKey),
    );
    dailyGoalMinutes = preferences.getInt(_dailyGoalKey) ?? dailyGoalMinutes;
    remindersEnabled = preferences.getBool(_remindersKey) ?? remindersEnabled;
    reminderMinuteOfDay =
        preferences.getInt(_reminderTimeKey) ?? reminderMinuteOfDay;
    lastTimerMinutes =
        preferences.getInt(_lastTimerMinutesKey) ?? lastTimerMinutes;
    reviewRequested =
        preferences.getBool(_reviewRequestedKey) ?? reviewRequested;
    exactAlarmPromptShown =
        preferences.getBool(_exactAlarmPromptKey) ?? exactAlarmPromptShown;
    seenAchievements = preferences.getStringList(_seenAchievementsKey)?.toSet();
    flipIntroSeen = preferences.getBool(_flipIntroSeenKey) ?? flipIntroSeen;
    notifyListeners();
  }

  Future<void> setTheme(String value) async {
    themeName = value;
    notifyListeners();
    await _requirePreferences().setString(_themeKey, value);
  }

  Future<void> setSoundEnabled(bool value) async {
    soundEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_soundKey, value);
  }

  Future<void> setCompletionSound(CompletionSound value) async {
    completionSound = value;
    soundEnabled = !value.isSilent;
    notifyListeners();
    final preferences = _requirePreferences();
    await preferences.setString(_completionSoundKey, value.storageValue);
    await preferences.setBool(_soundKey, soundEnabled);
  }

  Future<void> setVibrationEnabled(bool value) async {
    vibrationEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_vibrationKey, value);
  }

  Future<void> setKeepScreenAwakeEnabled(bool value) async {
    keepScreenAwakeEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_keepAwakeKey, value);
  }

  Future<void> setLanguage(String value) async {
    language = value;
    notifyListeners();
    await _requirePreferences().setString(_languageKey, value);
  }

  Future<void> setNotificationsEnabled(bool value) async {
    notificationsEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_notificationsKey, value);
  }

  Future<void> setFlipModeEnabled(bool value) async {
    flipModeEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_flipModeKey, value);
  }

  Future<void> setStrictModeEnabled(bool value) async {
    strictModeEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_strictModeKey, value);
  }

  Future<void> setAmbientSound(AmbientSound value) async {
    ambientSound = value;
    notifyListeners();
    await _requirePreferences().setString(_ambientSoundKey, value.storageValue);
  }

  Future<void> setDailyGoalMinutes(int value) async {
    dailyGoalMinutes = value < 0 ? 0 : value;
    notifyListeners();
    await _requirePreferences().setInt(_dailyGoalKey, dailyGoalMinutes);
  }

  Future<void> setRemindersEnabled(bool value) async {
    remindersEnabled = value;
    notifyListeners();
    await _requirePreferences().setBool(_remindersKey, value);
  }

  Future<void> setReminderMinuteOfDay(int value) async {
    reminderMinuteOfDay = value.clamp(0, 24 * 60 - 1);
    notifyListeners();
    await _requirePreferences().setInt(_reminderTimeKey, reminderMinuteOfDay);
  }

  Future<void> setLastTimerMinutes(int value) async {
    lastTimerMinutes = value;
    await _requirePreferences().setInt(_lastTimerMinutesKey, value);
  }

  Future<void> markReviewRequested() async {
    reviewRequested = true;
    await _requirePreferences().setBool(_reviewRequestedKey, true);
  }

  Future<void> markFlipIntroSeen() async {
    flipIntroSeen = true;
    await _requirePreferences().setBool(_flipIntroSeenKey, true);
  }

  Future<void> markExactAlarmPromptShown() async {
    exactAlarmPromptShown = true;
    await _requirePreferences().setBool(_exactAlarmPromptKey, true);
  }

  Future<void> setSeenAchievements(Set<String> ids) async {
    seenAchievements = ids;
    await _requirePreferences().setStringList(
      _seenAchievementsKey,
      ids.toList()..sort(),
    );
  }

  SharedPreferences _requirePreferences() {
    final preferences = _preferences;
    if (preferences == null) {
      throw StateError(
        'AppPreferencesRepository.initialize must be called first.',
      );
    }
    return preferences;
  }
}
