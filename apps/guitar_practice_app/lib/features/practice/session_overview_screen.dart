import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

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
        title: Text('Before you start', style: v.typography.headingMedium),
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
                    '${formatDuration(plan.plannedDuration)} planned · '
                    '${plan.sections.length} section'
                    '${plan.sections.length == 1 ? '' : 's'}',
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
                      Text(
                        completionMode == SectionCompletionMode.autoAdvance
                            ? 'Sections advance automatically'
                            : 'You advance sections yourself',
                        style: v.typography.bodySmall,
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
                label: 'Start session',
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
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: v.typography.headingSmall),
                  if (exerciseCount > 0)
                    Text(
                      '$exerciseCount exercise'
                      '${exerciseCount == 1 ? '' : 's'}',
                      style: v.typography.bodySmall,
                    ),
                ],
              ),
            ),
            Text(
              formatDuration(duration),
              style: v.typography.numericMedium,
            ),
          ],
        ),
      ),
    );
  }
}
