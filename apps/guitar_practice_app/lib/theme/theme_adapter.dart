import 'package:flutter/material.dart';

import 'practice_theme.dart';

/// Carries the active [PracticeTheme] down the widget tree.
///
/// Widgets read `PracticeThemeScope.of(context)` and get tokens. They never
/// learn which theme is active, and must never branch on the theme id.
@immutable
class PracticeThemeExtension extends ThemeExtension<PracticeThemeExtension> {
  const PracticeThemeExtension(this.theme);

  final PracticeTheme theme;

  @override
  PracticeThemeExtension copyWith({PracticeTheme? theme}) =>
      PracticeThemeExtension(theme ?? this.theme);

  /// Themes swap wholesale rather than interpolating: a half-way blend between
  /// a pixel HUD and an editorial serif is not a meaningful state.
  @override
  PracticeThemeExtension lerp(
    ThemeExtension<PracticeThemeExtension>? other,
    double t,
  ) {
    if (other is! PracticeThemeExtension) return this;
    return t < 0.5 ? this : other;
  }
}

/// Convenience accessor.
extension PracticeThemeScope on BuildContext {
  PracticeTheme get practiceTheme =>
      Theme.of(this).extension<PracticeThemeExtension>()!.theme;
}

/// Converts a [PracticeTheme] into Flutter's [ThemeData].
///
/// The one place where token values become Material configuration. Nothing
/// downstream needs to know Material's naming.
ThemeData toThemeData(PracticeTheme theme) {
  final visual = theme.visual;
  final colors = visual.colors;
  final typography = visual.typography;

  return ThemeData(
    useMaterial3: true,
    brightness: theme.brightness,
    scaffoldBackgroundColor: colors.canvas,
    canvasColor: colors.canvas,
    dividerColor: colors.divider,
    colorScheme: ColorScheme(
      brightness: theme.brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      error: colors.failure,
      onError: colors.onPrimary,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      outline: colors.border,
    ),
    textTheme: TextTheme(
      displayLarge: typography.displayLarge,
      displayMedium: typography.displayMedium,
      headlineLarge: typography.headingLarge,
      headlineMedium: typography.headingMedium,
      headlineSmall: typography.headingSmall,
      bodyLarge: typography.bodyLarge,
      bodyMedium: typography.bodyMedium,
      bodySmall: typography.bodySmall,
      labelLarge: typography.labelLarge,
      labelMedium: typography.labelMedium,
    ),
    // Ergonomic floor, applied globally so no screen can opt out.
    materialTapTargetSize: MaterialTapTargetSize.padded,
    extensions: [PracticeThemeExtension(theme)],
  );
}
