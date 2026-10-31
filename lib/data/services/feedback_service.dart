import '../models/completion_sound.dart';
import '../repositories/app_preferences_repository.dart';
import '../repositories/billing_repository.dart';

/// The finish sound chosen in Settings. Playback itself goes through
/// ToolkitFeedbackService, the one sound path of the app.
abstract final class FeedbackService {
  /// The sound actually allowed to play: a VIP sound falls back to the
  /// default if the entitlement was revoked, same as VIP themes do.
  static CompletionSound effectiveSound() {
    final sound = AppPreferencesRepository.instance.completionSound;
    if (sound.isVip && !BillingRepository.instance.hasVip) {
      return CompletionSound.bloom;
    }
    return sound;
  }
}
