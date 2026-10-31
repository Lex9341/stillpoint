import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

import '../models/completion_sound.dart';
import '../repositories/app_preferences_repository.dart';
import '../repositories/billing_repository.dart';
import '../repositories/toolkit_settings_repository.dart';
import 'feedback_service.dart';

/// Sounds and haptics of the timer toolkit, per [ToolkitEvent] and
/// [SoundPack]. Plays through the notification audio stream, so the
/// phone's silent / Do Not Disturb mode and its volume are respected
/// rather than bypassed. Every failure is swallowed: feedback must never
/// break a timer.
class ToolkitFeedbackService {
  ToolkitFeedbackService._();
  static final instance = ToolkitFeedbackService._();

  /// Test hook: receives the asset that would play.
  void Function(String asset)? playOverride;

  static bool isVipPack(SoundPack pack) =>
      pack == SoundPack.soft || pack == SoundPack.sport;

  /// The pack actually allowed: a VIP pack falls back to minimal when the
  /// entitlement is gone, like VIP themes and sounds do.
  static SoundPack effectivePack(SoundPack pack) =>
      isVipPack(pack) && !BillingRepository.instance.hasVip
      ? SoundPack.minimal
      : pack;

  /// The asset for [event]; null means silence. The finish of every timer
  /// - toolkit, Home and Focus alike - plays the one finish sound chosen in
  /// Settings; the pack only shapes the cues in between.
  static String? assetFor(SoundPack pack, ToolkitEvent event) {
    if (event == ToolkitEvent.finish) {
      return FeedbackService.effectiveSound().assetPath;
    }
    return switch ((effectivePack(pack), event)) {
      (SoundPack.signal, ToolkitEvent.start) => 'audio/sig_start.wav',
      (SoundPack.signal, ToolkitEvent.workStart) => 'audio/sig_work.wav',
      (SoundPack.signal, ToolkitEvent.restStart) => 'audio/sig_rest.wav',
      (SoundPack.signal, ToolkitEvent.warning) => 'audio/sig_warning.wav',
      (SoundPack.signal, _) => 'audio/sig_tick.wav',
      (_, ToolkitEvent.lastSeconds) => 'audio/tick.wav',
      (SoundPack.minimal, ToolkitEvent.restStart) => 'audio/calm_chime.wav',
      (SoundPack.minimal, _) => 'audio/digital_ping.wav',
      (SoundPack.digital, ToolkitEvent.start) => 'audio/beep_start.wav',
      (SoundPack.digital, _) => 'audio/digital_ping.wav',
      (SoundPack.soft, ToolkitEvent.restStart) => 'audio/singing_bowl.wav',
      (SoundPack.soft, _) => 'audio/calm_chime.wav',
      (SoundPack.sport, ToolkitEvent.workStart) => 'audio/chirp_up.wav',
      (SoundPack.sport, ToolkitEvent.restStart) => 'audio/chirp_down.wav',
      (SoundPack.sport, ToolkitEvent.start) => 'audio/beep_start.wav',
      (SoundPack.sport, _) => 'audio/wood_block.wav',
    };
  }

  /// Vibration is one switch for the whole app (Settings), refined per event
  /// in the timer settings.
  static bool vibrates(ToolkitEvent event) =>
      AppPreferencesRepository.instance.vibrationEnabled &&
      (ToolkitSettingsRepository.instance.settings.vibrations[event] ?? true);

  static final _audioContext = AudioContextConfig(
    respectSilence: true,
    focus: AudioContextConfigFocus.duckOthers,
  ).build();

  Future<void> play(ToolkitEvent event, {SoundPack? pack}) async {
    final settings = ToolkitSettingsRepository.instance.settings;
    final asset = assetFor(pack ?? settings.soundPack, event);
    if (asset != null && (settings.sounds[event] ?? true)) {
      await _playAsset(asset, settings.volume);
    }
    if (vibrates(event)) await haptic(event);
  }

  /// Preview in settings: always audible regardless of the event toggle.
  /// Returns false when there is nothing to play (silent / volume 0).
  Future<bool> preview(SoundPack pack, ToolkitEvent event) async {
    final asset = assetFor(pack, event);
    final volume = ToolkitSettingsRepository.instance.settings.volume;
    if (asset == null || volume <= 0) return false;
    await _playAsset(asset, volume);
    return true;
  }

  /// Plays one finish sound (the settings picker).
  Future<void> previewFinish(CompletionSound sound) async {
    final asset = sound.assetPath;
    if (asset == null) return;
    await _playAsset(asset, ToolkitSettingsRepository.instance.settings.volume);
  }

  Future<void> haptic(ToolkitEvent event) async {
    try {
      switch (event) {
        case ToolkitEvent.lastSeconds:
          await HapticFeedback.selectionClick();
        case ToolkitEvent.start:
          await HapticFeedback.lightImpact();
        case ToolkitEvent.warning:
          await HapticFeedback.mediumImpact();
        case ToolkitEvent.workStart:
        case ToolkitEvent.restStart:
          await HapticFeedback.heavyImpact();
        case ToolkitEvent.finish:
          await HapticFeedback.vibrate();
      }
    } on Object {
      // No vibrator, or haptics disabled by the system.
    }
  }

  Future<void> _playAsset(String asset, double volume) async {
    if (volume <= 0) return;
    final override = playOverride;
    if (override != null) {
      override(asset);
      return;
    }
    AudioPlayer? player;
    try {
      player = AudioPlayer();
      await player.setAudioContext(_audioContext);
      await player.setPlayerMode(PlayerMode.lowLatency);
      await player.setVolume(volume);
      await player.play(AssetSource(asset));
      final p = player;
      unawaited(
        p.onPlayerComplete.first
            .timeout(const Duration(seconds: 5))
            .whenComplete(p.dispose)
            .catchError((Object _) {}),
      );
    } on Object {
      await player?.dispose();
    }
  }
}
