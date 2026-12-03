import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/flip_clock.dart';
import '../../../core/widgets/preset_chip.dart';
import '../../../core/utils/time_formatters.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/tag_picker.dart';
import '../../../data/models/session_summary.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/repositories/quick_presets_repository.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../data/repositories/tags_repository.dart';
import '../../../core/utils/tag_labels.dart';
import '../../../core/time/runs.dart';
import '../../session/active_session_card.dart';
import '../../session/session_launcher.dart';
import '../../settings/screens/settings_screen.dart';
import '../widgets/daily_goal_card.dart';
import '../widgets/minutes_input_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _minutes = AppPreferencesRepository.instance.lastTimerMinutes;
  late Future<List<SessionSummary>> _recentSessions;

  @override
  void initState() {
    super.initState();
    SessionRepository.instance.addListener(_onRepositoryChanged);
    QuickPresetsRepository.instance.addListener(_onPresetsChanged);
    _reload();
  }

  void _onRepositoryChanged() {
    if (mounted) setState(_reload);
  }

  void _onPresetsChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    SessionRepository.instance.removeListener(_onRepositoryChanged);
    QuickPresetsRepository.instance.removeListener(_onPresetsChanged);
    super.dispose();
  }

  void _reload() {
    _recentSessions = SessionRepository.instance.getLatestSessions();
  }

  Future<void> _chooseCustomTime() async {
    final value = await promptForMinutes(
      context,
      title: context.l10n.customTime,
      initial: _minutes,
    );
    if (value != null && mounted) setState(() => _minutes = value);
  }

  Future<void> _addPreset() async {
    final l10n = context.l10n;
    final value = await promptForMinutes(context, title: l10n.addPreset);
    if (value == null || !mounted) return;
    final added = await QuickPresetsRepository.instance.addPreset(value);
    if (!added && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.presetAlreadyExists)));
    }
  }

  Future<void> _removePreset(int minutes) async {
    final l10n = context.l10n;
    final removed = await QuickPresetsRepository.instance.removePreset(minutes);
    if (!removed || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.presetRemoved),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () => QuickPresetsRepository.instance.addPreset(minutes),
        ),
      ),
    );
  }

  Future<void> _startTimer() async {
    await SessionLauncher.startTimer(
      context,
      minutes: _minutes,
      tag: TagsRepository.instance.selected,
    );
    if (mounted) setState(_reload);
  }

  @override
  Widget build(BuildContext context) => ResponsiveScaffold(
    child: ListView(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.appTitle,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            IconButton(
              tooltip: context.l10n.settings,
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
              ),
            ),
          ],
        ),
        const SizedBox(height: Space.xs),
        Text(
          context.l10n.chooseTimeDescription,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: Space.xl),
        const ActiveSessionCard(source: RunSource.home),
        const DailyGoalCard(),
        const SizedBox(height: Space.xxl),
        SectionTitle(context.l10n.timer),
        AppCard(
          child: Column(
            children: [
              TimerDisplay(
                text: formatFixedClock(_minutes * 60),
                maxHeight: 72,
                semanticsLabel: context.l10n.minutesValue(_minutes),
              ),
              const SizedBox(height: Space.xl),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final minutes in QuickPresetsRepository.instance.presets)
                    PresetChip(
                      label: '$minutes',
                      selected: _minutes == minutes,
                      onSelected: () => setState(() => _minutes = minutes),
                      onLongPress: () => _removePreset(minutes),
                      longPressHint: context.l10n.removeAction,
                    ),
                  ActionChip(
                    label: Text(context.l10n.custom),
                    avatar: const Icon(Icons.tune, size: 18),
                    onPressed: _chooseCustomTime,
                  ),
                  ActionChip(
                    label: Text(context.l10n.addPreset),
                    avatar: const Icon(Icons.add, size: 18),
                    onPressed: _addPreset,
                  ),
                ],
              ),
              const Divider(height: 36),
              Text(
                context.l10n.tagLabel,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: Space.md),
              const TagPicker(),
              const SizedBox(height: Space.xl),
              PrimaryButton(
                large: true,
                label: context.l10n.start,
                icon: Icons.play_arrow_rounded,
                onPressed: _startTimer,
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.xxl),
        SectionTitle(context.l10n.recentSessions),
        FutureBuilder<List<SessionSummary>>(
          future: _recentSessions,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(Space.xl),
                  child: CircularProgressIndicator(),
                ),
              );
            }
            final sessions = snapshot.data ?? const [];
            if (sessions.isEmpty) {
              return AppCard(
                child: Column(
                  children: [
                    const Icon(Icons.hourglass_empty_rounded, size: 34),
                    const SizedBox(height: Space.md),
                    Text(
                      context.l10n.completedTimeEmpty,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            return AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.sm,
              ),
              child: Column(
                children: [
                  for (var index = 0; index < sessions.length; index++) ...[
                    _SessionRow(session: sessions[index]),
                    if (index < sessions.length - 1) const Divider(height: 1),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    ),
  );
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.session});
  final SessionSummary session;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final duration = session.isFinished
        ? formatDuration(session.completedSeconds, l10n)
        : '${formatDuration(session.completedSeconds, l10n)} / ${formatDuration(session.plannedSeconds, l10n)}';
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(formatDate(session.date)),
      subtitle: Text(
        [
          session.type.name == 'focus' ? l10n.focus : l10n.timer,
          if (session.tag != null) tagLabel(session.tag!, l10n),
        ].join(' · '),
      ),
      trailing: Text(duration, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
