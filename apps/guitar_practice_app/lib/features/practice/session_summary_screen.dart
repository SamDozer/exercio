import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';
import 'practice_screen.dart' show formatClock;
import 'practice_session_controller.dart';

/// What happened, right after a session ends.
///
/// Deliberately minimal: the real history and review experience is Stage 8.
class SessionSummaryScreen extends StatelessWidget {
  const SessionSummaryScreen({required this.summary, super.key});

  final PracticeSummary summary;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(v.spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView(
                  children: [
                    SizedBox(height: v.spacing.xl),
                    Text(context.l10n.sessionComplete,
                        style: v.typography.displayMedium),
                    SizedBox(height: v.spacing.xs),
                    Text(summary.routineName, style: v.typography.bodyLarge),
                    SizedBox(height: v.spacing.xl),
                    _SummaryRow(
                      key: const Key('summary.active'),
                      label: context.l10n.practised,
                      value: formatClock(summary.activeDuration),
                      emphasise: true,
                    ),
                    _SummaryRow(
                      key: const Key('summary.paused'),
                      label: context.l10n.paused,
                      value: formatClock(summary.pausedDuration),
                    ),
                    _SummaryRow(
                      key: const Key('summary.sections'),
                      label: context.l10n.sections,
                      value: context.l10n.visitedOf(
                          summary.sectionsVisited, summary.sectionCount),
                    ),
                    _SummaryRow(
                      key: const Key('summary.attempts'),
                      label: context.l10n.exerciseAttempts,
                      value: '${summary.attemptCount}',
                    ),
                  ],
                ),
              ),
              PrimaryActionButton(
                key: const Key('summary.done'),
                label: context.l10n.done,
                onPressed: () => Navigator.of(context).popUntil(
                  (route) => route.isFirst,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasise = false,
    super.key,
  });

  final String label;
  final String value;
  final bool emphasise;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.md),
      // The value moves below its label when both don't fit on one line.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: v.spacing.sm,
        children: [
          Text(label, style: v.typography.bodyLarge),
          Text(
            value,
            style: emphasise
                ? v.typography.numericLarge
                : v.typography.numericMedium,
          ),
        ],
      ),
    );
  }
}
