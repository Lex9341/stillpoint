import 'package:flip_focus/data/local/session_local_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('append adds a new entry once', () async {
    final storage = SessionLocalStorage();
    await storage.append('k', {'id': 'a', 'value': 1});

    final entries = await storage.read('k');

    expect(entries, hasLength(1));
    expect(entries.single['id'], 'a');
  });

  test(
    'appending the same id again replaces it instead of duplicating',
    () async {
      final storage = SessionLocalStorage();
      await storage.append('k', {'id': 'a', 'value': 1});
      await storage.append('k', {'id': 'b', 'value': 2});

      await storage.append('k', {'id': 'a', 'value': 99});

      final entries = await storage.read('k');
      expect(entries, hasLength(2));
      final byId = {for (final e in entries) e['id']: e['value']};
      expect(byId, {'a': 99, 'b': 2});
    },
  );

  test('remove deletes only the matching id', () async {
    final storage = SessionLocalStorage();
    await storage.append('k', {'id': 'a', 'value': 1});
    await storage.append('k', {'id': 'b', 'value': 2});

    await storage.remove('k', 'a');

    final entries = await storage.read('k');
    expect(entries, hasLength(1));
    expect(entries.single['id'], 'b');
  });
}
