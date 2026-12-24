import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';

enum LongRunChoice { planned, full }

/// Asks what to do with a session that looks forgotten.
///
/// Null when the player goes back without choosing.
Future<LongRunChoice?> askAboutLongRun(
  BuildContext context,
  List<SectionRun> sections,
) =>
    showDialog<LongRunChoice>(
      context: context,
      builder: (dialogContext) {
        final v = dialogContext.practiceTheme.visual;
        void answer(LongRunChoice? choice) =>
            Navigator.of(dialogContext).pop(choice);

        return ChoiceDialog(
          key: const Key('longRun'),
          title: context.l10n.ranLong,
          body: [
            for (final section in sections)
              Text(
                context.l10n.ranLongDetail(section.sectionNameSnapshot, context.l10n.duration(section.plannedDuration), context.l10n.duration(section.activeDuration)),
                style: v.typography.bodyMedium,
              ),
          ],
          choices: [
            PrimaryActionButton(
              key: const Key('longRun.planned'),
              label: context.l10n.usePlanned,
              onPressed: () => answer(LongRunChoice.planned),
            ),
            TextButton(
              key: const Key('longRun.full'),
              onPressed: () => answer(LongRunChoice.full),
              child: Text(context.l10n.keepFull, style: v.typography.labelLarge),
            ),
            TextButton(
              key: const Key('longRun.cancel'),
              onPressed: () => answer(null),
              child: Text(context.l10n.cancel, style: v.typography.labelMedium),
            ),
          ],
        );
      },
    );

/// A question whose answers are too long to sit side by side.
///
/// Scrolls, so the answers stay reachable at the largest text size.
class ChoiceDialog extends StatelessWidget {
  const ChoiceDialog({
    required this.title,
    required this.body,
    required this.choices,
    super.key,
  });

  final String title;
  final List<Widget> body;
  final List<Widget> choices;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return AlertDialog(
      backgroundColor: v.components.dialog.background,
      scrollable: true,
      title: Text(title, style: v.typography.headingSmall),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...body,
          SizedBox(height: v.spacing.lg),
          for (final choice in choices) ...[
            choice,
            SizedBox(height: v.spacing.xs),
          ],
        ],
      ),
    );
  }
}
