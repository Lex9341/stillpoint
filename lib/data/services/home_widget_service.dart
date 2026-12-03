import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';

import '../repositories/app_preferences_repository.dart';
import '../repositories/session_repository.dart';
import 'reminder_service.dart';

/// Pushes today's progress to the Android home-screen widget
/// (android/.../FocusWidgetProvider.kt). Texts are localized here because the
/// widget renders without Flutter.
class HomeWidgetService {
  HomeWidgetService._();
  static final instance = HomeWidgetService._();

  static const _androidName = 'FocusWidgetProvider';

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> update() async {
    if (!_supported) return;
    try {
      final preferences = AppPreferencesRepository.instance;
      final stats = await SessionRepository.instance.getStatistics();
      final l10n = ReminderService.localizations();
      final goal = preferences.dailyGoalMinutes;
      final today = stats.todaySeconds ~/ 60;
      final percent = goal > 0
          ? (today * 100 ~/ goal).clamp(0, 100)
          : (today > 0 ? 100 : 0);
      final data = <String, Object>{
        'ff_day': DateFormat('yyyy-MM-dd').format(DateTime.now()),
        'ff_title': l10n.today,
        'ff_progress_percent': percent,
        'ff_text_progress': goal > 0
            ? l10n.goalProgress(today, goal)
            : l10n.focusedTodayValue(today),
        'ff_text_progress_new_day': goal > 0
            ? l10n.goalProgress(0, goal)
            : l10n.focusedTodayValue(0),
        'ff_text_streak': stats.currentStreakDays > 0
            ? '🔥 ${l10n.streakDaysValue(stats.currentStreakDays)}'
            : '',
        'ff_start_minutes': preferences.lastTimerMinutes,
        'ff_text_start': '▶ ${l10n.widgetStart(preferences.lastTimerMinutes)}',
      };
      for (final entry in data.entries) {
        await HomeWidget.saveWidgetData(entry.key, entry.value);
      }
      await HomeWidget.updateWidget(androidName: _androidName);
    } on Object {
      // No widget placed, or plugin unavailable - nothing to update.
    }
  }

  /// `stillpoint://start?minutes=25` from the widget's start button.
  static int? startMinutesFrom(Uri? uri) {
    if (uri == null || uri.scheme != 'stillpoint' || uri.host != 'start') {
      return null;
    }
    final minutes = int.tryParse(uri.queryParameters['minutes'] ?? '');
    if (minutes == null || minutes < 1 || minutes > 1440) return null;
    return minutes;
  }

  Future<Uri?> initialLaunchUri() async {
    if (!_supported) return null;
    try {
      return await HomeWidget.initiallyLaunchedFromHomeWidget();
    } on Object {
      return null;
    }
  }

  Stream<Uri?> clicks() =>
      _supported ? HomeWidget.widgetClicked : const Stream.empty();
}
