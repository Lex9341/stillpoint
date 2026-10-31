import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AddTagResult { added, duplicate, invalid, limitReached }

/// Session labels ("Work", "Study", ...). Built-in tags are stored as `@id`
/// keys so they follow the app language; user tags are stored as typed.
class TagsRepository extends ChangeNotifier {
  TagsRepository({this.isVip = _noVip});

  static final instance = TagsRepository();
  static bool _noVip() => false;

  /// Wired to billing at startup; VIP removes the tag limit.
  bool Function() isVip;

  static const freeTagLimit = 5;
  static const maxTagLength = 24;
  static const builtInTags = ['@work', '@study', '@reading'];

  static const _tagsKey = 'session_tags';
  static const _selectedKey = 'selected_session_tag';

  SharedPreferences? _preferences;
  List<String> tags = List.of(builtInTags);

  /// Tag applied to the next session; null means "no tag".
  String? selected;

  static bool isBuiltIn(String tag) => tag.startsWith('@');

  bool get canAddMore => isVip() || tags.length < freeTagLimit;

  Future<void> initialize() async {
    final preferences = _preferences ??= await SharedPreferences.getInstance();
    tags = preferences.getStringList(_tagsKey) ?? List.of(builtInTags);
    final stored = preferences.getString(_selectedKey);
    selected = stored != null && tags.contains(stored) ? stored : null;
    notifyListeners();
  }

  Future<AddTagResult> add(String raw) async {
    final name = raw.trim();
    if (name.isEmpty || name.length > maxTagLength || isBuiltIn(name)) {
      return AddTagResult.invalid;
    }
    final lower = name.toLowerCase();
    if (tags.any((tag) => tag.toLowerCase() == lower)) {
      return AddTagResult.duplicate;
    }
    if (!canAddMore) return AddTagResult.limitReached;
    tags = [...tags, name];
    selected = name;
    notifyListeners();
    await _save();
    return AddTagResult.added;
  }

  Future<void> remove(String tag) async {
    if (!tags.contains(tag)) return;
    tags = tags.where((t) => t != tag).toList();
    if (selected == tag) selected = null;
    notifyListeners();
    await _save();
  }

  Future<void> select(String? tag) async {
    selected = tag != null && tags.contains(tag) ? tag : null;
    notifyListeners();
    final preferences = _preferences;
    if (preferences == null) return;
    if (selected == null) {
      await preferences.remove(_selectedKey);
    } else {
      await preferences.setString(_selectedKey, selected!);
    }
  }

  Future<void> _save() async {
    final preferences = _preferences;
    if (preferences == null) return;
    await preferences.setStringList(_tagsKey, tags);
    if (selected == null) {
      await preferences.remove(_selectedKey);
    } else {
      await preferences.setString(_selectedKey, selected!);
    }
  }
}
