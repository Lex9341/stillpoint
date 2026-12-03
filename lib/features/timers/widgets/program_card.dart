import '../../../core/theme/tokens.dart';
import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../screens/program_editor_screen.dart';
import '../services/toolkit_transfer.dart';
import '../timer_labels.dart';
import '../timer_launcher.dart';
import 'run_view.dart';

enum _Action { edit, duplicate, favorite, category, share, delete }

/// A program in a list: what it is, how long it takes, one-tap start and a
/// menu for everything else. Built-in templates can't be deleted; editing
/// one saves a copy.
class ProgramCard extends StatelessWidget {
  const ProgramCard({super.key, required this.program, this.builtIn = false});

  final TimerProgram program;
  final bool builtIn;

  Future<void> _onAction(BuildContext context, _Action action) async {
    final l10n = context.l10n;
    final library = ProgramLibraryRepository.instance;
    switch (action) {
      case _Action.edit:
        await Navigator.of(context).push<void>(
          MaterialPageRoute(
            builder: (_) => ProgramEditorScreen(
              program: builtIn
                  ? program.copyWith(id: library.newId())
                  : program,
            ),
          ),
        );
      case _Action.duplicate:
        await library.duplicate(program, l10n.copyName(program.name));
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.programSaved)));
        }
      case _Action.favorite:
        await library.toggleFavorite(program.id);
      case _Action.category:
        final category = await showDialog<ProgramCategory>(
          context: context,
          builder: (context) => SimpleDialog(
            title: Text(l10n.moveAction),
            children: [
              for (final c in ProgramCategory.values)
                SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, c),
                  child: Row(
                    children: [
                      Icon(categoryIcon(c)),
                      const SizedBox(width: Space.md),
                      Text(categoryLabel(c, l10n)),
                    ],
                  ),
                ),
            ],
          ),
        );
        if (category != null) {
          await library.save(program.copyWith(category: category));
        }
      case _Action.share:
        await SharePlus.instance.share(
          ShareParams(
            text: const JsonEncoder.withIndent(
              '  ',
            ).convert(ToolkitTransfer.programsDocument([program])),
            subject: program.name,
          ),
        );
      case _Action.delete:
        final ok = await confirmAction(
          context,
          title: l10n.deleteProgramTitle(program.name),
          message: l10n.deleteProgramMessage,
          confirm: l10n.delete,
        );
        if (ok) await library.delete(program.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final library = ProgramLibraryRepository.instance;
    final total = program.totalSeconds;
    final favorite = library.isFavorite(program.id);
    final details = [
      categoryLabel(program.category, l10n),
      total == null
          ? '${formatDurationShort(program.cycleSeconds, l10n)} · ${l10n.foreverLabel}'
          : formatDurationShort(total, l10n),
      if ((program.stageCount ?? 2) > 1)
        l10n.stagesCount(program.stagesPerCycle),
    ].join(' · ');
    return Card(
      margin: const EdgeInsets.only(bottom: Space.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.lg),
        onTap: () => _onAction(context, _Action.edit),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.lg,
            Space.md,
            Space.xs,
            Space.md,
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                foregroundColor: theme.colorScheme.onPrimaryContainer,
                child: Icon(programIcon(program.icon)),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            program.name,
                            style: theme.textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (favorite) ...[
                          const SizedBox(width: Space.xs),
                          Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: theme.colorScheme.primary,
                            semanticLabel: l10n.favoritesTitle,
                          ),
                        ],
                      ],
                    ),
                    Text(details, style: theme.textTheme.bodySmall),
                    if (program.description.isNotEmpty)
                      Text(
                        program.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium,
                      ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: l10n.start,
                onPressed: () => unawaited(
                  TimerLauncher.start(context, program, openScreen: true),
                ),
                icon: const Icon(Icons.play_arrow_rounded),
              ),
              PopupMenuButton<_Action>(
                onSelected: (action) => _onAction(context, action),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: _Action.edit,
                    child: Text(l10n.editAction),
                  ),
                  PopupMenuItem(
                    value: _Action.duplicate,
                    child: Text(l10n.duplicateAction),
                  ),
                  PopupMenuItem(
                    value: _Action.favorite,
                    child: Text(
                      favorite
                          ? l10n.removeFavoriteAction
                          : l10n.addFavoriteAction,
                    ),
                  ),
                  if (!builtIn)
                    PopupMenuItem(
                      value: _Action.category,
                      child: Text(l10n.moveAction),
                    ),
                  PopupMenuItem(
                    value: _Action.share,
                    child: Text(l10n.shareAction),
                  ),
                  if (!builtIn)
                    PopupMenuItem(
                      value: _Action.delete,
                      child: Text(l10n.delete),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
