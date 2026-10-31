import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../repositories/app_preferences_repository.dart';

/// One place that decides whether the screen may sleep.
///
/// Screens showing a running timer [hold] the screen; it stays on while any
/// holder exists and the "Keep screen awake" setting is on. Flip mode holds
/// with `force`, because Android stops delivering accelerometer readings
/// once the screen turns off - that one ignores the setting.
class ScreenAwakeService {
  ScreenAwakeService._() {
    AppPreferencesRepository.instance.addListener(_apply);
  }
  static final instance = ScreenAwakeService._();

  final _holders = <Object, bool>{};
  bool? _enabled;

  /// Test hook: receives every change instead of the plugin.
  @visibleForTesting
  void Function(bool enabled)? override;

  bool get wanted =>
      _holders.values.any((force) => force) ||
      (_holders.isNotEmpty &&
          AppPreferencesRepository.instance.keepScreenAwakeEnabled);

  Future<void> hold(Object owner, {bool force = false}) async {
    _holders[owner] = force;
    await _apply();
  }

  Future<void> release(Object owner) async {
    if (_holders.remove(owner) == null) return;
    await _apply();
  }

  Future<void> _apply() async {
    final enable = wanted;
    if (enable == _enabled) return;
    _enabled = enable;
    final hook = override;
    if (hook != null) return hook(enable);
    try {
      await (enable ? WakelockPlus.enable() : WakelockPlus.disable());
    } on Object {
      // Wakelock support differs by platform; a failure must not stop a timer.
    }
  }
}

/// Holds the screen awake while [active] and this subtree is on screen
/// (hidden tabs disable their tickers, which counts as off screen).
class KeepScreenAwake extends StatefulWidget {
  const KeepScreenAwake({super.key, required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<KeepScreenAwake> createState() => _KeepScreenAwakeState();
}

class _KeepScreenAwakeState extends State<KeepScreenAwake> {
  final _service = ScreenAwakeService.instance;

  void _sync() {
    final visible = TickerMode.valuesOf(context).enabled;
    if (widget.active && visible) {
      unawaited(_service.hold(this));
    } else {
      unawaited(_service.release(this));
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(KeepScreenAwake old) {
    super.didUpdateWidget(old);
    _sync();
  }

  @override
  void dispose() {
    unawaited(_service.release(this));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
