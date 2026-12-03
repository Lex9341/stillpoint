import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/timer_hub.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../panels/countdown_panel.dart';
import '../panels/interval_panel.dart';
import '../panels/multi_panel.dart';
import '../panels/pomodoro_panel.dart';
import '../panels/stopwatch_panel.dart';
import '../services/toolkit_transfer_ui.dart';
import '../timer_labels.dart';
import 'active_sessions_screen.dart';
import 'activity_screen.dart';
import 'library_screen.dart';
import 'toolkit_settings_screen.dart';

/// The Timers tab: one place for countdown, stopwatch, Pomodoro, intervals
/// and multi-timers. The last mode used is remembered.
class TimersScreen extends StatelessWidget {
  const TimersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = ToolkitSettingsRepository.instance;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final mode = settings.settings.lastMode;
        return SafeArea(
          child: Column(
            children: [
              const _Header(),
              _ModeSwitcher(
                selected: mode,
                onSelected: (value) {
                  HapticFeedback.selectionClick();
                  settings.update((s) => s.lastMode = value);
                },
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: settings.settings.reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 220),
                  child: KeyedSubtree(
                    key: ValueKey(mode),
                    child: switch (mode) {
                      ToolkitMode.countdown => const CountdownPanel(),
                      ToolkitMode.stopwatch => const StopwatchPanel(),
                      ToolkitMode.pomodoro => const PomodoroPanel(),
                      ToolkitMode.interval => const IntervalPanel(),
                      ToolkitMode.multi => const MultiPanel(),
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

enum _MenuItem { history, settings, transfer }

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    void push(Widget screen) =>
        Navigator.of(context)
            .push<void>(MaterialPageRoute(builder: (_) => screen));
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Space.xl,
        Space.sm,
        Space.sm,
        Space.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(l10n.timersTab, style: theme.textTheme.headlineSmall),
          ),
          ListenableBuilder(
            listenable: TimerHub.instance,
            builder: (context, _) {
              final count = TimerHub.instance.activeCount;
              return IconButton(
                tooltip: l10n.activeSessionsAction,
                onPressed: () => push(const ActiveSessionsScreen()),
                icon: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: const Icon(Icons.layers_outlined),
                ),
              );
            },
          ),
          IconButton(
            tooltip: l10n.libraryAction,
            onPressed: () => push(const LibraryScreen()),
            icon: const Icon(Icons.collections_bookmark_outlined),
          ),
          PopupMenuButton<_MenuItem>(
            onSelected: (item) => switch (item) {
              _MenuItem.history => push(const ActivityScreen()),
              _MenuItem.settings => push(const ToolkitSettingsScreen()),
              _MenuItem.transfer => showTransferMenu(context),
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: _MenuItem.history,
                child: ListTile(
                  leading: const Icon(Icons.insights_outlined),
                  title: Text(l10n.historyStatsAction),
                ),
              ),
              PopupMenuItem(
                value: _MenuItem.settings,
                child: ListTile(
                  leading: const Icon(Icons.tune_rounded),
                  title: Text(l10n.timerSettingsAction),
                ),
              ),
              PopupMenuItem(
                value: _MenuItem.transfer,
                child: ListTile(
                  leading: const Icon(Icons.import_export_rounded),
                  title: Text(l10n.importExportAction),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModeSwitcher extends StatelessWidget {
  const _ModeSwitcher({required this.selected, required this.onSelected});

  final ToolkitMode selected;
  final ValueChanged<ToolkitMode> onSelected;

  static const _icons = {
    ToolkitMode.countdown: Icons.hourglass_empty_rounded,
    ToolkitMode.stopwatch: Icons.timer_outlined,
    ToolkitMode.pomodoro: Icons.local_fire_department_outlined,
    ToolkitMode.interval: Icons.fitness_center_rounded,
    ToolkitMode.multi: Icons.view_agenda_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Space.lg),
        children: [
          // Pomodoro (the focus mode) right after the plain timer, so it
          // is never cut off at the edge of a phone screen.
          for (final mode in const [
            ToolkitMode.countdown,
            ToolkitMode.pomodoro,
            ToolkitMode.stopwatch,
            ToolkitMode.interval,
            ToolkitMode.multi,
          ])
            Padding(
              padding: const EdgeInsets.only(right: Space.sm),
              child: ChoiceChip(
                avatar: Icon(_icons[mode], size: 18),
                label: Text(toolkitModeLabel(mode, l10n)),
                selected: mode == selected,
                showCheckmark: false,
                onSelected: (_) => onSelected(mode),
              ),
            ),
        ],
      ),
    );
  }
}
