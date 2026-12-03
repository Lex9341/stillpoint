import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../data/repositories/activity_repository.dart';
import '../timer_labels.dart';

/// Shows the completion sheet (extend / repeat / close, optional rating and
/// note) once per run that completed on its own - whether that happened
/// on screen or while the app was closed. Stopped runs don't get one.
class CompletionWatcher extends StatefulWidget {
  const CompletionWatcher({super.key, required this.child});

  final Widget child;

  @override
  State<CompletionWatcher> createState() => _CompletionWatcherState();
}

class _CompletionWatcherState extends State<CompletionWatcher> {
  final _shown = <String>{};
  bool _showing = false;

  @override
  void initState() {
    super.initState();
    TimerHub.instance.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    TimerHub.instance.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (_showing || !mounted) return;
    final run = TimerHub.instance.programRuns
        .where(
          (r) =>
              r.status == RunStatus.finished &&
              r.endReason == RunEndReason.completed &&
              !_shown.contains(r.id),
        )
        .firstOrNull;
    if (run == null) return;
    _shown.add(run.id);
    _showing = true;
    // Never open a route while the framework is notifying listeners.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) => _CompletionSheet(runId: run.id),
        );
      }
      _showing = false;
      _check();
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _CompletionSheet extends StatefulWidget {
  const _CompletionSheet({required this.runId});

  final String runId;

  @override
  State<_CompletionSheet> createState() => _CompletionSheetState();
}

class _CompletionSheetState extends State<_CompletionSheet> {
  final _note = TextEditingController();
  int? _rating;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  /// The user's own assessment goes on the history entry, apart from the
  /// measured values.
  Future<void> _saveAssessment() async {
    final note = _note.text.trim();
    if (note.isEmpty && _rating == null) return;
    final repo = ActivityRepository.instance;
    final record = repo.byId(widget.runId);
    if (record == null) return;
    await repo.save(record.copyWith(note: note, rating: _rating));
  }

  Future<void> _close({required Future<void> Function() then}) async {
    await _saveAssessment();
    await then();
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final hub = TimerHub.instance;
    final run = hub.byId(widget.runId);
    if (run is! ProgramRun) return const SizedBox.shrink();
    final planned = run.plannedLength();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.check_circle_rounded,
              size: 48,
              color: theme.colorScheme.tertiary,
            ),
            const SizedBox(height: Space.sm),
            Text(
              l10n.timerFinishedTitle(runDisplayName(run, l10n)),
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            if (planned != null)
              Text(
                formatDurationShort(planned.inSeconds, l10n),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            const SizedBox(height: Space.lg),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () =>
                      _close(then: () async => hub.extend(run.id, 60)),
                  child: Text(l10n.plusMinute),
                ),
                OutlinedButton(
                  onPressed: () =>
                      _close(then: () async => hub.extend(run.id, 5 * 60)),
                  child: Text(l10n.plusFiveMinutes),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => _close(then: () async => hub.repeat(run.id)),
                  icon: const Icon(Icons.replay_rounded),
                  label: Text(l10n.repeatAction),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            Text(l10n.howDidItGo, style: theme.textTheme.titleSmall),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 1; i <= 5; i++)
                  IconButton(
                    tooltip: l10n.rateValue(i),
                    isSelected: (_rating ?? 0) >= i,
                    onPressed: () =>
                        setState(() => _rating = _rating == i ? null : i),
                    icon: const Icon(Icons.star_outline_rounded),
                    selectedIcon: const Icon(Icons.star_rounded),
                  ),
              ],
            ),
            TextField(
              controller: _note,
              maxLength: 500,
              decoration: InputDecoration(hintText: l10n.noteHint),
            ),
            const SizedBox(height: Space.sm),
            FilledButton(
              onPressed: () => _close(then: () => hub.dismiss(run.id)),
              child: Text(l10n.closeAction),
            ),
          ],
        ),
      ),
    );
  }
}
