import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/repositories/activity_repository.dart';
import 'data/repositories/app_preferences_repository.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/billing_repository.dart';
import 'data/repositories/program_library_repository.dart';
import 'data/repositories/quick_presets_repository.dart';
import 'data/repositories/session_repository.dart';
import 'data/repositories/sync_repository.dart';
import 'data/repositories/tags_repository.dart';
import 'data/repositories/toolkit_settings_repository.dart';
import 'data/services/ambient_sound_service.dart';
import 'data/services/home_widget_service.dart';
import 'data/services/notification_service.dart';
import 'data/services/reminder_service.dart';
import 'features/timers/timer_hub_wiring.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreferencesRepository.instance.initialize();
  await QuickPresetsRepository.instance.initialize();
  await TagsRepository.instance.initialize();
  TagsRepository.instance.isVip = () => BillingRepository.instance.hasVip;
  SessionRepository.instance.streakFreezes = () =>
      BillingRepository.instance.hasVip;
  await AuthRepository.instance.initialize();
  // Timer toolkit: settings and history before the hub, which may record
  // timers that finished while the app was closed.
  await ToolkitSettingsRepository.instance.initialize();
  await ActivityRepository.instance.initialize();
  await ProgramLibraryRepository.instance.initialize();
  await wireTimerHub();
  AmbientSoundService.instance.wire();
  _wireSessionSync();
  _wireEngagement();
  // Catch up anything that couldn't be pushed while the user was offline or
  // signed in on another device: pending deletes first, then a full
  // upload+pull merge. Runs again, the same way, on the next login.
  if (AuthRepository.instance.isSignedIn) {
    unawaited(SyncRepository.instance.syncAfterSignIn());
  }
  unawaited(BillingRepository.instance.initialize());
  runApp(const StillpointApp());
}

/// Keeps the daily reminder and the home-screen widget in step with the data:
/// any session or settings change reschedules/refreshes both, coalesced so a
/// burst of changes (e.g. a sync pulling many sessions) costs one refresh.
void _wireEngagement() {
  var pending = false;
  void refresh() {
    if (pending) return;
    pending = true;
    scheduleMicrotask(() async {
      pending = false;
      await ReminderService.instance.reschedule();
      await HomeWidgetService.instance.update();
    });
  }

  SessionRepository.instance.addListener(refresh);
  AppPreferencesRepository.instance.addListener(refresh);
  unawaited(NotificationService.instance.initialize().then((_) => refresh()));
}

/// Local saves/deletes always happen first and never wait on the network;
/// this only mirrors them to the backend, best-effort, when signed in.
void _wireSessionSync() {
  final sessions = SessionRepository.instance;
  final sync = SyncRepository.instance;
  sessions.onTimerSessionSaved = sync.pushTimerSession;
  sessions.onFocusSessionSaved = sync.pushFocusSession;
  sessions.onSessionDeleted = sync.pushDeletedSession;
}
