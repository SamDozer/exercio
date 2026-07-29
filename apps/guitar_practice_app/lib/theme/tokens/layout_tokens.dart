import 'package:flutter/widgets.dart';

/// The spacing scale. Layout code uses these, never bare numbers.
@immutable
class SpacingTokens {
  const SpacingTokens({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;

  List<double> get scale => [xs, sm, md, lg, xl, xxl];
}

/// The shape language: how sharp or soft a theme feels.
@immutable
class ShapeTokens {
  const ShapeTokens({
    required this.cornerRadius,
    required this.cardRadius,
    required this.controlRadius,
    required this.inputRadius,
    required this.borderWidth,
    required this.selectedBorderWidth,
  });

  final double cornerRadius;
  final double cardRadius;
  final double controlRadius;
  final double inputRadius;
  final double borderWidth;

  /// Deliberately separate: a selected item must be distinguishable by more
  /// than colour, and a thicker border is one such signal.
  final double selectedBorderWidth;

  BorderRadius get card => BorderRadius.circular(cardRadius);
  BorderRadius get control => BorderRadius.circular(controlRadius);
  BorderRadius get input => BorderRadius.circular(inputRadius);
}

/// Ergonomic minimums that no theme may reduce.
///
/// Decorative identity sits behind usability: a theme may look like anything,
/// but it may not make targets smaller than a guitarist can reliably hit.
@immutable
class ErgonomicTokens {
  const ErgonomicTokens({
    this.minTouchTarget = 48.0,
    this.primaryControlHeight = 64.0,
  });

  /// Android's minimum accessible target. Never below 48.
  final double minTouchTarget;

  /// Start/stop and similar controls, used with a guitar in both hands.
  final double primaryControlHeight;
}
