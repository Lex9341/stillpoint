import 'dart:convert';
import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

import '../models/session_summary.dart';

/// One month of the VIP focus report.
class MonthReport {
  MonthReport(this.month);

  final DateTime month;
  int focusSeconds = 0;
  int sessions = 0;
  int finished = 0;
  int interruptions = 0;
  final activeDays = <int>{};
  final byTag = <String, int>{};
}

/// VIP: a month-by-month focus report as CSV (opens in any spreadsheet).
abstract final class FocusReport {
  static List<MonthReport> months(Iterable<SessionSummary> sessions) {
    final byMonth = <DateTime, MonthReport>{};
    for (final s in sessions) {
      final key = DateTime(s.date.year, s.date.month);
      final m = byMonth.putIfAbsent(key, () => MonthReport(key));
      m.sessions++;
      m.focusSeconds += s.completedSeconds;
      m.interruptions += s.interruptions;
      if (s.isFinished) m.finished++;
      if (s.completedSeconds > 0) m.activeDays.add(s.date.day);
      final tag = s.tag;
      if (tag != null && s.completedSeconds > 0) {
        m.byTag.update(
          tag,
          (v) => v + s.completedSeconds,
          ifAbsent: () => s.completedSeconds,
        );
      }
    }
    return byMonth.values.toList()..sort((a, b) => b.month.compareTo(a.month));
  }

  /// Formula-looking cells are prefixed so a spreadsheet shows them as
  /// text (labels are user input).
  static String _cell(String value) {
    final safe = RegExp(r'^[=+\-@\t\r]').hasMatch(value) ? "'$value" : value;
    return '"${safe.replaceAll('"', '""')}"';
  }

  static String csv(Iterable<SessionSummary> sessions) {
    final buffer = StringBuffer(
      'month,focus_minutes,sessions,finished,active_days,'
      'avg_minutes_per_active_day,interruptions,top_label\n',
    );
    for (final m in months(sessions)) {
      final minutes = m.focusSeconds ~/ 60;
      final days = m.activeDays.length;
      final top = m.byTag.entries.isEmpty
          ? ''
          : (m.byTag.entries.toList()..sort((a, b) => b.value - a.value))
                .first
                .key
                // Labels are stored as "@name"; the report shows the name.
                .replaceFirst(RegExp('^@'), '');
      final month =
          '${m.month.year}-${m.month.month.toString().padLeft(2, '0')}';
      buffer.writeln(
        [
          month,
          minutes,
          m.sessions,
          m.finished,
          days,
          days == 0 ? 0 : (minutes / days).round(),
          m.interruptions,
          _cell(top),
        ].join(','),
      );
    }
    return buffer.toString();
  }

  static Future<bool> share(Iterable<SessionSummary> sessions) async {
    try {
      const name = 'stillpoint_report.csv';
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              Uint8List.fromList(utf8.encode(csv(sessions))),
              mimeType: 'text/csv',
              name: name,
            ),
          ],
          fileNameOverrides: const [name],
        ),
      );
      return true;
    } on Object {
      return false;
    }
  }
}
