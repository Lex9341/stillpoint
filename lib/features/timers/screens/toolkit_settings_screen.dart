import '../../../core/theme/tokens.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../data/repositories/activity_repository.dart';
import '../../../data/repositories/billing_repository.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../../../data/services/toolkit_feedback_service.dart';
import '../services/toolkit_transfer_ui.dart';
import '../timer_labels.dart';
import '../widgets/run_view.dart';
import '../widgets/timer_ring.dart';

/// Sounds, vibration, look of the timer, suggestions and data. Every change
/// applies immediately (the preview ring updates as you go).
class ToolkitSettingsScreen extends StatelessWidget {
  const ToolkitSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final repo = ToolkitSettingsRepository.instance;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.timerSettingsAction)),
      body: ListenableBuilder(
        listenable: Listenable.merge([repo, BillingRepository.instance]),
        builder: (context, _) {
          final s = repo.settings;
          Widget section(String title) => Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.xl,
              Space.lg,
              Space.sm,
            ),
            child: Text(title, style: theme.textTheme.titleMedium),
          );
          return ListView(
            padding: const EdgeInsets.only(bottom: Space.xxl),
            children: [
              section(l10n.perEventSoundsLabel),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                child: Text(
                  l10n.soundSystemNote,
                  style: theme.textTheme.bodySmall,
                ),
              ),
              for (final event in ToolkitEvent.values)
                ListTile(
                  title: Text(toolkitEventLabel(event, l10n)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: l10n.previewAction,
                        onPressed: () => ToolkitFeedbackService.instance
                            .preview(s.soundPack, event),
                        icon: const Icon(Icons.play_circle_outline_rounded),
                      ),
                      IconButton(
                        tooltip: l10n.soundsSection,
                        isSelected: s.sounds[event] ?? true,
                        onPressed: () => repo.update(
                          (s) => s.sounds[event] = !(s.sounds[event] ?? true),
                        ),
                        icon: const Icon(Icons.volume_off_outlined),
                        selectedIcon: const Icon(Icons.volume_up_rounded),
                      ),
                      IconButton(
                        tooltip: l10n.vibrationSection,
                        isSelected: s.vibrations[event] ?? true,
                        onPressed: () {
                          final on = !(s.vibrations[event] ?? true);
                          repo.update((s) => s.vibrations[event] = on);
                          if (on) {
                            unawaited(
                              ToolkitFeedbackService.instance.haptic(event),
                            );
                          }
                        },
                        icon: const Icon(Icons.mobile_off_outlined),
                        selectedIcon: const Icon(Icons.vibration_rounded),
                      ),
                    ],
                  ),
                ),
              section(l10n.appearanceSection),
              Center(
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: TimerRing(
                    rings: [RingValue(0.65, theme.colorScheme.primary)],
                    style: s.ringStyle,
                    thickness: s.ringThickness,
                    child: FittedBox(
                      child: Text(
                        '24:18',
                        style: theme.textTheme.displayLarge?.copyWith(
                          fontSize: 48 * s.digitScale,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final style in RingStyle.values)
                      ChoiceChip(
                        label: Text(ringStyleLabel(style, l10n)),
                        selected: s.ringStyle == style,
                        onSelected: (_) =>
                            repo.update((s) => s.ringStyle = style),
                      ),
                  ],
                ),
              ),
              ListTile(
                title: Text(l10n.ringThicknessLabel),
                subtitle: Slider(
                  value: s.ringThickness,
                  min: 4,
                  max: 24,
                  divisions: 10,
                  onChanged: (v) => repo.update((s) => s.ringThickness = v),
                ),
              ),
              ListTile(
                title: Text(l10n.digitSizeLabel),
                subtitle: Slider(
                  value: s.digitScale,
                  min: 0.7,
                  max: 1.4,
                  divisions: 7,
                  label: '${(s.digitScale * 100).round()}%',
                  onChanged: (v) => repo.update((s) => s.digitScale = v),
                ),
              ),
              SwitchListTile(
                title: Text(l10n.showHundredthsLabel),
                value: s.showHundredths,
                onChanged: (v) => repo.update((s) => s.showHundredths = v),
              ),
              SwitchListTile(
                title: Text(l10n.reduceMotionLabel),
                value: s.reduceMotion,
                onChanged: (v) => repo.update((s) => s.reduceMotion = v),
              ),
              section(l10n.suggestionsSection),
              SwitchListTile(
                title: Text(l10n.smartSuggestionsLabel),
                subtitle: Text(l10n.suggestionsExplain),
                value: s.smartSuggestions,
                onChanged: (v) => repo.update((s) => s.smartSuggestions = v),
              ),
              ListTile(
                leading: const Icon(Icons.history_toggle_off_rounded),
                title: Text(l10n.clearSuggestionsAction),
                enabled: s.usage.isNotEmpty,
                onTap: repo.clearUsage,
              ),
              section(l10n.dataSection),
              ListTile(
                leading: const Icon(Icons.upload_rounded),
                title: Text(l10n.export),
                onTap: () => exportToolkit(context),
              ),
              ListTile(
                leading: const Icon(Icons.download_rounded),
                title: Text(l10n.importAction),
                onTap: () => importToolkit(context),
              ),
              ListTile(
                leading: const Icon(Icons.table_chart_outlined),
                title: Text(l10n.exportCsvAction),
                onTap: () => exportHistoryCsv(context),
              ),
              ListTile(
                leading: const Icon(Icons.settings_backup_restore_rounded),
                title: Text(l10n.resetToolkitSettings),
                onTap: () async {
                  final ok = await confirmAction(
                    context,
                    title: l10n.resetToolkitSettings,
                    message: l10n.resetToolkitMessage,
                    confirm: l10n.resetAction,
                  );
                  if (ok) await repo.resetToDefaults();
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.delete_sweep_outlined,
                  color: theme.colorScheme.error,
                ),
                title: Text(l10n.deleteActivityAction),
                onTap: () async {
                  final ok = await confirmAction(
                    context,
                    title: l10n.clearActivityTitle,
                    message: l10n.clearActivityMessage,
                    confirm: l10n.delete,
                  );
                  if (ok) await ActivityRepository.instance.clear();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
