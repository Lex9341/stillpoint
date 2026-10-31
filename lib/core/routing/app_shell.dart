import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/tokens.dart';
import '../../data/models/achievement.dart';
import '../../data/repositories/app_preferences_repository.dart';
import '../../data/repositories/session_repository.dart';
import '../../data/repositories/tags_repository.dart';
import '../../data/services/home_widget_service.dart';
import '../../features/session/checkpoint_migration.dart';
import '../../features/session/session_launcher.dart';
import '../../features/stats/widgets/achievements_section.dart';
import '../../features/account/screens/account_screen.dart';
import '../../features/focus/screens/focus_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/stats/screens/stats_screen.dart';
import '../../features/timers/screens/timers_screen.dart';
import '../../features/timers/timer_hub_wiring.dart';
import '../../features/timers/timer_launcher.dart';
import '../../features/timers/widgets/completion_watcher.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  bool _checkedForRecovery = false;
  StreamSubscription<Uri?>? _widgetClicks;

  static const _screens = <Widget>[
    HomeScreen(),
    TimersScreen(),
    FocusScreen(),
    StatsScreen(),
    AccountScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _checkRecovery();
      await _handleWidgetLaunch(
        await HomeWidgetService.instance.initialLaunchUri(),
      );
    });
    _widgetClicks = HomeWidgetService.instance.clicks().listen(
      _handleWidgetLaunch,
    );
    SessionRepository.instance.addListener(_announceAchievements);
    unawaited(_announceAchievements());
    timerOpenRequests.addListener(_openRequestedTimer);
    WidgetsBinding.instance.addPostFrameCallback((_) => _openRequestedTimer());
  }

  static const _timersTab = 1;

  /// A notification about a toolkit timer was tapped: show that timer.
  void _openRequestedTimer() {
    final runId = timerOpenRequests.value;
    if (runId == null || !mounted) return;
    timerOpenRequests.value = null;
    setState(() => _index = _timersTab);
    unawaited(TimerLauncher.openRun(context, runId));
  }

  @override
  void dispose() {
    unawaited(_widgetClicks?.cancel());
    SessionRepository.instance.removeListener(_announceAchievements);
    timerOpenRequests.removeListener(_openRequestedTimer);
    super.dispose();
  }

  /// The widget's start button: start a timer unless a session is already
  /// running - a second tap must not stack sessions.
  Future<void> _handleWidgetLaunch(Uri? uri) async {
    final minutes = HomeWidgetService.startMinutesFrom(uri);
    if (minutes == null || !mounted) return;
    if (SessionLauncher.activeSession() != null) return;
    if (!mounted) return;
    await SessionLauncher.startTimer(
      context,
      minutes: minutes,
      tag: TagsRepository.instance.selected,
    );
  }

  /// Announces achievements unlocked since the last check. The very first
  /// check (fresh install or update from a version without achievements)
  /// only records what's already earned, so nobody gets a burst of toasts.
  Future<void> _announceAchievements() async {
    final repository = SessionRepository.instance;
    final preferences = AppPreferencesRepository.instance;
    final unlocked = Achievements.evaluate(
      sessions: await repository.getAllSessions(),
      stats: await repository.getStatistics(),
      dailyGoalMinutes: preferences.dailyGoalMinutes,
    ).where((a) => a.unlocked).map((a) => a.id).toList();
    final seen = preferences.seenAchievements;
    final ids = unlocked.map((id) => id.name).toSet();
    if (seen == null) {
      await preferences.setSeenAchievements(ids);
      return;
    }
    final fresh = unlocked.where((id) => !seen.contains(id.name)).toList();
    if (fresh.isEmpty) return;
    await preferences.setSeenAchievements({...seen, ...ids});
    if (!mounted) return;
    final l10n = context.l10n;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.emoji_events_rounded),
            const SizedBox(width: Space.md),
            Expanded(
              child: Text(
                l10n.achievementUnlocked(
                  fresh.map((id) => achievementTitle(id, l10n)).join(', '),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkRecovery() async {
    if (_checkedForRecovery) return;
    _checkedForRecovery = true;
    final checkpoint = await SessionRepository.instance.readCheckpoint();
    if (checkpoint == null || !mounted) return;
    final l10n = context.l10n;
    final resume = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(l10n.resumeSessionTitle),
        content: Text(l10n.resumeSessionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.discardAction),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.resumeAction),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (resume ?? false) {
      // Sessions saved by the old (pre-1.3.1) screens continue in the
      // shared timer engine, paused or running as they were.
      final run = adoptCheckpoint(checkpoint, l10n);
      await SessionRepository.instance.clearCheckpoint();
      if (!mounted) return;
      await TimerLauncher.openRun(context, run.id);
    } else {
      await SessionRepository.instance.discardCheckpointAsPartialSession(
        checkpoint,
      );
    }
  }

  List<(IconData, IconData, String)> _destinations(BuildContext context) => [
    (Icons.home_outlined, Icons.home, context.l10n.home),
    (Icons.timer_outlined, Icons.timer, context.l10n.timersTab),
    (
      Icons.center_focus_strong_outlined,
      Icons.center_focus_strong,
      context.l10n.focus,
    ),
    (Icons.bar_chart_outlined, Icons.bar_chart, context.l10n.stats),
    (Icons.person_outline, Icons.person, context.l10n.account),
  ];

  @override
  Widget build(BuildContext context) {
    final destinations = _destinations(context);
    // Hidden tabs keep their state but stop their tickers.
    final body = CompletionWatcher(
      child: IndexedStack(
        index: _index,
        children: [
          for (var i = 0; i < _screens.length; i++)
            TickerMode(enabled: i == _index, child: _screens[i]),
        ],
      ),
    );
    void select(int value) => setState(() => _index = value);
    // Tablets, desktop and phones in landscape: a side rail keeps the
    // vertical space for the timer.
    final wide = MediaQuery.sizeOf(context).width >= 600;
    if (wide) {
      return Scaffold(
        body: Row(
          children: [
            SafeArea(
              right: false,
              child: NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: select,
                labelType: NavigationRailLabelType.all,
                backgroundColor: Theme.of(context).colorScheme.surface,
                destinations: [
                  for (final (icon, selected, label) in destinations)
                    NavigationRailDestination(
                      icon: Icon(icon),
                      selectedIcon: Icon(selected),
                      label: Text(label),
                    ),
                ],
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      );
    }
    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: select,
        destinations: [
          for (final (icon, selected, label) in destinations)
            NavigationDestination(
              icon: Icon(icon),
              selectedIcon: Icon(selected),
              label: label,
            ),
        ],
      ),
    );
  }
}
