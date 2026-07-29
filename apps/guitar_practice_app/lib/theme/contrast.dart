import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// WCAG relative-luminance contrast, used to catch obviously unusable palette
/// combinations.
///
/// Deliberately not a complete accessibility framework — it exists so a theme
/// cannot ship text that is nearly invisible against its own background.
abstract final class Contrast {
  /// WCAG 2.x relative luminance.
  static double relativeLuminance(Color color) {
    double channel(double value) {
      final v = value;
      return v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4) as double;
    }

    final r = channel(color.r);
    final g = channel(color.g);
    final b = channel(color.b);
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  }

  /// Contrast ratio between two colours, from 1.0 (identical) to 21.0.
  ///
  /// [foreground] is composited over [background] first, so a translucent
  /// surface colour is measured as it actually appears rather than as its
  /// nominal value.
  static double ratio(Color foreground, Color background) {
    final composited = _composite(foreground, background);
    final a = relativeLuminance(composited);
    final b = relativeLuminance(_opaque(background));
    final lighter = math.max(a, b);
    final darker = math.min(a, b);
    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Alpha-composites [foreground] over [background].
  static Color _composite(Color foreground, Color background) {
    final alpha = foreground.a;
    if (alpha >= 1.0) return foreground;
    final bg = _opaque(background);
    return Color.from(
      alpha: 1.0,
      red: foreground.r * alpha + bg.r * (1 - alpha),
      green: foreground.g * alpha + bg.g * (1 - alpha),
      blue: foreground.b * alpha + bg.b * (1 - alpha),
    );
  }

  static Color _opaque(Color color) => Color.from(
        alpha: 1.0,
        red: color.r,
        green: color.g,
        blue: color.b,
      );

  /// WCAG AA for normal-size body text.
  static const double aaNormalText = 4.5;

  /// WCAG AA for large text — headings, the timer, BPM readouts.
  static const double aaLargeText = 3.0;
}
