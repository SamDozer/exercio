import 'package:flutter/material.dart';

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
              SizedBox(height: v.spacing.xl),
              Text('Session complete', style: v.typography.displayMedium),
              SizedBox(height: v.spacing.xs),
              Text(summary.routineName, style: v.typography.bodyLarge),
              SizedBox(height: v.spacing.xl),

              _SummaryRow(
                key: const Key('summary.active'),
                label: 'Practised',
                value: formatClock(summary.activeDuration),
                emphasise: true,
              ),
              _SummaryRow(
                key: const Key('summary.paused'),
                label: 'Paused',
                value: formatClock(summary.pausedDuration),
              ),
              _SummaryRow(
                key: const Key('summary.sections'),
                label: 'Sections',
                value: '${summary.sectionsVisited} of ${summary.sectionCount}',
              ),
              _SummaryRow(
                key: const Key('summary.attempts'),
                label: 'Exercise attempts',
                value: '${summary.attemptCount}',
              ),

              const Spacer(),
              PrimaryActionButton(
                key: const Key('summary.done'),
                label: 'Done',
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
