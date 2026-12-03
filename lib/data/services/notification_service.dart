import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// Localized texts for session notifications. Built by the screen that owns
/// the session (it has a [BuildContext] for l10n), so this service stays free
/// of UI dependencies.
class SessionAlertStrings {
  const SessionAlertStrings({
    required this.runningTitle,
    required this.runningBody,
    required this.breakStartedTitle,
    required this.breakStartedBody,
    required this.focusStartedTitle,
    required this.focusStartedBody,
    required this.finishedTitle,
    required this.finishedBody,
  });

  final String runningTitle;
  final String runningBody;
  final String Function(int cycle) breakStartedTitle;
  final String breakStartedBody;
  final String Function(int cycle) focusStartedTitle;
  final String focusStartedBody;
  final String finishedTitle;
  final String finishedBody;
}

/// Local notifications: a live countdown + phase/finish alerts for a session
/// while the app is in background, and the daily focus reminder.
///
/// Every call is best-effort - notifications are optional and must never
/// break a running timer, so plugin failures (unsupported platform, tests,
/// denied permissions) are swallowed.
class NotificationService {
  NotificationService._();
  static final instance = NotificationService._();

  static const _progressChannel = AndroidNotificationChannel(
    'session_progress',
    'Session in progress',
    description: 'Live countdown while a focus session runs in background',
    importance: Importance.low,
    playSound: false,
    enableVibration: false,
    showBadge: false,
  );
  static const _alertChannel = AndroidNotificationChannel(
    'session_alerts',
    'Session alerts',
    description: 'Break, back-to-focus and session-complete alerts',
    importance: Importance.high,
  );
  static const _reminderChannel = AndroidNotificationChannel(
    'daily_reminder',
    'Daily reminder',
    description: 'A daily nudge to keep your focus streak',
    importance: Importance.defaultImportance,
  );

  static const _progressId = 1;
  static const _firstAlertId = 10;
  static const _maxAlerts = 40;
  static const _reminderId = 100;

  /// Toolkit timers (see TimerHub): ids [_toolkitFirstId] up to
  /// [_toolkitFirstId] + [toolkitSlots] * [toolkitIdsPerSlot], one slot per
  /// running timer - an ongoing countdown plus its stage/finish alerts.
  static const _toolkitFirstId = 200;
  static const toolkitSlots = 10;
  static const toolkitIdsPerSlot = 30;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  /// Taps on notification action buttons (pause / resume / stop) while the
  /// app runs. A tap that launched the app is in [launchResponse].
  final _responses = StreamController<NotificationResponse>.broadcast();
  Stream<NotificationResponse> get responses => _responses.stream;

  bool get _supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  AndroidFlutterLocalNotificationsPlugin? get _android {
    try {
      return _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
    } on Object {
      // No platform implementation registered (tests, unsupported platform).
      return null;
    }
  }

  Future<void> initialize() async {
    if (_initialized || !_supported) return;
    try {
      const darwin = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@drawable/ic_stat_stillpoint'),
          iOS: darwin,
          macOS: darwin,
        ),
        onDidReceiveNotificationResponse: _responses.add,
      );
      final android = _android;
      if (android != null) {
        await android.createNotificationChannel(_progressChannel);
        await android.createNotificationChannel(_alertChannel);
        await android.createNotificationChannel(_reminderChannel);
      }
      _initialized = true;
    } on Object {
      // Leave uninitialized; every other call becomes a no-op.
    }
  }

  /// Asks for the Android 13+ / Apple notification permission. Returns
  /// whether notifications are allowed (true on older Android).
  Future<bool> requestPermission() async {
    await initialize();
    if (!_initialized) return false;
    try {
      final android = _android;
      if (android != null) {
        return await android.requestNotificationsPermission() ?? false;
      }
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (ios != null) {
        return await ios.requestPermissions(alert: true, sound: true) ?? false;
      }
      final macos = _plugin
          .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >();
      return await macos?.requestPermissions(alert: true, sound: true) ?? false;
    } on Object {
      return false;
    }
  }

  /// Whether alerts can fire at the exact second (Android 12+ "Alarms &
  /// reminders"). Without it Android may delay them by several minutes in
  /// battery saving (Doze), which is why the app offers to enable it.
  Future<bool> canScheduleExact() async {
    await initialize();
    if (!_initialized) return true;
    final android = _android;
    if (android == null) return true;
    try {
      return await android.canScheduleExactNotifications() ?? true;
    } on Object {
      return true;
    }
  }

  /// Opens the system "Alarms & reminders" page for this app.
  Future<void> requestExactAlarms() async {
    await initialize();
    try {
      await _android?.requestExactAlarmsPermission();
    } on Object {
      // Older Android versions grant this implicitly.
    }
  }

  Future<AndroidScheduleMode> _scheduleMode() async => await canScheduleExact()
      ? AndroidScheduleMode.exactAllowWhileIdle
      : AndroidScheduleMode.inexactAllowWhileIdle;

  /// Removes notifications the pre-1.3.1 Home / Focus screens may have left
  /// scheduled (the plugin re-registers alarms after an app update). Those
  /// sessions now run in the shared timer engine and its notifications.
  Future<void> cancelLegacySessionAlerts() async {
    await initialize();
    if (!_initialized) return;
    try {
      await _plugin.cancel(id: _progressId);
      for (var i = 0; i < _maxAlerts; i++) {
        await _plugin.cancel(id: _firstAlertId + i);
      }
    } on Object {
      // Nothing scheduled, or the platform doesn't support cancelling.
    }
  }

  /// The notification action that launched the app, if any.
  Future<NotificationResponse?> launchResponse() async {
    await initialize();
    if (!_initialized) return null;
    try {
      final details = await _plugin.getNotificationAppLaunchDetails();
      return details?.didNotificationLaunchApp ?? false
          ? details!.notificationResponse
          : null;
    } on Object {
      return null;
    }
  }

  /// A live countdown (or count-up when [until] is null) for one toolkit
  /// timer, drawn by the system so it stays right while the app is frozen,
  /// with action buttons whose ids come back through [responses] together
  /// with [payload].
  Future<void> showToolkitOngoing({
    required int slot,
    required String title,
    required String body,
    required String payload,
    required List<(String id, String label)> actions,
    DateTime? until,
    DateTime? countingUpFrom,
  }) async {
    await initialize();
    if (!_initialized || slot >= toolkitSlots) return;
    final now = DateTime.now();
    try {
      await _plugin.show(
        id: _toolkitFirstId + slot * toolkitIdsPerSlot,
        title: title,
        body: body,
        payload: payload,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _progressChannel.id,
            _progressChannel.name,
            channelDescription: _progressChannel.description,
            importance: Importance.low,
            priority: Priority.low,
            ongoing: true,
            autoCancel: false,
            onlyAlertOnce: true,
            silent: true,
            category: AndroidNotificationCategory.stopwatch,
            visibility: NotificationVisibility.public,
            usesChronometer: true,
            chronometerCountDown: until != null,
            when: (until ?? countingUpFrom ?? now).millisecondsSinceEpoch,
            timeoutAfter: until?.difference(now).inMilliseconds,
            actions: [
              for (final (id, label) in actions)
                AndroidNotificationAction(id, label, showsUserInterface: true),
            ],
          ),
          iOS: const DarwinNotificationDetails(presentSound: false),
          macOS: const DarwinNotificationDetails(presentSound: false),
        ),
      );
    } on Object {
      // Best-effort.
    }
  }

  /// Schedules alert [index] (0-based) of toolkit timer [slot].
  Future<void> scheduleToolkitAlert({
    required int slot,
    required int index,
    required DateTime at,
    required String title,
    required String body,
    required String payload,
    required bool vibrate,
    DateTime? nextBoundaryAt,
  }) async {
    await initialize();
    if (!_initialized ||
        slot >= toolkitSlots ||
        index >= toolkitIdsPerSlot - 1 ||
        !at.isAfter(DateTime.now())) {
      return;
    }
    try {
      await _plugin.zonedSchedule(
        id: _toolkitFirstId + slot * toolkitIdsPerSlot + 1 + index,
        title: title,
        body: body,
        payload: payload,
        scheduledDate: tz.TZDateTime.from(at, tz.UTC),
        notificationDetails: _alertDetails(
          at: at,
          nextBoundaryAt: nextBoundaryAt,
          vibrate: vibrate,
        ),
        androidScheduleMode: await _scheduleMode(),
      );
    } on Object {
      // Best-effort.
    }
  }

  /// Removes every toolkit notification, shown or pending - also ones left
  /// over by a previous process.
  Future<void> cancelToolkit() async {
    await initialize();
    if (!_initialized) return;
    try {
      const last = _toolkitFirstId + toolkitSlots * toolkitIdsPerSlot;
      for (var id = _toolkitFirstId; id < last; id++) {
        await _plugin.cancel(id: id);
      }
    } on Object {
      // Best-effort.
    }
  }

  /// Replaces any pending daily reminder with one at [at].
  Future<void> scheduleReminder({
    required DateTime at,
    required String title,
    required String body,
  }) async {
    await initialize();
    if (!_initialized) return;
    try {
      await _plugin.cancel(id: _reminderId);
      await _plugin.zonedSchedule(
        id: _reminderId,
        title: title,
        body: body,
        scheduledDate: tz.TZDateTime.from(at, tz.UTC),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _reminderChannel.id,
            _reminderChannel.name,
            channelDescription: _reminderChannel.description,
            category: AndroidNotificationCategory.reminder,
          ),
          iOS: const DarwinNotificationDetails(),
          macOS: const DarwinNotificationDetails(),
        ),
        // A reminder a few minutes late is fine - no exact alarm needed.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } on Object {
      // Best-effort.
    }
  }

  Future<void> cancelReminder() async {
    if (!_initialized) return;
    try {
      await _plugin.cancel(id: _reminderId);
    } on Object {
      // Best-effort.
    }
  }

  NotificationDetails _alertDetails({
    required DateTime at,
    required DateTime? nextBoundaryAt,
    required bool vibrate,
  }) {
    final next = nextBoundaryAt;
    final continues = next != null;
    return NotificationDetails(
      android: AndroidNotificationDetails(
        _alertChannel.id,
        _alertChannel.name,
        channelDescription: _alertChannel.description,
        importance: Importance.high,
        priority: Priority.high,
        enableVibration: vibrate,
        category: AndroidNotificationCategory.alarm,
        visibility: NotificationVisibility.public,
        // A break/focus alert keeps counting down to the next boundary and
        // removes itself when that boundary's alert arrives.
        ongoing: continues,
        autoCancel: !continues,
        usesChronometer: continues,
        chronometerCountDown: continues,
        when: next?.millisecondsSinceEpoch,
        timeoutAfter: next?.difference(at).inMilliseconds,
      ),
      iOS: const DarwinNotificationDetails(
        interruptionLevel: InterruptionLevel.timeSensitive,
      ),
      macOS: const DarwinNotificationDetails(),
    );
  }
}
