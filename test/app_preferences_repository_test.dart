import 'package:stillpoint/data/repositories/app_preferences_repository.dart';
import 'package:stillpoint/data/models/completion_sound.dart';
import 'package:stillpoint/features/themes/controllers/theme_controller.dart';
import 'package:stillpoint/l10n/generated/app_localizations_en.dart';
import 'package:stillpoint/l10n/generated/app_localizations_ru.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('app preferences survive repository recreation', () async {
    final first = AppPreferencesRepository.instance;
    await first.initialize();
    await first.setTheme('cleanGrey');
    await first.setSoundEnabled(false);
    await first.setVibrationEnabled(false);
    await first.setKeepScreenAwakeEnabled(true);
    await first.setLanguage('ru');
    expect(ThemeController.instance.choice, AppThemeChoice.cleanGrey);

    final restored = AppPreferencesRepository();
    await restored.initialize();

    expect(restored.themeName, 'cleanGrey');
    expect(restored.soundEnabled, isFalse);
    expect(restored.completionSound, CompletionSound.silent);
    expect(restored.vibrationEnabled, isFalse);
    expect(restored.keepScreenAwakeEnabled, isTrue);
    expect(restored.language, 'ru');
  });

  test('default completion sound preference is Bloom', () async {
    final repository = AppPreferencesRepository();
    await repository.initialize();

    expect(repository.completionSound, CompletionSound.bloom);
    expect(repository.soundEnabled, isTrue);
  });

  test('selected completion sound is saved and restored', () async {
    final first = AppPreferencesRepository();
    await first.initialize();
    await first.setCompletionSound(CompletionSound.calmChime);

    final restored = AppPreferencesRepository();
    await restored.initialize();

    expect(restored.completionSound, CompletionSound.calmChime);
    expect(restored.soundEnabled, isTrue);
  });

  test('silent completion sound disables saved sound playback', () async {
    final first = AppPreferencesRepository();
    await first.initialize();
    await first.setCompletionSound(CompletionSound.silent);

    final restored = AppPreferencesRepository();
    await restored.initialize();

    expect(restored.completionSound, CompletionSound.silent);
    expect(restored.soundEnabled, isFalse);
  });

  test('completion sound names are localized, not hardcoded English', () {
    final en = AppLocalizationsEn();
    final ru = AppLocalizationsRu();

    expect(CompletionSound.softBell.label(en), 'Soft Bell');
    expect(CompletionSound.softBell.label(ru), 'Мягкий колокольчик');
    expect(CompletionSound.digitalPing.label(ru), 'Цифровой сигнал');
    expect(CompletionSound.calmChime.label(ru), 'Спокойный перезвон');
    expect(CompletionSound.silent.label(ru), 'Без звука');
  });
}
