import '../../l10n/generated/app_localizations.dart';

enum CompletionSound {
  bloom('bloom', 'audio/bloom.wav'),
  softBell('softBell', 'audio/soft_bell.wav'),
  digitalPing('digitalPing', 'audio/digital_ping.wav'),
  calmChime('calmChime', 'audio/calm_chime.wav'),
  singingBowl('singingBowl', 'audio/singing_bowl.wav', isVip: true),
  woodBlock('woodBlock', 'audio/wood_block.wav', isVip: true),
  silent('silent', null);

  const CompletionSound(
    this.storageValue,
    this.assetPath, {
    this.isVip = false,
  });

  final String storageValue;
  final String? assetPath;

  /// Unlocked by the VIP purchase.
  final bool isVip;

  bool get isSilent => this == CompletionSound.silent;

  /// Display name, localized - previously a hardcoded English field, which
  /// meant the sound picker showed "Soft Bell"/"Digital Ping"/etc. even in
  /// the Russian locale.
  String label(AppLocalizations l10n) => switch (this) {
    CompletionSound.bloom => l10n.soundBloom,
    CompletionSound.softBell => l10n.soundSoftBell,
    CompletionSound.digitalPing => l10n.soundDigitalPing,
    CompletionSound.calmChime => l10n.soundCalmChime,
    CompletionSound.singingBowl => l10n.soundSingingBowl,
    CompletionSound.woodBlock => l10n.soundWoodBlock,
    CompletionSound.silent => l10n.soundSilent,
  };

  static CompletionSound fromStorageValue(String? value) =>
      CompletionSound.values.firstWhere(
        (sound) => sound.storageValue == value,
        orElse: () => CompletionSound.bloom,
      );
}
