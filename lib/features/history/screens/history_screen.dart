import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/time_formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../data/models/session_summary.dart';
import '../../../data/models/timer_session.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../data/services/session_export_service.dart';

enum _HistoryAction { export, import, deleteAll }

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  SessionType? _typeFilter;
  bool? _finishedFilter;

  Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String message,
  }) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _deleteSession(
    BuildContext context,
    SessionSummary session,
  ) async {
    final l10n = context.l10n;
    final confirmed = await _confirm(
      context,
      title: l10n.deleteSessionConfirmTitle,
      message: l10n.deleteSessionConfirmMessage,
    );
    if (!confirmed) return;
    await SessionRepository.instance.deleteSession(session.id, session.type);
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.sessionDeleted)));
    }
  }

  Future<void> _deleteAll(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await _confirm(
      context,
      title: l10n.deleteAllConfirmTitle,
      message: l10n.deleteAllConfirmMessage,
    );
    if (!confirmed) return;
    await SessionRepository.instance.deleteAllSessions();
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.allSessionsDeleted)));
    }
  }

  Future<void> _exportSessions(BuildContext context) async {
    final l10n = context.l10n;
    final ok = await SessionExportService.instance.exportSessions();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? l10n.exportSuccess : l10n.exportFailed)),
    );
  }

  Future<void> _importSessions(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await _confirm(
      context,
      title: l10n.importConfirmTitle,
      message: l10n.importConfirmMessage,
    );
    if (!confirmed) return;
    final result = await SessionExportService.instance.importSessions();
    if (!context.mounted) return;
    if (result == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.importCancelled)));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.importSuccess(result.importedCount, result.skippedCount),
        ),
      ),
    );
  }

  List<SessionSummary> _applyFilters(List<SessionSummary> sessions) {
    return sessions
        .where((session) => _typeFilter == null || session.type == _typeFilter)
        .where(
          (session) =>
              _finishedFilter == null || session.isFinished == _finishedFilter,
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.history),
      actions: [
        ListenableBuilder(
          listenable: SessionRepository.instance,
          builder: (context, _) => FutureBuilder<List<SessionSummary>>(
            future: SessionRepository.instance.getAllSessions(),
            builder: (context, snapshot) {
              final hasSessions = (snapshot.data ?? const []).isNotEmpty;
              return PopupMenuButton<_HistoryAction>(
                onSelected: (action) {
                  switch (action) {
                    case _HistoryAction.export:
                      _exportSessions(context);
                    case _HistoryAction.import:
                      _importSessions(context);
                    case _HistoryAction.deleteAll:
                      _deleteAll(context);
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: _HistoryAction.export,
                    enabled: hasSessions,
                    child: Text(context.l10n.export),
                  ),
                  PopupMenuItem(
                    value: _HistoryAction.import,
                    child: Text(context.l10n.import),
                  ),
                  PopupMenuItem(
                    value: _HistoryAction.deleteAll,
                    enabled: hasSessions,
                    child: Text(context.l10n.deleteAll),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    ),
    body: ResponsiveScaffold(
      child: ListenableBuilder(
        listenable: SessionRepository.instance,
        builder: (context, _) => FutureBuilder<List<SessionSummary>>(
          future: SessionRepository.instance.getAllSessions(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final allSessions = snapshot.data!;
            if (allSessions.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(Space.xl),
                  child: Text(
                    context.l10n.historyEmpty,
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            final sessions = _applyFilters(allSessions);
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.md),
                  child: _FilterRow(
                    typeFilter: _typeFilter,
                    finishedFilter: _finishedFilter,
                    onTypeChanged: (value) =>
                        setState(() => _typeFilter = value),
                    onFinishedChanged: (value) =>
                        setState(() => _finishedFilter = value),
                  ),
                ),
                Expanded(
                  child: sessions.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(Space.xl),
                            child: Text(
                              context.l10n.historyFilterEmpty,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: sessions.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: Space.md),
                          itemBuilder: (context, index) => _HistoryRow(
                            session: sessions[index],
                            onDelete: () =>
                                _deleteSession(context, sessions[index]),
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.typeFilter,
    required this.finishedFilter,
    required this.onTypeChanged,
    required this.onFinishedChanged,
  });

  final SessionType? typeFilter;
  final bool? finishedFilter;
  final ValueChanged<SessionType?> onTypeChanged;
  final ValueChanged<bool?> onFinishedChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilterChip(
          label: Text(l10n.focus),
          selected: typeFilter == SessionType.focus,
          onSelected: (selected) =>
              onTypeChanged(selected ? SessionType.focus : null),
        ),
        FilterChip(
          label: Text(l10n.timer),
          selected: typeFilter == SessionType.timer,
          onSelected: (selected) =>
              onTypeChanged(selected ? SessionType.timer : null),
        ),
        FilterChip(
          label: Text(l10n.finished),
          selected: finishedFilter == true,
          onSelected: (selected) => onFinishedChanged(selected ? true : null),
        ),
        FilterChip(
          label: Text(l10n.partial),
          selected: finishedFilter == false,
          onSelected: (selected) => onFinishedChanged(selected ? false : null),
        ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.session, required this.onDelete});

  final SessionSummary session;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final duration = session.isFinished
        ? formatDuration(session.completedSeconds, l10n)
        : '${formatDuration(session.completedSeconds, l10n)} / '
              '${formatDuration(session.plannedSeconds, l10n)}';
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.xs,
      ),
      child: ListTile(
        leading: Icon(
          session.type.name == 'focus'
              ? Icons.center_focus_strong
              : Icons.timer_outlined,
        ),
        title: Text(formatDate(session.date)),
        subtitle: Text(session.isFinished ? l10n.finished : l10n.partial),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(duration, style: Theme.of(context).textTheme.titleMedium),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.delete,
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
