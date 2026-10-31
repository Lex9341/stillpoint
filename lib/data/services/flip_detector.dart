import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Turns raw accelerometer Z readings into debounced face-down / face-up
/// changes. Gravity reads about +9.8 m/s² on Z with the screen up and about
/// -9.8 with the screen down; the gap between the two thresholds plus a hold
/// time keeps a bump on the desk or a tilted grip from flapping the state.
class FlipStateMachine {
  FlipStateMachine({
    this.downThreshold = -7.0,
    this.upThreshold = -3.0,
    this.downHold = const Duration(milliseconds: 400),
    this.upHold = const Duration(milliseconds: 300),
  });

  final double downThreshold;
  final double upThreshold;
  final Duration downHold;
  final Duration upHold;

  bool isFaceDown = false;
  DateTime? _candidateSince;

  /// Feeds one reading; returns the new state when it changes, else null.
  bool? add(double z, DateTime at) {
    final wantsDown = !isFaceDown && z < downThreshold;
    final wantsUp = isFaceDown && z > upThreshold;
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
class FlipDetector {
  FlipDetector._();
  static final instance = FlipDetector._();

  /// Tests inject a controllable stream here.
  @visibleForTesting
  Stream<bool>? debugStream;

  bool get isSupported =>
      debugStream != null ||
      (!kIsWeb &&
          (defaultTargetPlatform == TargetPlatform.android ||
              defaultTargetPlatform == TargetPlatform.iOS));

  /// Emits true when the phone settles face down, false when picked back up.
  Stream<bool> faceDownChanges() {
    final injected = debugStream;
    if (injected != null) return injected;
    final machine = FlipStateMachine();
    return accelerometerEventStream(samplingPeriod: SensorInterval.uiInterval)
        .map((event) => machine.add(event.z, DateTime.now()))
        .where((change) => change != null)
        .cast<bool>()
        // A device without an accelerometer just never reports a flip.
        .handleError((Object _) {});
  }
}
