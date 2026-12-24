import 'package:flutter/material.dart';

import '../tokens/practice_tokens.dart';

/// Renders progress according to the theme's [ProgressStyle] token.
///
/// This widget switches on the **style token**, never on a theme id. That is
/// what lets six very different progress metaphors coexist while every feature
/// screen stays theme-agnostic.
class ThemedProgress extends StatelessWidget {
  const ThemedProgress({
    required this.value,
    required this.tokens,
    required this.color,
    super.key,
  });

  /// 0.0 to 1.0.
  final double value;
  final ProgressTokens tokens;

  /// Which semantic progress this is — session, section, focus, or target BPM.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);

    final bar = switch (tokens.style) {
      ProgressStyle.segmentedPixel => _Segmented(
          value: clamped,
          tokens: tokens,
          color: color,
        ),
      ProgressStyle.spectralLine => _Spectral(
          value: clamped,
          tokens: tokens,
          color: color,
        ),
      ProgressStyle.organicArc => _Bar(
          value: clamped,
          tokens: tokens,
          color: color,
          radius: tokens.thickness,
        ),
      ProgressStyle.energyMeter => _Bar(
          value: clamped,
          tokens: tokens,
          color: color,
          radius: 0,
          showBoundary: true,
        ),
      ProgressStyle.chromeLine => _Bar(
          value: clamped,
          tokens: tokens,
          color: color,
          radius: 0,
        ),
      ProgressStyle.linear => _Bar(
          value: clamped,
          tokens: tokens,
          color: color,
          radius: tokens.radius,
        ),
    };
    // Time runs left to right in every language, as on any player.
    return Directionality(textDirection: TextDirection.ltr, child: bar);
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.value,
    required this.tokens,
    required this.color,
    required this.radius,
    this.showBoundary = false,
  });

  final double value;
  final ProgressTokens tokens;
  final Color color;
  final double radius;
  final bool showBoundary;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        children: [
          Container(height: tokens.thickness, color: tokens.trackColor),
          FractionallySizedBox(
            widthFactor: value,
            child: Container(
              height: tokens.thickness,
              decoration: BoxDecoration(
                color: color,
                border: showBoundary
                    ? Border(right: BorderSide(color: color, width: 2))
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Spectral extends StatelessWidget {
  const _Spectral({
    required this.value,
    required this.tokens,
    required this.color,
  });

  final double value;
  final ProgressTokens tokens;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final spectrum = tokens.spectrum.isEmpty ? [color, color] : tokens.spectrum;
    return Stack(
      children: [
        Container(height: tokens.thickness, color: tokens.trackColor),
        FractionallySizedBox(
          widthFactor: value,
          child: Container(
            height: tokens.thickness,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: spectrum),
            ),
          ),
        ),
      ],
    );
  }
}

/// Discrete blocks with no partial fill — progress steps rather than slides.
/// The pixel style: discrete blocks, painted rather than built.
///
/// It used to be a [Row] of `segmentCount` [Expanded] containers — 16 flex
/// children per bar, re-laid-out on every 1 Hz tick, which measured **114
/// elements against 15** for every other theme and was the cause of Practice
/// Cartridge feeling slow. One painter draws the identical blocks from one
/// render object, so the pixel identity is unchanged and the cost is not.
class _Segmented extends StatelessWidget {
  const _Segmented({
    required this.value,
    required this.tokens,
    required this.color,
  });

  final double value;
  final ProgressTokens tokens;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size(double.infinity, tokens.thickness),
        painter: _SegmentPainter(
          value: value,
          segments: tokens.segmentCount <= 0 ? 10 : tokens.segmentCount,
          gap: tokens.segmentGap,
          fill: color,
          track: tokens.trackColor,
        ),
      ),
    );
  }
}

class _SegmentPainter extends CustomPainter {
  const _SegmentPainter({
    required this.value,
    required this.segments,
    required this.gap,
    required this.fill,
    required this.track,
  });

  final double value;
  final int segments;
  final double gap;
  final Color fill;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    if (segments <= 0 || size.width <= 0) return;

    final totalGap = gap * (segments - 1);
    final blockWidth = (size.width - totalGap) / segments;
    if (blockWidth <= 0) return;

    final filled = (value * segments).round();
    final paint = Paint()..style = PaintingStyle.fill;

    for (var i = 0; i < segments; i++) {
      paint.color = i < filled ? fill : track;
      final left = i * (blockWidth + gap);
      canvas.drawRect(
        Rect.fromLTWH(left, 0, blockWidth, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SegmentPainter old) =>
      // Repaints only when the filled block count could change, not on every
      // fractional tick.
      (old.value * old.segments).round() != (value * segments).round() ||
      old.segments != segments ||
      old.gap != gap ||
      old.fill != fill ||
      old.track != track;
}
