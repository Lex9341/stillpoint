import 'dart:ui';

import '../../l10n/generated/app_localizations.dart';
import '../repositories/app_preferences_repository.dart';
import '../repositories/session_repository.dart';
import 'notification_service.dart';

/// Keeps exactly one daily reminder scheduled: today if the user hasn't hit
/// their goal yet (or hasn't focused at all when no goal is set), otherwise
/// tomorrow. Rescheduled whenever sessions or reminder settings change, so a
/// day the user already focused never gets a nag.
class ReminderService {
  ReminderService._();
  static final instance = ReminderService._();

  static DateTime nextReminderAt({
    required DateTime now,
    required int minuteOfDay,
    required int todaySeconds,
    required int dailyGoalMinutes,
  }) {
    final todayAt = DateTime(
      now.year,
      now.month,
      now.day,
      minuteOfDay ~/ 60,
      minuteOfDay % 60,
    );
    final doneToday = dailyGoalMinutes > 0
        ? todaySeconds >= dailyGoalMinutes * 60
        : todaySeconds > 0;
    if (!doneToday && now.isBefore(todayAt)) return todayAt;
    return DateTime(
      now.year,
      now.month,
      now.day + 1,
      minuteOfDay ~/ 60,
      minuteOfDay % 60,
    );
  }

  Future<void> reschedule() async {
    final preferences = AppPreferencesRepository.instance;
    if (!preferences.remindersEnabled) {
      await NotificationService.instance.cancelReminder();
      return;
    }
    final stats = await SessionRepository.instance.getStatistics();
    final l10n = lookupAppLocalizations(_locale(preferences.language));
    final at = nextReminderAt(
      now: DateTime.now(),
      minuteOfDay: preferences.reminderMinuteOfDay,
      todaySeconds: stats.todaySeconds,
      dailyGoalMinutes: preferences.dailyGoalMinutes,
    );
    final body = stats.currentStreakDays > 0
        ? l10n.reminderStreakBody(stats.currentStreakDays)
        : preferences.dailyGoalMinutes > 0
        ? l10n.reminderGoalBody(preferences.dailyGoalMinutes)
        : l10n.reminderBody;
    await NotificationService.instance.scheduleReminder(
      at: at,
      title: l10n.reminderTitle,
      body: body,
    );
  }

  static Locale _locale(String language) {
    final supported = AppLocalizations.supportedLocales
        .map((l) => l.languageCode)
        .toSet();
    if (language != 'system' && supported.contains(language)) {
      return Locale(language);
    }
    final system = PlatformDispatcher.instance.locale.languageCode;
    return Locale(supported.contains(system) ? system : 'en');
  }

  /// Exposed for the home-screen widget, which also renders outside any
  /// widget tree and needs the same language resolution.
  static AppLocalizations localizations() => lookupAppLocalizations(
    _locale(AppPreferencesRepository.instance.language),
  );
}
