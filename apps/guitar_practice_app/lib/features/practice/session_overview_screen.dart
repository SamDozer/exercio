import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';
import 'practice_plan.dart';

/// A lightweight review before starting: what the session will look like.
class SessionOverviewScreen extends StatelessWidget {
  const SessionOverviewScreen({
    required this.plan,
    required this.onStart,
    this.completionMode = SectionCompletionMode.manual,
    super.key,
  });

  final PracticePlan plan;
  final VoidCallback onStart;

  /// Shown before starting, because it changes what the session will do to you
  /// once it is running.
  final SectionCompletionMode completionMode;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title:
            Text(context.l10n.beforeStart, style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(v.spacing.md),
                children: [
                  Text(plan.routineName, style: v.typography.displayMedium),
                  SizedBox(height: v.spacing.xs),
                  Text(
                    '${context.l10n.plannedTime(
                      context.l10n.duration(plan.plannedDuration),
                    )} · ${context.l10n.sectionCount(plan.sections.length)}',
                    style: v.typography.bodyMedium,
                  ),
                  SizedBox(height: v.spacing.sm),
                  Row(
                    key: const Key('overview.completionMode'),
                    children: [
                      Icon(
                        completionMode == SectionCompletionMode.autoAdvance
                            ? Icons.fast_forward
                            : Icons.pan_tool_alt_outlined,
                        size: 18,
                        color: v.colors.textSecondary,
                      ),
                      SizedBox(width: v.spacing.xs),
                      Expanded(
                        child: Text(
                          completionMode == SectionCompletionMode.autoAdvance
                              ? context.l10n.advanceAuto
                              : context.l10n.advanceManual,
                          style: v.typography.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: v.spacing.lg),
                  for (final section in plan.sections)
                    _SectionRow(
                      key: Key('overview.section.${section.id}'),
                      name: section.name,
                      duration: section.plannedDuration,
                      exerciseCount: section.exercises.length,
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(v.spacing.md),
              child: PrimaryActionButton(
                key: const Key('overview.start'),
                label: context.l10n.startSession,
                icon: Icons.play_arrow,
                onPressed: plan.isPractisable ? onStart : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionRow extends StatelessWidget {
  const _SectionRow({
    required this.name,
    required this.duration,
    required this.exerciseCount,
    super.key,
  });

  final String name;
  final Duration duration;
  final int exerciseCount;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: Container(
        padding: EdgeInsets.all(v.spacing.md),
        decoration: v.components.card.toDecoration(),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: v.spacing.sm,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: v.typography.headingSmall),
                if (exerciseCount > 0)
                  Text(
                    context.l10n.exerciseCount(exerciseCount),
                    style: v.typography.bodySmall,
                  ),
              ],
            ),
            Text(
              context.l10n.duration(duration),
              style: v.typography.numericMedium,
            ),
          ],
        ),
      ),
    );
  }
}
