import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every language must translate every message with the same placeholders,
/// otherwise users of that language silently see English (or a broken
/// placeholder) on new screens.
void main() {
  final dir = Directory('lib/l10n');
  Map<String, dynamic> read(String path) =>
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

  final template = read('lib/l10n/app_en.arb');
  final keys = template.keys.where((k) => !k.startsWith('@')).toSet();
  final placeholderPattern = RegExp(r'\{([A-Za-z_]\w*)[,}]');

  Set<String> placeholdersOf(String key) {
    final meta = template['@$key'] as Map<String, dynamic>?;
    final placeholders = meta?['placeholders'] as Map<String, dynamic>?;
    return placeholders?.keys.toSet() ?? {};
  }

  final files = dir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.arb') && !f.path.endsWith('app_en.arb'))
      .toList();

  test('there are translations to check', () => expect(files, isNotEmpty));

  for (final file in files) {
    test('${file.uri.pathSegments.last} matches the English template', () {
      final translation = read(file.path);
      final translated = translation.keys.where((k) => !k.startsWith('@'));
      expect(translated.toSet(), keys);
      for (final key in keys) {
        final value = translation[key] as String;
        expect(
          placeholderPattern.allMatches(value).map((m) => m.group(1)).toSet(),
          placeholdersOf(key),
          reason: key,
        );
      }
    });
  }
}
