import 'package:flutter/widgets.dart';

/// Every colour a feature widget may use, named semantically.
///
/// Widgets reference `theme.visual.colors.surface`, never a literal. Raw colour
/// values exist only inside theme definitions.
@immutable
class ColorTokens {
  const ColorTokens({
    required this.canvas,
    required this.surface,
    required this.surfaceElevated,
    required this.surfaceInteractive,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.border,
    required this.divider,
    required this.focus,
    required this.selected,
    required this.unselected,
    required this.success,
    required this.warning,
    required this.failure,
    required this.neutral,
  });

  /// The furthest-back background.
  final Color canvas;

  /// Default panel or card background.
  final Color surface;

  /// A raised or emphasised panel.
  final Color surfaceElevated;

  /// A panel that responds to touch.
  final Color surfaceInteractive;

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;

  /// Sparingly used highlight colour.
  final Color accent;

  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;

  final Color border;
  final Color divider;
  final Color focus;

  final Color selected;
  final Color unselected;

  /// Semantic states. Never the only signal — see [StateTokens], which pairs
  /// each with an icon and a label.
  final Color success;
  final Color warning;
  final Color failure;
  final Color neutral;
}
