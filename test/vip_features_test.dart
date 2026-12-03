import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stillpoint/core/l10n/l10n.dart';
import 'package:stillpoint/features/stats/widgets/year_heatmap.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stillpoint/core/time/clock.dart';
import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_hub.dart';
import 'package:stillpoint/core/time/timer_program.dart';
import 'package:stillpoint/data/models/ambient_sound.dart';
import 'package:stillpoint/data/models/session_summary.dart';
import 'package:stillpoint/data/models/timer_session.dart';
import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/repositories/billing_repository.dart';
import 'package:stillpoint/data/services/ambient_sound_service.dart';
import 'package:stillpoint/data/services/focus_report.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('FocusReport', () {
    SessionSummary s(DateTime date, int seconds, {String? tag}) =>
        SessionSummary(
          id: '$date$seconds',
          date: date,
          plannedSeconds: 1500,
          completedSeconds: seconds,
          isFinished: seconds >= 1500,
          type: SessionType.timer,
          tag: tag,
          interruptions: 1,
        );

    test('groups by month, newest first, with the top label', () {
      final csv = FocusReport.csv([
        s(DateTime(2026, 11, 3, 10), 1500, tag: '@study'),
        s(DateTime(2026, 11, 3, 15), 600, tag: '@work'),
        s(DateTime(2026, 11, 20), 1500, tag: '@study'),
        s(DateTime(2026, 12, 1), 0),
      ]).trim().split('\n');
      expect(csv.first, startsWith('month,focus_minutes'));
      expect(csv[1], '2026-12,0,1,0,0,0,1,""');
      expect(csv[2], '2026-11,60,3,2,2,30,3,"study"');
    });

    test('labels that look like formulas are neutralized', () {
      final csv = FocusReport.csv([s(DateTime(2026, 1, 1), 600, tag: '=1+1')]);
      expect(csv, contains('"\'=1+1"'));
    });
  });

  group('AmbientSoundService', () {
    late FakeTimeSource time;
    late List<AmbientSound?> played;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await AppPreferencesRepository.instance.initialize();
      time = FakeTimeSource(DateTime(2026, 12, 3, 9));
      TimerHub.instance = TimerHub(time: time);
      played = [];
      AmbientSoundService.instance.override = played.add;
    });

    tearDown(() {
      AmbientSoundService.instance.unwire();
      AmbientSoundService.instance.override = null;
      TimerHub.instance.stopTicker();
      BillingRepository.instance.hasVip = false;
    });

    test(
      'plays the chosen sound only during focus, and only with VIP',
      () async {
        await AppPreferencesRepository.instance.setAmbientSound(
          AmbientSound.rain,
        );
        AmbientSoundService.instance.wire();
        final run = TimerHub.instance.startProgram(
          TimerProgram.pomodoro(
            id: 'p',
            name: 'P',
            workSeconds: 60,
            shortBreakSeconds: 60,
            longBreakSeconds: 0,
            sessionsBeforeLong: 2,
          ),
          source: RunSource.focus,
        );
        // No VIP: silence even while focusing.
        expect(played, isEmpty);

        BillingRepository.instance.hasVip = true;
        expect(played.last, AmbientSound.rain);

        time.advance(const Duration(seconds: 70)); // into the break
        expect(AmbientSoundService.focusRunning(TimerHub.instance), isFalse);

        TimerHub.instance.pause(run.id);
        expect(played.last, isNull);
      },
    );
  });

  testWidgets('year heatmap with VIP shows the report button, no overflow', (
    tester,
  ) async {
    BillingRepository.instance.hasVip = true;
    addTearDown(() => BillingRepository.instance.hasVip = false);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: YearHeatmap(
              byDay: {today: 1500},
              sessions: const [],
              protectedDays: {DateTime(now.year, now.month, now.day - 1)},
            ),
          ),
        ),
      ),
    );
    expect(find.text('Monthly report (CSV)'), findsOneWidget);
    expect(find.text('Unlock VIP'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
