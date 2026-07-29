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

    return switch (tokens.style) {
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
    final total = tokens.segmentCount <= 0 ? 10 : tokens.segmentCount;
    final filled = (value * total).round();

    return Row(
      children: List.generate(total, (index) {
        return Expanded(
          child: Container(
            height: tokens.thickness,
            margin: EdgeInsets.only(
              right: index == total - 1 ? 0 : tokens.segmentGap,
            ),
            color: index < filled ? color : tokens.trackColor,
          ),
        );
      }),
    );
  }
}
