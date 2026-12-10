import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Turns accelerometer readings into debounced face-down / face-up changes.
///
/// It looks at the share of gravity on the screen axis (z / |a|): about +1
/// with the screen up, -1 with it down. Using the share instead of raw z
/// keeps a phone on a slanted desk or a soft sofa reading as face down, and
/// readings far from 1 g (the phone is being moved) are skipped. The gap
/// between the two thresholds plus a hold time keeps a bump on the desk or a
/// tilted grip from flapping the state. Mirrors FlipStateMachine in
/// android/.../FlipService.kt, which does the same in the background.
class FlipStateMachine {
  FlipStateMachine({
    this.downRatio = -0.75,
    this.upRatio = -0.35,
    this.downHold = const Duration(milliseconds: 400),
    this.upHold = const Duration(milliseconds: 300),
  });

  final double downRatio;
  final double upRatio;
  final Duration downHold;
  final Duration upHold;

  bool isFaceDown = false;
  DateTime? _candidateSince;

  /// Feeds one reading; returns the new state when it changes, else null.
  /// [g] is the length of the whole acceleration vector.
  bool? add(double z, DateTime at, {double g = 9.81}) {
    if (g < 4 || g > 16) return null; // in motion: not a resting reading
    final ratio = z / g;
    final wantsDown = !isFaceDown && ratio < downRatio;
    final wantsUp = isFaceDown && ratio > upRatio;
    if (!wantsDown && !wantsUp) {
      _candidateSince = null;
      return null;
    }
    final since = _candidateSince ??= at;
    if (at.difference(since) < (wantsDown ? downHold : upHold)) return null;
    _candidateSince = null;
    isFaceDown = wantsDown;
    return isFaceDown;
  }
}

/// Face-down/face-up events for flip mode. Only phones and tablets have the
/// sensor; elsewhere [isSupported] is false and flip mode is not offered.
///
/// On Android the sensor is read by a native foreground service
/// (FlipService), so flip mode keeps working with the screen off and the
/// screen no longer has to stay lit. On iOS readings come from sensors_plus
/// and stop with the screen, so the screen is kept on there.
class FlipDetector {
  FlipDetector._();
  static final instance = FlipDetector._();

  static const _events = EventChannel('stillpoint/flip_events');
  static const _service = MethodChannel('stillpoint/flip_service');

  /// Tests inject a controllable stream here.
  @visibleForTesting
  Stream<bool>? debugStream;

  /// Tests: pretend the native background service is (not) available.
  @visibleForTesting
  bool? debugWorksInBackground;

  bool get isSupported =>
      debugStream != null ||
      (!kIsWeb &&
          (defaultTargetPlatform == TargetPlatform.android ||
              defaultTargetPlatform == TargetPlatform.iOS));

  /// Whether face-down detection survives the screen turning off.
  bool get worksInBackground =>
      debugWorksInBackground ??
      (debugStream == null &&
          !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.android);

  /// Emits true when the phone settles face down, false when picked back up.
  /// On Android this starts the background service with a notification
  /// showing [title] / [body]; cancelling the subscription stops it.
  Stream<bool> faceDownChanges({String title = '', String body = ''}) {
    final injected = debugStream;
    if (injected != null) return injected;
    if (worksInBackground) return _nativeChanges(title, body);
    final machine = FlipStateMachine();
    return accelerometerEventStream(samplingPeriod: SensorInterval.uiInterval)
        .map(
          (e) => machine.add(
            e.z,
            DateTime.now(),
            g: math.sqrt(e.x * e.x + e.y * e.y + e.z * e.z),
          ),
        )
        .where((change) => change != null)
        .cast<bool>()
        // A device without an accelerometer just never reports a flip.
        .handleError((Object _) {});
  }

  /// Foreground-only readings for the flip tour's sensor test: no
  /// background service and no notification.
  Stream<bool> previewChanges() {
    final injected = debugStream;
    if (injected != null) return injected;
    final machine = FlipStateMachine();
    return accelerometerEventStream(samplingPeriod: SensorInterval.uiInterval)
        .map(
          (e) => machine.add(
            e.z,
            DateTime.now(),
            g: math.sqrt(e.x * e.x + e.y * e.y + e.z * e.z),
          ),
        )
        .where((change) => change != null)
        .cast<bool>()
        .handleError((Object _) {});
  }

  /// Whether the accelerometer answers at all within [wait]. A phone in a
  /// folio case or without the sensor gets an honest message and a manual
  /// start instead of a flip prompt that never reacts.
  Future<bool> sensorAnswers({
    Duration wait = const Duration(seconds: 2),
  }) async {
    if (debugStream != null) return debugSensorAnswers ?? true;
    if (!isSupported) return false;
    try {
      await accelerometerEventStream(samplingPeriod: SensorInterval.uiInterval)
          .first
          .timeout(wait);
      return true;
    } on Object {
      return false;
    }
  }

  /// Tests: what [sensorAnswers] reports with an injected stream.
  @visibleForTesting
  bool? debugSensorAnswers;

  Stream<bool> _nativeChanges(String title, String body) {
    late StreamController<bool> controller;
    StreamSubscription<dynamic>? events;
    controller = StreamController<bool>(
      onListen: () {
        unawaited(_call('start', title, body));
        events = _events.receiveBroadcastStream().listen((event) {
          if (event is bool) controller.add(event);
        }, onError: (Object _) {});
      },
      onCancel: () async {
        await events?.cancel();
        await _call('stop');
      },
    );
    return controller.stream;
  }

  /// Updates the ongoing flip-mode notification (Android only).
  Future<void> showStatus(String title, String body) =>
      _call('status', title, body);

  /// Shows a heads-up alert, e.g. the strict-mode countdown, or clears it
  /// when [title] is null (Android only).
  Future<void> showAlert(String? title, [String? body]) =>
      _call('alert', title, body);

  Future<void> _call(String method, [String? title, String? body]) async {
    if (!worksInBackground || debugStream != null) return;
    try {
      await _service.invokeMethod<void>(method, {'title': title, 'body': body});
    } on Object {
      // No service (old build, other platform): flip mode still works in
      // the foreground.
    }
  }
}
