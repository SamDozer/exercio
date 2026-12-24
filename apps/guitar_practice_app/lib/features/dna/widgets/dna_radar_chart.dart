import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../../l10n/l10n.dart';
import '../../../theme/theme_adapter.dart';

/// The eight display dimensions, drawn as one polygon.
///
/// A `CustomPainter` rather than a chart package: this is one filled polygon
/// and eight labels, and the app carries no charting dependency for it.
///
/// The shape is decoration. Everything it says is also said in words below it
/// and in the semantics label, so a player who cannot see the polygon loses
/// nothing.
class DnaRadarChart extends StatelessWidget {
  const DnaRadarChart({required this.dimensions, this.size = 240, super.key});

  final Map<DnaDimension, double> dimensions;
  final double size;

  /// "Technique: High · Harmony: Medium · …" — the chart, read aloud.
  static String describe(
    Map<DnaDimension, double> dimensions, [
    AppLocalizations? l10n,
  ]) {
    final l = l10n ?? currentL10n;
    return [
      for (final dimension in DnaDimension.values)
        describeOne(dimension, dimensions, l),
    ].join(l.listComma);
  }

  /// "Technique: High".
  static String describeOne(
    DnaDimension dimension,
    Map<DnaDimension, double> dimensions,
    AppLocalizations l,
  ) =>
      '${l.term(dimension.label)}: '
      '${l.term(DnaResult.bandFor(dimensions[dimension] ?? 0))}';

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Semantics(
      container: true,
      // The polygon is not describable; the bands are. Excluding the painted
      // child keeps a screen reader from announcing an empty box.
      excludeSemantics: true,
      label: context.l10n.dnaSpoken(describe(dimensions, context.l10n)),
      child: SizedBox(
        key: const Key('dna.radar'),
        width: size,
        height: size,
        child: CustomPaint(
          painter: _RadarPainter(
            labels: [
              for (final dimension in DnaDimension.values)
                context.l10n.term(dimension.label),
            ],
            dimensions: dimensions,
            grid: v.colors.divider,
            fill: v.colors.accent.withValues(alpha: 0.28),
            stroke: v.colors.accent,
            labelStyle: v.typography.labelMedium.copyWith(
              color: v.colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({
    required this.labels,
    required this.dimensions,
    required this.grid,
    required this.fill,
    required this.stroke,
    required this.labelStyle,
  });

  final Map<DnaDimension, double> dimensions;
  final Color grid;
  final Color fill;
  final Color stroke;
  final TextStyle labelStyle;

  /// One per axis, in order.
  final List<String> labels;

  static const _axes = DnaDimension.values;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, size.height / 2);
    // Room for the labels, which sit outside the outer ring.
    final radius = math.min(size.width, size.height) / 2 - 34;
    if (radius <= 0) return;

    final gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = grid;

    // Three rings, so a value can be read as roughly low / medium / high.
    for (final ratio in const [0.33, 0.66, 1.0]) {
      canvas.drawPath(_ring(centre, radius * ratio), gridPaint);
    }
    for (var i = 0; i < _axes.length; i++) {
      canvas.drawLine(centre, _point(centre, radius, i, 1), gridPaint);
    }

    final path = Path();
    for (var i = 0; i < _axes.length; i++) {
      // A floor, so a profile with one dominant dimension still draws a shape
      // rather than a spike out of a single point.
      final value = (dimensions[_axes[i]] ?? 0).clamp(0.08, 1.0);
      final point = _point(centre, radius, i, value);
      i == 0
          ? path.moveTo(point.dx, point.dy)
          : path.lineTo(point.dx, point.dy);
    }
    path.close();

    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = stroke,
    );

    for (var i = 0; i < _axes.length; i++) {
      _label(canvas, size, centre, radius, i);
    }
  }

  Path _ring(Offset centre, double radius) {
    final path = Path();
    for (var i = 0; i < _axes.length; i++) {
      final point = _point(centre, radius, i, 1);
      i == 0
          ? path.moveTo(point.dx, point.dy)
          : path.lineTo(point.dx, point.dy);
    }
    return path..close();
  }

  Offset _point(Offset centre, double radius, int index, double value) {
    // Starts at twelve o'clock and goes clockwise, which is how the labels
    // read.
    final angle = -math.pi / 2 + (2 * math.pi * index / _axes.length);
    return Offset(
      centre.dx + math.cos(angle) * radius * value,
      centre.dy + math.sin(angle) * radius * value,
    );
  }

  void _label(
    Canvas canvas,
    Size size,
    Offset centre,
    double radius,
    int index,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: labels[index], style: labelStyle),
      textDirection: ui.TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout(maxWidth: size.width);

    final anchor = _point(centre, radius + 16, index, 1);
    painter.paint(
      canvas,
      Offset(
        // A long word stays whole and moves in from the edge.
        (anchor.dx - painter.width / 2).clamp(0, size.width - painter.width),
        anchor.dy - painter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(_RadarPainter old) =>
      old.fill != fill ||
      old.stroke != stroke ||
      old.grid != grid ||
      old.labelStyle != labelStyle ||
      !listEquals(old.labels, labels) ||
      !_sameValues(old.dimensions, dimensions);

  static bool _sameValues(
    Map<DnaDimension, double> a,
    Map<DnaDimension, double> b,
  ) {
    for (final dimension in DnaDimension.values) {
      if ((a[dimension] ?? 0) != (b[dimension] ?? 0)) return false;
    }
    return true;
  }
}
