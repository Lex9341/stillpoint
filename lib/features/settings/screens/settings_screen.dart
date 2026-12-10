import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../data/models/completion_sound.dart';
import '../../../data/models/ambient_sound.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/services/ambient_sound_service.dart';
import '../../../data/repositories/billing_repository.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../../../data/services/feedback_service.dart';
import '../../../data/services/toolkit_feedback_service.dart';
import '../../../data/services/flip_detector.dart';
import '../../../data/services/notification_service.dart';
import '../../../data/services/reminder_service.dart';
import '../../home/widgets/daily_goal_card.dart';
import '../../session/flip_intro_screen.dart';
import '../../themes/controllers/theme_controller.dart';
import '../../themes/screens/themes_screen.dart';
import '../../timers/screens/toolkit_settings_screen.dart';
import '../../timers/timer_labels.dart';
import 'privacy_policy_screen.dart';

/// Languages beyond English/Russian are listed by their own name, so the
/// picker is readable whatever language the app is currently in.
const _nativeLanguageNames = {
  'es': 'Español',
  'fr': 'Français',
  'pt': 'Português',
  'de': 'Deutsch',
  'tr': 'Türkçe',
  'id': 'Bahasa Indonesia',
  'hi': 'हिन्दी',
  'zh': '简体中文',
  'uz': 'Oʻzbekcha',
};

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  bool? _exactAllowed;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshExact();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Coming back from the system "Alarms & reminders" page.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshExact();
  }

  Future<void> _refreshExact() async {
    final allowed = await NotificationService.instance.canScheduleExact();
    if (mounted) setState(() => _exactAllowed = allowed);
  }

  Future<void> _setNotifications(bool value) async {
    await AppPreferencesRepository.instance.setNotificationsEnabled(value);
    if (value) await NotificationService.instance.requestPermission();
  }

  Future<void> _setReminders(bool value) async {
    await AppPreferencesRepository.instance.setRemindersEnabled(value);
    if (value) await NotificationService.instance.requestPermission();
    await ReminderService.instance.reschedule();
  }

  Future<void> _chooseReminderTime(BuildContext context) async {
    final preferences = AppPreferencesRepository.instance;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: preferences.reminderMinuteOfDay ~/ 60,
        minute: preferences.reminderMinuteOfDay % 60,
      ),
    );
    if (picked == null) return;
    await preferences.setReminderMinuteOfDay(picked.hour * 60 + picked.minute);
    await ReminderService.instance.reschedule();
  }

  Future<void> _chooseLanguage(BuildContext context) async {
    final preferences = AppPreferencesRepository.instance;
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(context.l10n.systemDefault),
                trailing: preferences.language == 'system'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.pop(context, 'system'),
              ),
              ListTile(
                title: Text(context.l10n.english),
                trailing: preferences.language == 'en'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.pop(context, 'en'),
              ),
              ListTile(
                title: Text(context.l10n.russian),
                trailing: preferences.language == 'ru'
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.pop(context, 'ru'),
              ),
              for (final entry in _nativeLanguageNames.entries)
                ListTile(
                  title: Text(entry.value),
                  trailing: preferences.language == entry.key
                      ? const Icon(Icons.check)
                      : null,
                  onTap: () => Navigator.pop(context, entry.key),
                ),
            ],
          ),
        ),
      ),
    );
    if (selected != null) await preferences.setLanguage(selected);
  }

  /// Finish sound for every timer. A tap plays the sound and selects it;
  /// the sheet stays open so sounds can be compared.
  Future<void> _chooseCompletionSound(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => ListenableBuilder(
          listenable: AppPreferencesRepository.instance,
          builder: (context, _) {
            final preferences = AppPreferencesRepository.instance;
            final vip = BillingRepository.instance.hasVip;
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final sound in CompletionSound.values)
                      _choiceTile(
                        context,
                        icon: sound.isSilent
                            ? Icons.volume_off_outlined
                            : Icons.music_note_outlined,
                        label: sound.label(context.l10n),
                        locked: sound.isVip && !vip,
                        selected: FeedbackService.effectiveSound() == sound,
                        onTap: () {
                          unawaited(preferences.setCompletionSound(sound));
                          unawaited(
                            ToolkitFeedbackService.instance.previewFinish(
                              sound,
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      );

  /// Background sound during focus (VIP; "Off" is free).
  Future<void> _chooseAmbientSound(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => ListenableBuilder(
          listenable: AppPreferencesRepository.instance,
          builder: (context, _) {
            final vip = BillingRepository.instance.hasVip;
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        Space.lg,
                        0,
                        Space.lg,
                        Space.sm,
                      ),
                      child: Text(context.l10n.ambientSoundHint),
                    ),
                    for (final sound in AmbientSound.values)
                      _choiceTile(
                        context,
                        icon: sound == AmbientSound.off
                            ? Icons.volume_off_outlined
                            : Icons.waves_rounded,
                        label: sound.label(context.l10n),
                        locked: sound != AmbientSound.off && !vip,
                        selected: AmbientSoundService.chosen == sound,
                        onTap: () {
                          unawaited(
                            AppPreferencesRepository.instance.setAmbientSound(
                              sound,
                            ),
                          );
                          unawaited(
                            AmbientSoundService.instance.preview(sound),
                          );
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      );

  /// Cues between start and finish (stage changes, last seconds).
  Future<void> _chooseStageSounds(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => ListenableBuilder(
          listenable: ToolkitSettingsRepository.instance,
          builder: (context, _) {
            final repo = ToolkitSettingsRepository.instance;
            final vip = BillingRepository.instance.hasVip;
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final pack in SoundPack.values)
                    _choiceTile(
                      context,
                      icon: Icons.graphic_eq_rounded,
                      label: soundPackLabel(pack, context.l10n),
                      locked: ToolkitFeedbackService.isVipPack(pack) && !vip,
                      selected:
                          ToolkitFeedbackService.effectivePack(
                            repo.settings.soundPack,
                          ) ==
                          pack,
                      onTap: () {
                        unawaited(repo.update((s) => s.soundPack = pack));
                        unawaited(
                          ToolkitFeedbackService.instance.preview(
                            pack,
                            ToolkitEvent.workStart,
                          ),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        ),
      );

  Widget _choiceTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool locked,
    required bool selected,
    required VoidCallback onTap,
  }) => ListTile(
    leading: Icon(icon),
    title: Text(label),
    subtitle: locked ? Text(context.l10n.vipOnly) : null,
    trailing: locked
        ? const Icon(Icons.lock_outline)
        : selected
        ? Icon(
            Icons.check_rounded,
            color: Theme.of(context).colorScheme.primary,
          )
        : null,
    selected: selected,
    onTap: locked
        ? () =>
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(context.l10n.vipOnly)))
        : onTap,
  );

  String _languageLabel(BuildContext context, String language) =>
      switch (language) {
        'en' => context.l10n.english,
        'ru' => context.l10n.russian,
        _ => _nativeLanguageNames[language] ?? context.l10n.systemDefault,
      };

  String _formatMinuteOfDay(BuildContext context, int minuteOfDay) => TimeOfDay(
    hour: minuteOfDay ~/ 60,
    minute: minuteOfDay % 60,
  ).format(context);

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.settings)),
    body: ResponsiveScaffold(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          AppPreferencesRepository.instance,
          BillingRepository.instance,
          ToolkitSettingsRepository.instance,
        ]),
        builder: (context, _) {
          final preferences = AppPreferencesRepository.instance;
          final toolkit = ToolkitSettingsRepository.instance.settings;
          final l10n = context.l10n;
          final showExact =
              defaultTargetPlatform == TargetPlatform.android &&
              !kIsWeb &&
              preferences.notificationsEnabled &&
              _exactAllowed != null;
          final theme = ThemeController.instance.effectiveChoice;
          void push(Widget screen) =>
              Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => screen));
          return ListView(
            children: [
              SettingsSection(
                title: l10n.settingsSectionTimer,
                children: [
                  if (FlipDetector.instance.isSupported)
                    SettingsTile(
                      icon: Icons.screen_rotation_alt_rounded,
                      title: l10n.flipModeSetting,
                      subtitle: l10n.flipModeSettingSubtitle,
                      value: preferences.flipModeEnabled,
                      onChanged: preferences.setFlipModeEnabled,
                    ),
                  if (FlipDetector.instance.isSupported &&
                      preferences.flipModeEnabled)
                    SettingsTile(
                      icon: Icons.local_fire_department_outlined,
                      title: l10n.strictModeSetting,
                      subtitle: l10n.strictModeSettingSubtitle(
                        AppPreferencesRepository.strictGraceSeconds,
                      ),
                      value: preferences.strictModeEnabled,
                      onChanged: preferences.setStrictModeEnabled,
                    ),
                  if (FlipDetector.instance.isSupported &&
                      preferences.flipModeEnabled)
                    SettingsTile(
                      icon: Icons.help_outline_rounded,
                      title: l10n.flipIntroSetting,
                      subtitle: l10n.flipIntroSettingSubtitle,
                      onTap: () => FlipIntroScreen.show(context),
                    ),
                  SettingsTile(
                    icon: Icons.flag_outlined,
                    title: l10n.dailyGoalSetting,
                    subtitle: preferences.dailyGoalMinutes == 0
                        ? l10n.dailyGoalOff
                        : l10n.minutesValue(preferences.dailyGoalMinutes),
                    onTap: () async {
                      await pickDailyGoal(context);
                      await ReminderService.instance.reschedule();
                    },
                  ),
                  SettingsTile(
                    icon: Icons.light_mode_outlined,
                    title: l10n.keepScreenAwake,
                    value: preferences.keepScreenAwakeEnabled,
                    onChanged: preferences.setKeepScreenAwakeEnabled,
                  ),
                  SettingsTile(
                    icon: Icons.tune_rounded,
                    title: l10n.timerSettingsAction,
                    subtitle: l10n.timerSettingsHint,
                    onTap: () => push(const ToolkitSettingsScreen()),
                  ),
                ],
              ),
              SettingsSection(
                title: l10n.settingsSectionSound,
                children: [
                  SettingsTile(
                    icon: Icons.notifications_active_outlined,
                    title: l10n.finishSoundLabel,
                    subtitle: FeedbackService.effectiveSound().label(l10n),
                    onTap: () => _chooseCompletionSound(context),
                  ),
                  SettingsTile(
                    icon: Icons.waves_rounded,
                    title: l10n.ambientSoundLabel,
                    subtitle: AmbientSoundService.chosen.label(l10n),
                    onTap: () => _chooseAmbientSound(context),
                  ),
                  SettingsTile(
                    icon: Icons.graphic_eq_rounded,
                    title: l10n.stageSoundsLabel,
                    subtitle:
                        '${soundPackLabel(ToolkitFeedbackService.effectivePack(toolkit.soundPack), l10n)} · ${l10n.stageSoundsHint}',
                    onTap: () => _chooseStageSounds(context),
                  ),
                  SettingsTile(
                    icon: Icons.volume_up_outlined,
                    title: l10n.volumeLabel,
                    subtitle: '${(toolkit.volume * 100).round()}%',
                    trailing: IconButton(
                      tooltip: l10n.testSound,
                      icon: const Icon(Icons.play_circle_outline_rounded),
                      onPressed: () => ToolkitFeedbackService.instance.preview(
                        toolkit.soundPack,
                        ToolkitEvent.finish,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.xxxl + Space.sm,
                      0,
                      Space.md,
                      Space.sm,
                    ),
                    child: Slider(
                      value: toolkit.volume,
                      divisions: 10,
                      label: '${(toolkit.volume * 100).round()}%',
                      semanticFormatterCallback: (v) =>
                          '${l10n.volumeLabel} ${(v * 100).round()}%',
                      onChanged: (v) => ToolkitSettingsRepository.instance
                          .update((s) => s.volume = v),
                      onChangeEnd: (_) => unawaited(
                        ToolkitFeedbackService.instance.preview(
                          toolkit.soundPack,
                          ToolkitEvent.finish,
                        ),
                      ),
                    ),
                  ),
                  SettingsTile(
                    icon: Icons.vibration,
                    title: l10n.vibration,
                    value: preferences.vibrationEnabled,
                    onChanged: preferences.setVibrationEnabled,
                  ),
                ],
              ),
              SettingsSection(
                title: l10n.settingsSectionNotifications,
                children: [
                  SettingsTile(
                    icon: Icons.notifications_outlined,
                    title: l10n.notificationsSetting,
                    subtitle: l10n.notificationsSettingSubtitle,
                    value: preferences.notificationsEnabled,
                    onChanged: _setNotifications,
                  ),
                  if (showExact)
                    SettingsTile(
                      icon: _exactAllowed!
                          ? Icons.alarm_on_outlined
                          : Icons.alarm_off_outlined,
                      title: l10n.exactAlarmsSetting,
                      subtitle: _exactAllowed!
                          ? l10n.exactAlarmsOn
                          : l10n.exactAlarmsOff,
                      onTap: _exactAllowed!
                          ? null
                          : NotificationService.instance.requestExactAlarms,
                    ),
                  SettingsTile(
                    icon: Icons.alarm_outlined,
                    title: l10n.remindersSetting,
                    value: preferences.remindersEnabled,
                    onChanged: _setReminders,
                  ),
                  if (preferences.remindersEnabled)
                    SettingsTile(
                      icon: Icons.schedule_outlined,
                      title: l10n.reminderTimeSetting,
                      subtitle: _formatMinuteOfDay(
                        context,
                        preferences.reminderMinuteOfDay,
                      ),
                      onTap: () => _chooseReminderTime(context),
                    ),
                ],
              ),
              SettingsSection(
                title: l10n.settingsSectionAppearance,
                children: [
                  SettingsTile(
                    icon: Icons.palette_outlined,
                    title: l10n.themes,
                    subtitle: themeChoiceLabel(theme, l10n),
                    onTap: () => push(const ThemesScreen()),
                  ),
                  SettingsTile(
                    icon: Icons.language,
                    title: l10n.language,
                    subtitle: _languageLabel(context, preferences.language),
                    onTap: () => _chooseLanguage(context),
                  ),
                ],
              ),
              SettingsSection(
                title: l10n.settingsSectionAbout,
                children: [
                  SettingsTile(
                    icon: Icons.privacy_tip_outlined,
                    title: l10n.privacyPolicy,
                    subtitle: l10n.localDataOnly,
                    onTap: () => push(const PrivacyPolicyScreen()),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    ),
  );
}
