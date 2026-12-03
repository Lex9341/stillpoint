import 'package:stillpoint/core/time/clock.dart';
import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_hub.dart';
import 'package:stillpoint/data/repositories/activity_repository.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/repositories/program_library_repository.dart';
import 'package:stillpoint/data/repositories/toolkit_settings_repository.dart';
import 'package:stillpoint/data/services/toolkit_feedback_service.dart';
import 'package:stillpoint/features/timers/screens/timers_screen.dart';
import 'package:stillpoint/features/timers/widgets/completion_watcher.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';
import 'package:stillpoint/core/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/ui.dart';

void main() {
  late FakeTimeSource time;
  late NoEffects effects;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferencesRepository.instance.initialize();
    // No notification permission prompt under test.
    await AppPreferencesRepository.instance.setNotificationsEnabled(false);
    ToolkitSettingsRepository.instance.settings = ToolkitSettings();
    ActivityRepository.instance.resetForTest();
    ProgramLibraryRepository.instance.resetForTest();
    ToolkitFeedbackService.instance.playOverride = (_) {};
    time = FakeTimeSource(DateTime(2026, 10, 31, 12));
    effects = NoEffects();
    TimerHub.instance = TimerHub(time: time, effects: effects);
  });

  tearDown(() => TimerHub.instance.stopTicker());

  Widget app() => MaterialApp(
    localizationsDelegates: appLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: const Scaffold(body: CompletionWatcher(child: TimersScreen())),
  );

  testWidgets('countdown: preset, start, pause, finish once', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();
    expect(find.text('Timer'), findsWidgets);

    await tester.tap(find.widgetWithText(ActionChip, '1 min'));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Start'));
    await tester.pump();

    final run = TimerHub.instance.programRuns.single;
    expect(run.status, RunStatus.running);
    expect(findClock('01:00'), findsOneWidget);

    time.advance(const Duration(seconds: 20));
    await tester.pump(const Duration(milliseconds: 300));
    expect(findClock('00:40'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Pause'));
    await tester.pump();
    expect(run.status, RunStatus.paused);
    expect(find.text('Paused'), findsOneWidget);
    time.advance(const Duration(minutes: 5));
    await tester.pump(const Duration(milliseconds: 300));
    expect(findClock('00:40'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Resume'));
    await tester.pump();
    time.advance(const Duration(seconds: 41));
    await TimerHub.instance.tick();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(run.status, RunStatus.finished);
    expect(effects.recorded, [run.id]);
    expect(find.textContaining('finished'), findsOneWidget);
  });

  testWidgets('switching modes shows each panel', (tester) async {
    await tester.pumpWidget(app());
    await tester.pump();
    for (final label in ['Stopwatch', 'Pomodoro', 'Intervals', 'Multi-timer']) {
      final chip = find.widgetWithText(ChoiceChip, label);
      await tester.ensureVisible(chip);
      await tester.pump();
      await tester.tap(chip);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull, reason: label);
    }
    expect(find.text('Add timer'), findsOneWidget);
    expect(
      ToolkitSettingsRepository.instance.settings.lastMode,
      ToolkitMode.multi,
    );
  });
}
