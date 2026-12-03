import '../../l10n/generated/app_localizations.dart';

/// Background sound played during focus (VIP). Loops seamlessly; stops on
/// breaks, pauses and when the session ends.
enum AmbientSound {
  off('off', null),
  rain('rain', 'audio/ambient/rain.ogg'),
  waves('waves', 'audio/ambient/waves.ogg'),
  fireplace('fireplace', 'audio/ambient/fireplace.ogg'),
  brownNoise('brownNoise', 'audio/ambient/brown_noise.ogg'),
  pinkNoise('pinkNoise', 'audio/ambient/pink_noise.ogg');

  const AmbientSound(this.storageValue, this.assetPath);

  final String storageValue;
  final String? assetPath;

  String label(AppLocalizations l10n) => switch (this) {
    AmbientSound.off => l10n.ambientOff,
    AmbientSound.rain => l10n.ambientRain,
    AmbientSound.waves => l10n.ambientWaves,
    AmbientSound.fireplace => l10n.ambientFireplace,
    AmbientSound.brownNoise => l10n.ambientBrownNoise,
    AmbientSound.pinkNoise => l10n.ambientPinkNoise,
  };

  static AmbientSound fromStorageValue(String? value) => AmbientSound.values
      .firstWhere((s) => s.storageValue == value, orElse: () => off);
}
