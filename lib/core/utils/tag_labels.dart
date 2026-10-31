import '../../data/repositories/tags_repository.dart';
import '../../l10n/generated/app_localizations.dart';

/// Display name of a session tag: built-in `@id` tags follow the app
/// language, user tags are shown as typed.
String tagLabel(String tag, AppLocalizations l10n) {
  if (!TagsRepository.isBuiltIn(tag)) return tag;
  return switch (tag) {
    '@work' => l10n.tagWork,
    '@study' => l10n.tagStudy,
    '@reading' => l10n.tagReading,
    _ => tag.substring(1),
  };
}
