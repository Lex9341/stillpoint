import 'package:flip_focus/data/repositories/tags_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('starts with the built-in tags and nothing selected', () async {
    final repository = TagsRepository();
    await repository.initialize();
    expect(repository.tags, TagsRepository.builtInTags);
    expect(repository.selected, isNull);
  });

  test('adds, rejects duplicates/invalid names and persists', () async {
    final repository = TagsRepository();
    await repository.initialize();
    expect(await repository.add('  English  '), AddTagResult.added);
    expect(repository.selected, 'English');
    expect(await repository.add('english'), AddTagResult.duplicate);
    expect(await repository.add('   '), AddTagResult.invalid);
    expect(await repository.add('@work'), AddTagResult.invalid);
    expect(await repository.add('x' * 25), AddTagResult.invalid);

    final reloaded = TagsRepository();
    await reloaded.initialize();
    expect(reloaded.tags, [...TagsRepository.builtInTags, 'English']);
    expect(reloaded.selected, 'English');
  });

  test('free users are limited, VIP is not', () async {
    var vip = false;
    final repository = TagsRepository(isVip: () => vip);
    await repository.initialize();
    expect(await repository.add('A'), AddTagResult.added);
    expect(await repository.add('B'), AddTagResult.added);
    expect(repository.tags, hasLength(TagsRepository.freeTagLimit));
    expect(await repository.add('C'), AddTagResult.limitReached);
    vip = true;
    expect(await repository.add('C'), AddTagResult.added);
  });

  test('removing the selected tag clears the selection', () async {
    final repository = TagsRepository();
    await repository.initialize();
    await repository.select('@study');
    await repository.remove('@study');
    expect(repository.selected, isNull);
    expect(repository.tags, isNot(contains('@study')));
    await repository.select('@unknown');
    expect(repository.selected, isNull);
  });
}
