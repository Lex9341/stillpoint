import 'package:flutter/material.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/tag_picker.dart';
import '../../../data/repositories/tags_repository.dart';
import '../../../core/time/runs.dart';
import '../../session/active_session_card.dart';
import '../../session/session_launcher.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  int _focusMinutes = 25;
  int _breakMinutes = 5;
  int _cycles = 4;

  Future<void> _start() => SessionLauncher.startFocus(
    context,
    focusMinutes: _focusMinutes,
    breakMinutes: _breakMinutes,
    cycles: _cycles,
    tag: TagsRepository.instance.selected,
  );

  @override
  Widget build(BuildContext context) => ResponsiveScaffold(
    child: ListView(
      children: [
        Text(
          context.l10n.focus,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: Space.sm),
        Text(
          context.l10n.focusDescription,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: Space.xxl),
        const ActiveSessionCard(source: RunSource.focus),
        SectionTitle(context.l10n.sessionPlan),
        AppCard(
          child: Column(
            children: [
              _NumberSetting(
                label: context.l10n.focus,
                value: _focusMinutes,
                valueText: context.l10n.minutesValue(_focusMinutes),
                minimum: 1,
                maximum: 120,
                step: 5,
                onChanged: (value) => setState(() => _focusMinutes = value),
              ),
              const Divider(height: 28),
              _NumberSetting(
                label: context.l10n.breakLabel,
                value: _breakMinutes,
                valueText: context.l10n.minutesValue(_breakMinutes),
                minimum: 1,
                maximum: 30,
                step: 1,
                onChanged: (value) => setState(() => _breakMinutes = value),
              ),
              const Divider(height: 28),
              _NumberSetting(
                label: context.l10n.cycles,
                value: _cycles,
                valueText: '$_cycles',
                minimum: 1,
                maximum: 12,
                step: 1,
                onChanged: (value) => setState(() => _cycles = value),
              ),
              const Divider(height: 36),
              Text(
                context.l10n.tagLabel,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: Space.md),
              const TagPicker(),
              const SizedBox(height: Space.xxl),
              PrimaryButton(
                large: true,
                label: context.l10n.start,
                icon: Icons.play_arrow_rounded,
                onPressed: _start,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _NumberSetting extends StatelessWidget {
  const _NumberSetting({
    required this.label,
    required this.value,
    required this.valueText,
    required this.minimum,
    required this.maximum,
    required this.step,
    required this.onChanged,
  });

  final String label;
  final int value;
  final String valueText;
  final int minimum;
  final int maximum;
  final int step;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(label, style: Theme.of(context).textTheme.titleMedium),
      ),
      IconButton(
        onPressed: value > minimum
            ? () => onChanged((value - step).clamp(minimum, maximum))
            : null,
        icon: const Icon(Icons.remove_circle_outline),
      ),
      ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 72),
        child: Text(
          valueText,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
      IconButton(
        onPressed: value < maximum
            ? () => onChanged((value + step).clamp(minimum, maximum))
            : null,
        icon: const Icon(Icons.add_circle_outline),
      ),
    ],
  );
}
