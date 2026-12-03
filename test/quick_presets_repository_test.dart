import 'package:stillpoint/core/constants/app_constants.dart';
import 'package:stillpoint/data/repositories/quick_presets_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test(
    'defaults to AppConstants.quickMinutes when nothing persisted',
    () async {
      final repository = QuickPresetsRepository();
      await repository.initialize();

      expect(repository.presets, AppConstants.quickMinutes);
    },
  );

  test('addPreset persists and survives repository recreation', () async {
    final first = QuickPresetsRepository();
    await first.initialize();
    final added = await first.addPreset(45);

    expect(added, isTrue);
    expect(first.presets, contains(45));

    final restored = QuickPresetsRepository();
    await restored.initialize();

    expect(restored.presets, contains(45));
  });

  test('removePreset persists and survives repository recreation', () async {
    final first = QuickPresetsRepository();
    await first.initialize();
    final removed = await first.removePreset(AppConstants.quickMinutes.first);

    expect(removed, isTrue);
    expect(first.presets, isNot(contains(AppConstants.quickMinutes.first)));

    final restored = QuickPresetsRepository();
    await restored.initialize();

    expect(restored.presets, isNot(contains(AppConstants.quickMinutes.first)));
  });

  test('addPreset rejects out-of-range values', () async {
    final repository = QuickPresetsRepository();
    await repository.initialize();
    final before = List.of(repository.presets);

    expect(await repository.addPreset(0), isFalse);
    expect(await repository.addPreset(-5), isFalse);
    expect(await repository.addPreset(1441), isFalse);
    expect(repository.presets, before);
  });

  test('addPreset rejects duplicates', () async {
    final repository = QuickPresetsRepository();
    await repository.initialize();
    final existing = repository.presets.first;

    final added = await repository.addPreset(existing);

    expect(added, isFalse);
  });

  test('removePreset refuses to drop the last remaining preset', () async {
    final repository = QuickPresetsRepository();
    await repository.initialize();
    // Drain down to a single preset.
    for (final minutes in List.of(repository.presets.skip(1))) {
      await repository.removePreset(minutes);
    }
    expect(repository.presets, hasLength(1));
    final last = repository.presets.single;

    final removed = await repository.removePreset(last);

    expect(removed, isFalse);
    expect(repository.presets, [last]);
  });
}
