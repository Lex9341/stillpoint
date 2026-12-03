import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../builtin_programs.dart';
import '../timer_labels.dart';
import '../widgets/program_card.dart';
import 'program_editor_screen.dart';

/// Templates and the user's own programs: search, category filter,
/// favorites first, reorder of own programs, create / edit / duplicate.
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _query = '';
  ProgramCategory? _category;
  bool _favoritesOnly = false;

  bool _matches(TimerProgram p, Set<String> favorites) {
    if (_category != null && p.category != _category) return false;
    if (_favoritesOnly && !favorites.contains(p.id)) return false;
    final q = _query.trim().toLowerCase();
    return q.isEmpty ||
        p.name.toLowerCase().contains(q) ||
        p.description.toLowerCase().contains(q);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final library = ProgramLibraryRepository.instance;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.libraryTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push<void>(
          MaterialPageRoute(builder: (_) => const ProgramEditorScreen()),
        ),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.newProgramAction),
      ),
      body: ListenableBuilder(
        listenable: library,
        builder: (context, _) {
          final favorites = library.favorites;
          final mine = library.programs
              .where((p) => _matches(p, favorites))
              .toList();
          final templates = builtInPrograms(l10n)
              .where((p) => _matches(p, favorites))
              .toList();
          final filtering =
              _query.isNotEmpty || _category != null || _favoritesOnly;
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              96,
            ),
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: l10n.searchProgramsHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: Space.md),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: Space.sm),
                      child: FilterChip(
                        avatar: const Icon(Icons.star_rounded, size: 18),
                        label: Text(l10n.favoritesTitle),
                        selected: _favoritesOnly,
                        onSelected: (v) => setState(() => _favoritesOnly = v),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: Space.sm),
                      child: ChoiceChip(
                        label: Text(l10n.allFilter),
                        selected: _category == null,
                        onSelected: (_) => setState(() => _category = null),
                      ),
                    ),
                    for (final c in ProgramCategory.values)
                      Padding(
                        padding: const EdgeInsets.only(right: Space.sm),
                        child: ChoiceChip(
                          avatar: Icon(categoryIcon(c), size: 18),
                          label: Text(categoryLabel(c, l10n)),
                          selected: _category == c,
                          onSelected: (_) => setState(() => _category = c),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: Space.lg),
              if (mine.isNotEmpty) ...[
                Text(l10n.myProgramsTitle, style: theme.textTheme.titleMedium),
                const SizedBox(height: Space.sm),
                if (filtering)
                  for (final p in mine) ProgramCard(program: p)
                else
                  ReorderableListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    onReorderItem: library.reorder,
                    children: [
                      for (final p in mine)
                        ProgramCard(key: ValueKey(p.id), program: p),
                    ],
                  ),
                const SizedBox(height: Space.lg),
              ],
              if (templates.isNotEmpty) ...[
                Text(l10n.templatesTitle, style: theme.textTheme.titleMedium),
                const SizedBox(height: Space.sm),
                for (final p in templates)
                  ProgramCard(program: p, builtIn: true),
              ],
              if (mine.isEmpty && templates.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(Space.xxl),
                  child: Text(l10n.emptyLibrary, textAlign: TextAlign.center),
                ),
            ],
          );
        },
      ),
    );
  }
}
