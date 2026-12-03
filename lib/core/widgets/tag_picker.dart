import 'package:material_ui/material_ui.dart';

import '../../data/repositories/tags_repository.dart';
import '../l10n/l10n.dart';
import '../utils/tag_labels.dart';

/// Chip row to pick the label for the next session, add a label, or remove
/// one with a long press.
class TagPicker extends StatelessWidget {
  const TagPicker({super.key});

  Future<void> _add(BuildContext context) async {
    final l10n = context.l10n;
    final repository = TagsRepository.instance;
    if (!repository.canAddMore) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.tagLimitReached(TagsRepository.freeTagLimit)),
        ),
      );
      return;
    }
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.addTag),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: TagsRepository.maxTagLength,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(hintText: l10n.tagNameHint),
          onSubmitted: (value) => Navigator.pop(context, value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(l10n.set),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name == null || !context.mounted) return;
    final result = await repository.add(name);
    if (!context.mounted) return;
    final message = switch (result) {
      AddTagResult.added => null,
      AddTagResult.duplicate => l10n.tagDuplicate,
      AddTagResult.invalid => l10n.tagInvalid,
      AddTagResult.limitReached => l10n.tagLimitReached(
        TagsRepository.freeTagLimit,
      ),
    };
    if (message != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _remove(BuildContext context, String tag) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.removeTagTitle(tagLabel(tag, l10n))),
        content: Text(l10n.removeTagMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.removeAction),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await TagsRepository.instance.remove(tag);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: TagsRepository.instance,
    builder: (context, _) {
      final repository = TagsRepository.instance;
      final l10n = context.l10n;
      return Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: [
          ChoiceChip(
            label: Text(l10n.tagNone),
            selected: repository.selected == null,
            onSelected: (_) => repository.select(null),
          ),
          for (final tag in repository.tags)
            GestureDetector(
              onLongPress: () => _remove(context, tag),
              child: ChoiceChip(
                label: Text(tagLabel(tag, l10n)),
                selected: repository.selected == tag,
                onSelected: (_) => repository.select(tag),
              ),
            ),
          ActionChip(
            avatar: const Icon(Icons.add, size: 18),
            label: Text(l10n.addTag),
            onPressed: () => _add(context),
          ),
        ],
      );
    },
  );
}
