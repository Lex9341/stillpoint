import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Space.md),
    child: Text(text, style: Theme.of(context).textTheme.titleLarge),
  );
}
