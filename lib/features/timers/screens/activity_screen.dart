import '../../../core/theme/tokens.dart';
import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/models/activity_record.dart';
import '../../../data/models/activity_stats.dart';
import '../../../data/repositories/activity_repository.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../services/toolkit_transfer_ui.dart';
import '../timer_labels.dart';
import '../widgets/run_view.dart';

/// Toolkit history and statistics: every number here comes from saved
/// records.
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.activityTitle),
          actions: [
            IconButton(
              tooltip: l10n.exportCsvAction,
              onPressed: () => exportHistoryCsv(context),
              icon: const Icon(Icons.table_chart_outlined),
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.overviewTab),
              Tab(text: l10n.historyTab),
            ],
          ),
        ),
        body: ListenableBuilder(
          listenable: ActivityRepository.instance,
          builder: (context, _) {
            final records = ActivityRepository.instance.records;
            return TabBarView(
              children: [
                _Overview(records: records),
                _History(records: records),
              ],
            );
          },
        ),
      ),
    );
  }
}

List<Color> _modeColors(ColorScheme scheme) => [
  scheme.primary,
  kRunColors[1],
  kRunColors[3],
  kRunColors[2],
  kRunColors[4],
];

class _Overview extends StatefulWidget {
  const _Overview({required this.records});

  final List<ActivityRecord> records;

  @override
  State<_Overview> createState() => _OverviewState();
}

enum _Period { days, weeks, months }

class _OverviewState extends State<_Overview> {
  _Period _period = _Period.days;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    if (widget.records.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(Space.xxl),
          child: Text(l10n.noActivityYet, textAlign: TextAlign.center),
        ),
      );
    }
    final stats = ActivityStats(widget.records);
    final (thisWeek, lastWeek) = stats.weekOverWeek();
    final series = switch (_period) {
      _Period.days => stats.daily(14),
      _Period.weeks => stats.weekly(8),
      _Period.months => stats.monthly(6),
    };
    final label = switch (_period) {
      _Period.days => DateFormat.Md(locale),
      _Period.weeks => DateFormat.Md(locale),
      _Period.months => DateFormat.MMM(locale),
    };
    final byMode = stats.secondsByMode;
    final colors = _modeColors(theme.colorScheme);
    final skipped = ActivityRepository.instance.skippedOnLoad;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.lg,
        Space.lg,
        Space.lg,
        Space.xxl,
      ),
      children: [
        if (skipped > 0)
          Padding(
            padding: const EdgeInsets.only(bottom: Space.md),
            child: Text(
              l10n.skippedEntries(skipped),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _Kpi(
              l10n.totalTimeLabel,
              formatDurationShort(stats.totalSeconds, l10n),
            ),
            _Kpi(l10n.completedLabel, '${stats.completed}'),
            _Kpi(l10n.stoppedLabel, '${stats.stopped}'),
            _Kpi(
              l10n.averageLabel,
              formatDurationShort(stats.averageSeconds, l10n),
            ),
            if (stats.longest != null)
              _Kpi(
                l10n.longestLabel,
                formatDurationShort(stats.longest!.activeSeconds, l10n),
              ),
          ],
        ),
        const SizedBox(height: Space.lg),
        Card(
          child: ListTile(
            title: Text(l10n.periodCompareTitle),
            subtitle: Text(
              '${formatDurationShort(thisWeek, l10n)} / ${formatDurationShort(lastWeek, l10n)}',
            ),
            trailing: lastWeek == 0
                ? null
                : Text(
                    thisWeek >= lastWeek
                        ? l10n.changeUp(
                            ((thisWeek - lastWeek) * 100 / lastWeek).round(),
                          )
                        : l10n.changeDown(
                            ((lastWeek - thisWeek) * 100 / lastWeek).round(),
                          ),
                    style: theme.textTheme.labelLarge,
                  ),
          ),
        ),
        const SizedBox(height: Space.lg),
        SegmentedButton<_Period>(
          segments: [
            ButtonSegment(value: _Period.days, label: Text(l10n.dailyTitle)),
            ButtonSegment(value: _Period.weeks, label: Text(l10n.weeklyTitle)),
            ButtonSegment(
              value: _Period.months,
              label: Text(l10n.monthlyTitle),
            ),
          ],
          selected: {_period},
          onSelectionChanged: (v) => setState(() => _period = v.first),
        ),
        const SizedBox(height: Space.sm),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.sm,
              Space.lg,
              Space.sm,
              Space.sm,
            ),
            child: SizedBox(
              height: 200,
              child: _Bars(series: series, label: (d) => label.format(d)),
            ),
          ),
        ),
        const SizedBox(height: Space.lg),
        Text(l10n.byModeTitle, style: theme.textTheme.titleMedium),
        const SizedBox(height: Space.sm),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Space.lg),
            child: Row(
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 34,
                      sections: [
                        for (final mode in ActivityMode.values)
                          if ((byMode[mode] ?? 0) > 0)
                            PieChartSectionData(
                              value: byMode[mode]!.toDouble(),
                              color: colors[mode.index],
                              radius: 22,
                              showTitle: false,
                            ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: Space.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final mode in ActivityMode.values)
                        if ((byMode[mode] ?? 0) > 0)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: Space.xs / 2,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: colors[mode.index],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: Space.sm),
                                Expanded(
                                  child: Text(activityModeLabel(mode, l10n)),
                                ),
                                Text(
                                  formatDurationShort(byMode[mode]!, l10n),
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Space.lg),
        Text(l10n.byCategoryTitle, style: theme.textTheme.titleMedium),
        const SizedBox(height: Space.sm),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Space.lg),
            child: Column(
              children: [
                for (final e in stats.secondsByCategory.entries)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: Space.xs),
                    child: Row(
                      children: [
                        Icon(categoryIcon(e.key), size: 18),
                        const SizedBox(width: Space.sm),
                        SizedBox(
                          width: 96,
                          child: Text(categoryLabel(e.key, l10n)),
                        ),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(Radii.sm),
                            child: LinearProgressIndicator(
                              value: stats.totalSeconds == 0
                                  ? 0
                                  : e.value / stats.totalSeconds,
                              minHeight: 8,
                            ),
                          ),
                        ),
                        const SizedBox(width: Space.sm),
                        Text(
                          formatDurationShort(e.value, l10n),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (stats.topNames().isNotEmpty) ...[
          const SizedBox(height: Space.lg),
          Text(l10n.topProgramsTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: Space.sm),
          Card(
            child: Column(
              children: [
                for (final (name, count, seconds) in stats.topNames())
                  ListTile(
                    title: Text(name),
                    subtitle: Text(l10n.sessionsCount(count)),
                    trailing: Text(formatDurationShort(seconds, l10n)),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 150),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.bodySmall),
              const SizedBox(height: Space.xs),
              Text(value, style: theme.textTheme.titleLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bars extends StatelessWidget {
  const _Bars({required this.series, required this.label});

  final List<(DateTime, int)> series;
  final String Function(DateTime) label;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final minutes = [for (final (_, s) in series) s / 60];
    final max = minutes.fold<double>(0, (m, v) => v > m ? v : m);
    final step = (series.length / 7).ceil().clamp(1, series.length);
    return Semantics(
      label: [
        for (var i = 0; i < series.length; i++)
          '${label(series[i].$1)}: ${formatDurationShort(series[i].$2, l10n)}',
      ].join(', '),
      excludeSemantics: true,
      child: BarChart(
        BarChartData(
          maxY: max <= 0 ? 10 : max * 1.2,
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: colors.outlineVariant, strokeWidth: 0.5),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => colors.inverseSurface,
              getTooltipItem: (group, _, rod, _) => BarTooltipItem(
                '${label(series[group.x].$1)}\n'
                '${formatDurationShort(series[group.x].$2, l10n)}',
                Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: colors.onInverseSurface,
                ),
              ),
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 36,
                getTitlesWidget: (value, meta) => value == meta.max
                    ? const SizedBox.shrink()
                    : Text(
                        '${value.round()}',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  if (i < 0 || i >= series.length || i % step != 0) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: Space.sm),
                    child: Text(
                      label(series[i].$1),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < series.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: minutes[i],
                    width: series.length > 10 ? 10 : 18,
                    color: colors.primary,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(Radii.sm),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

enum _Filter { all, completed, stopped }

class _History extends StatefulWidget {
  const _History({required this.records});

  final List<ActivityRecord> records;

  @override
  State<_History> createState() => _HistoryState();
}

class _HistoryState extends State<_History> {
  String _query = '';
  _Filter _filter = _Filter.all;
  ActivityMode? _mode;
  bool _longestFirst = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final format = DateFormat.yMMMd(locale).add_Hm();
    final q = _query.trim().toLowerCase();
    final list = widget.records.where((r) {
      if (_filter == _Filter.completed && !r.completed) return false;
      if (_filter == _Filter.stopped && r.completed) return false;
      if (_mode != null && r.mode != _mode) return false;
      return q.isEmpty ||
          r.name.toLowerCase().contains(q) ||
          r.note.toLowerCase().contains(q) ||
          (r.project ?? '').toLowerCase().contains(q);
    }).toList();
    if (_longestFirst) {
      list.sort((a, b) => b.activeSeconds.compareTo(a.activeSeconds));
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.lg,
        Space.md,
        Space.lg,
        Space.xxl,
      ),
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: l10n.searchHistoryHint,
            prefixIcon: const Icon(Icons.search_rounded),
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: Space.sm),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final f in _Filter.values)
              ChoiceChip(
                label: Text(switch (f) {
                  _Filter.all => l10n.allFilter,
                  _Filter.completed => l10n.completedFilter,
                  _Filter.stopped => l10n.stoppedFilter,
                }),
                selected: _filter == f,
                onSelected: (_) => setState(() => _filter = f),
              ),
            DropdownButton<ActivityMode?>(
              value: _mode,
              hint: Text(l10n.typeLabel),
              items: [
                DropdownMenuItem(value: null, child: Text(l10n.allFilter)),
                for (final m in ActivityMode.values)
                  DropdownMenuItem(
                    value: m,
                    child: Text(activityModeLabel(m, l10n)),
                  ),
              ],
              onChanged: (v) => setState(() => _mode = v),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _longestFirst = !_longestFirst),
              icon: const Icon(Icons.swap_vert_rounded),
              label: Text(_longestFirst ? l10n.longestSort : l10n.newestSort),
            ),
          ],
        ),
        const SizedBox(height: Space.sm),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.all(Space.xxl),
            child: Text(l10n.noActivityYet, textAlign: TextAlign.center),
          ),
        for (final r in list)
          Card(
            margin: const EdgeInsets.only(bottom: Space.sm),
            child: ListTile(
              leading: Icon(categoryIcon(r.category)),
              title: Text(
                r.name.isEmpty ? activityModeLabel(r.mode, l10n) : r.name,
              ),
              subtitle: Text(
                '${format.format(r.startedAt)} · '
                '${r.completed ? l10n.reasonCompleted : l10n.reasonStopped}',
              ),
              trailing: Text(
                formatDurationShort(r.activeSeconds, l10n),
                style: theme.textTheme.titleSmall,
              ),
              onTap: () => showRecordDetails(context, r),
            ),
          ),
        if (widget.records.isNotEmpty) ...[
          const SizedBox(height: Space.lg),
          Center(
            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
              ),
              onPressed: () async {
                final ok = await confirmAction(
                  context,
                  title: l10n.clearActivityTitle,
                  message: l10n.clearActivityMessage,
                  confirm: l10n.delete,
                );
                if (ok) await ActivityRepository.instance.clear();
              },
              icon: const Icon(Icons.delete_sweep_outlined),
              label: Text(l10n.deleteActivityAction),
            ),
          ),
        ],
      ],
    );
  }
}

/// Details of one entry, with the user's own fields editable: name,
/// category, rating and note. Measured values are shown read-only.
Future<void> showRecordDetails(BuildContext context, ActivityRecord record) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _RecordSheet(record: record),
    );

class _RecordSheet extends StatefulWidget {
  const _RecordSheet({required this.record});

  final ActivityRecord record;

  @override
  State<_RecordSheet> createState() => _RecordSheetState();
}

class _RecordSheetState extends State<_RecordSheet> {
  late final _name = TextEditingController(text: widget.record.name);
  late final _note = TextEditingController(text: widget.record.note);
  late ProgramCategory _category = widget.record.category;
  late int? _rating = widget.record.rating;

  @override
  void dispose() {
    _name.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await ActivityRepository.instance.save(
      widget.record.copyWith(
        name: _name.text.trim(),
        note: _note.text.trim(),
        category: _category,
        rating: _rating,
        clearRating: _rating == null,
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  Future<void> _saveAsProgram() async {
    final l10n = context.l10n;
    final r = widget.record;
    final library = ProgramLibraryRepository.instance;
    final seconds = (r.plannedSeconds ?? r.activeSeconds).clamp(
      1,
      ProgramLimits.maxStageSeconds,
    );
    await library.save(
      TimerProgram.countdown(
        id: library.newId(),
        name: r.name.isEmpty ? activityModeLabel(r.mode, l10n) : r.name,
        seconds: seconds,
        category: r.category,
      ),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.programSaved)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final r = widget.record;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final format = DateFormat.yMMMd(locale).add_Hms();
    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: theme.textTheme.bodySmall),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              activityModeLabel(r.mode, l10n),
              style: theme.textTheme.titleSmall,
            ),
            row(l10n.startedLabel, format.format(r.startedAt)),
            row(l10n.endedLabel, format.format(r.endedAt)),
            if (r.plannedSeconds != null)
              row(l10n.plannedLabel, formatClock(r.plannedSeconds!)),
            row(l10n.actualLabel, formatClock(r.activeSeconds)),
            if (r.workSeconds > 0 && r.mode != ActivityMode.countdown)
              row(l10n.workTimeLabel, formatClock(r.workSeconds)),
            if (r.stagesPlanned != null && r.stagesPlanned! > 1)
              row(
                l10n.stagesLabel,
                '${r.stagesCompleted} / ${r.stagesPlanned}',
              ),
            row(l10n.resultLabel, endReasonLabel(r.reason, l10n)),
            if (r.project != null) row(l10n.projectLabel, r.project!),
            if (r.task != null) row(l10n.taskLabel, r.task!),
            if (r.laps.isNotEmpty)
              row(l10n.lapsTitle(r.laps.length), formatStopwatch(r.laps.last)),
            const SizedBox(height: Space.md),
            TextField(
              controller: _name,
              maxLength: ProgramLimits.maxNameLength,
              decoration: InputDecoration(labelText: l10n.nameLabel),
            ),
            DropdownButtonFormField<ProgramCategory>(
              initialValue: _category,
              decoration: InputDecoration(labelText: l10n.categoryLabel),
              items: [
                for (final c in ProgramCategory.values)
                  DropdownMenuItem(
                    value: c,
                    child: Text(categoryLabel(c, l10n)),
                  ),
              ],
              onChanged: (v) => setState(() => _category = v ?? _category),
            ),
            const SizedBox(height: Space.md),
            Text(l10n.ratingLabel, style: theme.textTheme.titleSmall),
            _RatingRow(
              value: _rating,
              onChanged: (v) => setState(() => _rating = v),
            ),
            TextField(
              controller: _note,
              maxLength: ActivityRecord.maxNoteLength,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.noteLabel),
            ),
            const SizedBox(height: Space.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: _saveAsProgram,
                  icon: const Icon(Icons.bookmark_add_outlined),
                  label: Text(l10n.saveAsProgramAction),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                  ),
                  onPressed: () async {
                    final ok = await confirmAction(
                      context,
                      title: l10n.deleteEntryTitle,
                      message: '',
                      confirm: l10n.delete,
                    );
                    if (!ok) return;
                    await ActivityRepository.instance.delete(r.id);
                    if (context.mounted) Navigator.pop(context);
                  },
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: Text(l10n.delete),
                ),
                FilledButton(onPressed: _save, child: Text(l10n.save)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 1-5 stars; tapping the current value clears it.
class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.value, required this.onChanged});

  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        for (var i = 1; i <= 5; i++)
          IconButton(
            tooltip: l10n.rateValue(i),
            isSelected: (value ?? 0) >= i,
            onPressed: () => onChanged(value == i ? null : i),
            icon: const Icon(Icons.star_outline_rounded),
            selectedIcon: const Icon(Icons.star_rounded),
          ),
      ],
    );
  }
}

/// Re-exported for the completion sheet.
Future<void> editRecord(BuildContext context, String id) async {
  final record = ActivityRepository.instance.byId(id);
  if (record == null) return;
  unawaited(showRecordDetails(context, record));
}
