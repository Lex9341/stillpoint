import 'dart:convert';

import 'package:stillpoint/core/time/runs.dart';
import 'package:stillpoint/core/time/timer_program.dart';
import 'package:stillpoint/data/models/activity_record.dart';
import 'package:stillpoint/data/models/activity_stats.dart';
import 'package:stillpoint/data/repositories/activity_repository.dart';
import 'package:stillpoint/data/repositories/program_library_repository.dart';
import 'package:stillpoint/data/repositories/toolkit_settings_repository.dart';
import 'package:stillpoint/features/timers/services/toolkit_transfer.dart';
import 'package:stillpoint/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

ActivityRecord record(
  String id, {
  DateTime? start,
  int seconds = 600,
  ActivityMode mode = ActivityMode.countdown,
  RunEndReason reason = RunEndReason.completed,
  String name = 'Tea',
  ProgramCategory category = ProgramCategory.cooking,
}) {
  final s = start ?? DateTime(2026, 10, 30, 10);
  return ActivityRecord(
    id: id,
    name: name,
    mode: mode,
    category: category,
    startedAt: s,
    endedAt: s.add(Duration(seconds: seconds)),
    activeSeconds: seconds,
    plannedSeconds: seconds,
    reason: reason,
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ActivityRepository.instance.resetForTest();
    ProgramLibraryRepository.instance.resetForTest();
    ToolkitSettingsRepository.instance.settings = ToolkitSettings();
  });

  group('ActivityRecord', () {
    test('round-trips and rejects broken entries', () {
      final r = record('a').copyWith(note: 'ok', rating: 4);
      final back = ActivityRecord.fromJson(r.toJson());
      expect(back.note, 'ok');
      expect(back.rating, 4);
      expect(
        () => ActivityRecord.fromJson(r.toJson()..['activeSeconds'] = -1),
        throwsFormatException,
      );
      expect(
        () => ActivityRecord.fromJson(
          r.toJson()..['endedAt'] = '2020-01-01T00:00:00Z',
        ),
        throwsFormatException,
      );
    });
  });

  group('ActivityRepository', () {
    test('upserts by id and survives reload', () async {
      final repo = ActivityRepository.instance;
      await repo.save(record('a'));
      await repo.save(record('a', seconds: 900));
      expect(repo.records, hasLength(1));
      expect(repo.records.single.activeSeconds, 900);
      repo.resetForTest();
      await repo.initialize();
      expect(repo.records.single.activeSeconds, 900);
    });
  });

  group('ActivityStats', () {
    test('totals, modes and weeks come from records only', () {
      final now = DateTime(2026, 10, 31, 12); // Saturday
      final stats = ActivityStats([
        record('a', start: DateTime(2026, 10, 31, 9), seconds: 1200),
        record(
          'b',
          start: DateTime(2026, 10, 27, 9),
          seconds: 600,
          mode: ActivityMode.pomodoro,
          reason: RunEndReason.stopped,
        ),
        record('c', start: DateTime(2026, 10, 20, 9), seconds: 300),
      ], now: now);
      expect(stats.totalSeconds, 2100);
      expect(stats.completed, 2);
      expect(stats.stopped, 1);
      expect(stats.secondsByMode[ActivityMode.pomodoro], 600);
      expect(stats.weekOverWeek(), (1800, 300));
      expect(stats.daily(14).last, (DateTime(2026, 10, 31), 1200));
      expect(stats.topNames().first, ('Tea', 3, 2100));
    });
  });

  group('ToolkitSettings', () {
    test('invalid fields fall back to defaults one by one', () {
      final s = ToolkitSettings.fromJson({
        'countdownSeconds': -5,
        'volume': 7,
        'ringStyle': 'nonsense',
        'quickPresets': [
          {'s': 90},
          {'s': 'x'},
          {'s': 999999},
        ],
        'pomodoro': {'work': 1800, 'beforeLong': 99},
      });
      expect(s.countdownSeconds, 600);
      expect(s.volume, 1);
      expect(s.ringStyle, RingStyle.thick);
      expect(s.quickPresets.map((p) => p.seconds), [90]);
      expect(s.pomodoroWork, 1800);
      expect(s.pomodoroBeforeLong, 4);
    });

    test('suggestions rank by use and can be turned off', () async {
      final repo = ToolkitSettingsRepository.instance;
      final now = DateTime(2026, 10, 31);
      for (var i = 0; i < 3; i++) {
        await repo.recordUse('countdown:1500', now);
      }
      await repo.recordUse('countdown:60', now);
      expect(repo.suggestions(now).map((e) => e.key), ['countdown:1500']);
      await repo.update((s) => s.smartSuggestions = false);
      expect(repo.suggestions(now), isEmpty);
    });
  });

  group('ToolkitTransfer', () {
    List<int> bytes(Object json) => utf8.encode(jsonEncode(json));

    test('export → import round trip without duplicates', () async {
      final program = TimerProgram.countdown(
        id: 'u1',
        name: 'Eggs',
        seconds: 540,
      );
      await ProgramLibraryRepository.instance.save(program);
      await ActivityRepository.instance.save(record('r1'));
      final exported = ToolkitTransfer.buildExport(const ExportSelection());
      final preview = ToolkitTransfer.parse(bytes(exported));
      expect(preview.programs, hasLength(1));
      expect(preview.records, hasLength(1));
      expect(preview.invalid, 0);
      final (added, skipped) = await ToolkitTransfer.apply(preview);
      // Identical program and record are skipped; settings count as one.
      expect(added, 1);
      expect(skipped, 2);
      expect(ProgramLibraryRepository.instance.programs, hasLength(1));
      expect(ActivityRepository.instance.records, hasLength(1));
    });

    test('rejects foreign files and counts invalid entries', () {
      expect(
        () => ToolkitTransfer.parse(bytes({'hello': 'world'})),
        throwsFormatException,
      );
      expect(
        () => ToolkitTransfer.parse(utf8.encode('not json')),
        throwsFormatException,
      );
      final preview = ToolkitTransfer.parse(
        bytes({
          'format': ToolkitTransfer.format,
          'version': 1,
          'programs': [
            {'id': 'x', 'blocks': []},
            {
              'id': 'ok',
              'name': 'Fine',
              'blocks': [
                {
                  'stages': [
                    {'kind': 'work', 'seconds': 30, 'run': 'rm -rf /'},
                  ],
                },
              ],
            },
          ],
          'history': [
            {'id': 'h'},
          ],
        }),
      );
      expect(preview.programs.single.id, 'ok');
      expect(preview.invalid, 2);
    });

    test('still opens files exported before the rename to Stillpoint', () {
      final preview = ToolkitTransfer.parse(
        bytes({'format': 'flipfocus.toolkit', 'version': 1, 'programs': []}),
      );
      expect(preview.programs, isEmpty);
    });

    test('CSV quotes fields and neutralizes formulas', () {
      final csv = ToolkitTransfer.historyCsv([
        record('a', name: '=HYPERLINK("x")').copyWith(note: 'a, "b"\nc'),
      ]);
      final row = csv.split('\r\n')[1];
      expect(row, contains('"\'=HYPERLINK(""x"")"'));
      expect(csv, contains('"a, ""b""\nc"'));
    });
  });

  test('multi-placeholder messages take arguments in text order', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(l10n.activeSummary(2, 1), '2 running · 1 paused');
    expect(l10n.nextStage('Rest', '20 s'), 'Next: Rest, 20 s');
  });
}
