import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../../l10n/l10n.dart';
import '../../../theme/theme_adapter.dart';

/// The compact facts about the selected exercise.
///
/// Only enabled fields appear, and only when there is something to say. The
/// section timer stays the visual priority — this is a strip of small figures
/// beneath it, never a dashboard.
class ExerciseInfoPanel extends StatelessWidget {
  const ExerciseInfoPanel({
    required this.fields,
    required this.summary,
    this.difficulty,
    this.tags = const [],
    this.techniques = const [],
    super.key,
  });

  final PracticeFields fields;
  final ExerciseProgressSummary summary;
  final int? difficulty;
  final List<String> tags;

  /// Catalog topic ids the exercise trains.
  final List<String> techniques;

  bool get _hasAnything =>
      (fields.currentBpm && summary.currentBpm != null) ||
      (fields.targetBpm && summary.targetBpm != null) ||
      (fields.streak && summary.cleanStreak > 0) ||
      (fields.difficulty && difficulty != null) ||
      (fields.progressGraph && summary.hasGraph) ||
      (fields.tags && tags.isNotEmpty) ||
      (fields.techniquesTrained && techniques.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    if (!_hasAnything) return const SizedBox.shrink();
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('practice.exerciseInfo'),
      margin: EdgeInsets.only(top: v.spacing.sm),
      padding: EdgeInsets.all(v.spacing.sm),
      decoration: v.components.card.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: v.spacing.md,
            runSpacing: v.spacing.xs,
            children: [
              if (fields.currentBpm && summary.currentBpm != null)
                _Figure(
                  key: const Key('practice.info.currentBpm'),
                  label: context.l10n.current,
                  value: context.l10n.bpmValue(summary.currentBpm!),
                ),
              if (fields.targetBpm && summary.targetBpm != null)
                _Figure(
                  key: const Key('practice.info.targetBpm'),
                  label: context.l10n.target,
                  value: context.l10n.bpmValue(summary.targetBpm!),
                ),
              if (fields.difficulty && difficulty != null)
                _Figure(
                  key: const Key('practice.info.difficulty'),
                  label: context.l10n.difficulty,
                  value: _stars(difficulty!),
                ),
              if (fields.streak && summary.cleanStreak > 0)
                _Figure(
                  key: const Key('practice.info.streak'),
                  label: context.l10n.streak,
                  value: context.l10n.cleanCount(summary.cleanStreak),
                ),
            ],
          ),
          if (fields.progressGraph && summary.hasGraph) ...[
            SizedBox(height: v.spacing.sm),
            ProgressSparkline(
              key: const Key('practice.info.graph'),
              points: summary.points,
              targetBpm: summary.targetBpm,
            ),
          ],
          if (fields.tags && tags.isNotEmpty) ...[
            SizedBox(height: v.spacing.xs),
            _Chips(key: const Key('practice.info.tags'), labels: tags),
          ],
          if (fields.techniquesTrained && techniques.isNotEmpty) ...[
            SizedBox(height: v.spacing.xs),
            _Chips(
              key: const Key('practice.info.techniques'),
              labels: [
                for (final id in techniques)
                  context.l10n.term(PracticeCatalog.findTopic(id)?.name ?? id),
              ],
            ),
          ],
        ],
      ),
    );
  }

  static String _stars(int value) =>
      '${'★' * value}${'☆' * (5 - value)}';
}

class _Figure extends StatelessWidget {
  const _Figure({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    return Semantics(
      container: true,
      label: '$label $value',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: v.typography.bodySmall),
          Text(value, style: v.typography.labelLarge),
        ],
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips({required this.labels, super.key});
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Wrap(
      spacing: v.spacing.xs,
      runSpacing: v.spacing.xs,
      children: [
        for (final label in labels)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: v.spacing.sm,
              vertical: 2,
            ),
            decoration: v.components.chip.toDecoration(),
            child: Text(label, style: v.typography.bodySmall),
          ),
      ],
    );
  }
}

/// Tempo over attempts, drawn rather than charted.
///
/// A painter instead of a charting library: this is a handful of points beside
/// a timer, and a framework for it would cost more than the whole feature.
class ProgressSparkline extends StatelessWidget {
  const ProgressSparkline({
    required this.points,
    this.targetBpm,
    this.height = 44,
    super.key,
  });

  final List<ProgressPoint> points;
  final int? targetBpm;
  final double height;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final states = v.states;

    return Semantics(
      container: true,
      label: context.l10n.tempoHistory,
      value: points.isEmpty
          ? context.l10n.noTempo
          : context.l10n.tempoRange(points.length, points.first.bpm, points.last.bpm),
      excludeSemantics: true,
      child: RepaintBoundary(
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: CustomPaint(
            painter: _SparklinePainter(
              points: points,
              targetBpm: targetBpm,
              line: v.colors.accent,
              target: v.colors.success,
              colourFor: (outcome) => switch (outcome) {
                AttemptOutcome.clean => states.clean.color,
                AttemptOutcome.shaky => states.shaky.color,
                AttemptOutcome.failed => states.failed.color,
                AttemptOutcome.unrated => states.unrated.color,
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  const _SparklinePainter({
    required this.points,
    required this.line,
    required this.target,
    required this.colourFor,
    this.targetBpm,
  });

  final List<ProgressPoint> points;
  final int? targetBpm;
  final Color line;
  final Color target;
  final Color Function(AttemptOutcome) colourFor;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2 || size.width <= 0) return;

    final values = [
      for (final point in points) point.bpm.toDouble(),
      if (targetBpm != null) targetBpm!.toDouble(),
    ];
    var min = values.reduce((a, b) => a < b ? a : b);
    var max = values.reduce((a, b) => a > b ? a : b);
    // A flat series would divide by zero and draw nothing.
    if (max - min < 1) {
      min -= 1;
      max += 1;
    }

    double y(double bpm) =>
        size.height - ((bpm - min) / (max - min)) * size.height;
    double x(int index) =>
        points.length == 1 ? 0 : index * size.width / (points.length - 1);

    if (targetBpm != null) {
      final dash = Paint()
        ..color = target.withValues(alpha: 0.5)
        ..strokeWidth = 1;
      final at = y(targetBpm!.toDouble());
      for (var start = 0.0; start < size.width; start += 8) {
        canvas.drawLine(Offset(start, at), Offset(start + 4, at), dash);
      }
    }

    final path = Path()..moveTo(x(0), y(points.first.bpm.toDouble()));
    for (var i = 1; i < points.length; i++) {
      path.lineTo(x(i), y(points[i].bpm.toDouble()));
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // One dot per attempt, coloured by how it went — the outcome is as much of
    // the story as the tempo.
    for (var i = 0; i < points.length; i++) {
      canvas.drawCircle(
        Offset(x(i), y(points[i].bpm.toDouble())),
        3,
        Paint()..color = colourFor(points[i].outcome),
      );
    }
  }

  @override
  bool shouldRepaint(_SparklinePainter old) =>
      old.points.length != points.length ||
      old.targetBpm != targetBpm ||
      old.points.lastOrNull?.bpm != points.lastOrNull?.bpm;
}
