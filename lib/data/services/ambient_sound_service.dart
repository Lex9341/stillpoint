import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../models/ambient_sound.dart';
import '../repositories/app_preferences_repository.dart';
import '../repositories/billing_repository.dart';

/// Plays the chosen [AmbientSound] while a focus stage is running (VIP).
///
/// It watches [TimerHub] itself and re-checks once a second while a run is
/// active, because the hub's own ticker stops in the background, where
/// work → break changes still have to silence the loop.
class AmbientSoundService {
  AmbientSoundService._();
  static final instance = AmbientSoundService._();

  AudioPlayer? _player;
  AmbientSound? _playing;
  Timer? _poll;
  bool _wired = false;

  /// Test hook: receives the sound that should play now (null = silence).
  @visibleForTesting
  void Function(AmbientSound? sound)? override;

  void wire() {
    if (_wired) return;
    _wired = true;
    TimerHub.instance.addListener(_sync);
    AppPreferencesRepository.instance.addListener(_sync);
    BillingRepository.instance.addListener(_sync);
    _sync();
  }

  @visibleForTesting
  void unwire() {
    TimerHub.instance.removeListener(_sync);
    AppPreferencesRepository.instance.removeListener(_sync);
    BillingRepository.instance.removeListener(_sync);
    _poll?.cancel();
    _poll = null;
    _wired = false;
    _playing = null;
  }

  /// The sound the user picked, if they may use it.
  static AmbientSound get chosen {
    final sound = AppPreferencesRepository.instance.ambientSound;
    return BillingRepository.instance.hasVip ? sound : AmbientSound.off;
  }

  /// Whether some run is in a focus (not break) stage right now.
  @visibleForTesting
  static bool focusRunning(TimerHub hub) => hub.runs.any((run) {
    if (run.status != RunStatus.running) return false;
    if (run is! ProgramRun) return true;
    final kind = run.position(hub.time).stage.stage.kind;
    return kind == StageKind.work || kind == StageKind.timer;
  });

  void _sync() {
    final hub = TimerHub.instance;
    final anyRunning = hub.runs.any((r) => r.status == RunStatus.running);
    if (anyRunning && _poll == null) {
      _poll = Timer.periodic(const Duration(seconds: 1), (_) => _sync());
    } else if (!anyRunning && _poll != null) {
      _poll!.cancel();
      _poll = null;
    }
    final want = focusRunning(hub) ? chosen : AmbientSound.off;
    final target = want == AmbientSound.off ? null : want;
    if (target == _playing) return;
    _playing = target;
    final hook = override;
    if (hook != null) return hook(target);
    unawaited(_apply(target));
  }

  Future<void> _apply(AmbientSound? sound) async {
    try {
      final player = _player ??= AudioPlayer()
        ..setReleaseMode(ReleaseMode.loop);
      await player.stop();
      final asset = sound?.assetPath;
      if (asset == null) return;
      await player.setAudioContext(
        AudioContextConfig(
          respectSilence: true,
          // Mix with the user's own music instead of stopping it.
          focus: AudioContextConfigFocus.mixWithOthers,
        ).build(),
      );
      await player.setVolume(AppPreferencesRepository.instance.ambientVolume);
      await player.play(AssetSource(asset));
    } on Object {
      // Audio support differs by platform; never let it break a session.
    }
  }

  /// Short preview from the picker, independent of any running session.
  Future<void> preview(AmbientSound sound) async {
    if (override != null) return;
    // A value _sync never targets: forces it to restore what should play.
    _playing = AmbientSound.off;
    await _apply(sound == AmbientSound.off ? null : sound);
    Future<void>.delayed(const Duration(seconds: 4), _sync);
  }
}
