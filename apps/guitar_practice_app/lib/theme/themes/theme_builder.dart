import 'package:flutter/material.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/component_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';

/// Assembles a [VisualProfile] from a palette plus a theme's chosen character.
///
/// This exists so each theme file states its *identity* rather than repeating
/// structure. Every parameter that carries identity is exposed, so themes stay
/// genuinely different rather than recolourings of one another.
VisualProfile buildVisualProfile({
  required ColorTokens colors,
  required FontFamilies families,
  required ShapeTokens shapes,
  required ProgressStyle progressStyle,
  required DecorativeTokens decorative,
  SpacingTokens spacing = const SpacingTokens(
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    xl: 32,
    xxl: 48,
  ),
  double timerFontSize = 76,
  double displayFontSize = 34,
  double timerLetterSpacing = 0,
  FontWeight timerWeight = FontWeight.w600,
  FontWeight displayWeight = FontWeight.w600,
  double displayLetterSpacing = 0,
  double bodyHeight = 1.45,
  Color? timerGlow,
  double timerGlowRadius = 0,
  bool timerFramed = false,
  double progressThickness = 6,
  int progressSegments = 0,
  double progressSegmentGap = 0,
  List<Color> progressSpectrum = const [],
  double cardShadowBlur = 0,
  Color? cardShadowColor,
  IconData cleanIcon = Icons.check_circle_outline,
  IconData shakyIcon = Icons.change_history,
  IconData failedIcon = Icons.cancel_outlined,
  IconData unratedIcon = Icons.remove_circle_outline,
}) {
  // Numeric roles use tabular figures everywhere: a timer that reflows as
  // digits change is unreadable at a glance.
  const tabular = [FontFeature.tabularFigures()];

  TextStyle numeric(double size, FontWeight weight, Color color) => TextStyle(
        fontFamily: families.numeric,
        fontSize: size,
        fontWeight: weight,
        color: color,
        fontFeatures: tabular,
        letterSpacing: timerLetterSpacing,
      );

  return VisualProfile(
    colors: colors,
    typography: TypographyTokens(
      families: families,
      displayLarge: TextStyle(
        fontFamily: families.display,
        fontSize: displayFontSize,
        fontWeight: displayWeight,
        color: colors.textPrimary,
        letterSpacing: displayLetterSpacing,
      ),
      displayMedium: TextStyle(
        fontFamily: families.display,
        fontSize: displayFontSize - 8,
        fontWeight: displayWeight,
        color: colors.textPrimary,
        letterSpacing: displayLetterSpacing,
      ),
      timerLarge: numeric(timerFontSize, timerWeight, colors.textPrimary),
      timerCompact: numeric(28, timerWeight, colors.textPrimary),
      headingLarge: TextStyle(
        fontFamily: families.heading,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      headingMedium: TextStyle(
        fontFamily: families.heading,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      headingSmall: TextStyle(
        fontFamily: families.heading,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      // Body roles always use the readable family, never the display family.
      bodyLarge: TextStyle(
        fontFamily: families.body,
        fontSize: 17,
        height: bodyHeight,
        color: colors.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontFamily: families.body,
        fontSize: 15,
        height: bodyHeight,
        color: colors.textPrimary,
      ),
      bodySmall: TextStyle(
        fontFamily: families.body,
        fontSize: 13,
        height: bodyHeight,
        color: colors.textSecondary,
      ),
      labelLarge: TextStyle(
        fontFamily: families.label,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      labelMedium: TextStyle(
        fontFamily: families.label,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: colors.textSecondary,
      ),
      numericLarge: numeric(40, FontWeight.w600, colors.textPrimary),
      numericMedium: numeric(22, FontWeight.w600, colors.textPrimary),
      metronomeReadout: numeric(52, FontWeight.w700, colors.accent),
    ),
    spacing: spacing,
    shapes: shapes,
    components: _components(colors, shapes, cardShadowColor, cardShadowBlur),
    timer: TimerTokens(
      primaryColor: colors.textPrimary,
      secondaryColor: colors.textSecondary,
      surface: colors.surface,
      borderColor: colors.border,
      borderWidth: shapes.borderWidth,
      radius: shapes.cardRadius,
      padding: EdgeInsets.symmetric(
        horizontal: spacing.lg,
        vertical: spacing.md,
      ),
      glowColor: timerGlow,
      glowRadius: timerGlowRadius,
      framed: timerFramed,
    ),
    progress: ProgressTokens(
      style: progressStyle,
      trackColor: colors.unselected,
      sessionColor: colors.primary,
      sectionColor: colors.accent,
      focusColor: colors.secondary,
      targetBpmColor: colors.success,
      thickness: progressThickness,
      radius: shapes.controlRadius,
      segmentCount: progressSegments,
      segmentGap: progressSegmentGap,
      spectrum: progressSpectrum,
    ),
    navigation: NavigationTokens(
      background: colors.surface,
      selectedForeground: colors.selected,
      unselectedForeground: colors.unselected,
      selectedIndicator: colors.accent,
      indicatorHeight: 3,
    ),
    states: StateTokens(
      // Colour is never the only signal: each state carries an icon and a
      // label too, so it survives glare, dim rooms, and colour blindness.
      clean: StatePresentation(
        color: colors.success,
        icon: cleanIcon,
        label: 'Clean',
        borderWidth: shapes.borderWidth,
      ),
      shaky: StatePresentation(
        color: colors.warning,
        icon: shakyIcon,
        label: 'Shaky',
        borderWidth: shapes.borderWidth,
      ),
      failed: StatePresentation(
        color: colors.failure,
        icon: failedIcon,
        label: 'Failed',
        borderWidth: shapes.borderWidth,
      ),
      unrated: StatePresentation(
        color: colors.neutral,
        icon: unratedIcon,
        label: 'Unrated',
        borderWidth: shapes.borderWidth,
      ),
    ),
    decorative: decorative,
  );
}

ComponentTokens _components(
  ColorTokens colors,
  ShapeTokens shapes,
  Color? shadowColor,
  double shadowBlur,
) {
  SurfaceStyle surface(
    Color background, {
    Color? border,
    double? width,
    double? radius,
  }) =>
      SurfaceStyle(
        background: background,
        borderColor: border ?? colors.border,
        borderWidth: width ?? shapes.borderWidth,
        radius: radius ?? shapes.cardRadius,
        shadowColor: shadowColor,
        shadowBlur: shadowBlur,
        shadowOffset: shadowBlur > 0 ? const Offset(0, 2) : Offset.zero,
      );

  return ComponentTokens(
    card: surface(colors.surface),
    elevatedCard: surface(colors.surfaceElevated),
    // Selection is signalled by a thicker border as well as a colour change.
    selectedCard: surface(
      colors.surfaceInteractive,
      border: colors.selected,
      width: shapes.selectedBorderWidth,
    ),
    exerciseRow: surface(colors.surface, radius: shapes.controlRadius),
    selectedExerciseRow: surface(
      colors.surfaceInteractive,
      border: colors.selected,
      width: shapes.selectedBorderWidth,
      radius: shapes.controlRadius,
    ),
    primaryButton: ButtonStyleTokens(
      background: colors.primary,
      foreground: colors.onPrimary,
      borderColor: colors.primary,
      borderWidth: shapes.borderWidth,
      radius: shapes.controlRadius,
    ),
    secondaryButton: ButtonStyleTokens(
      background: colors.surfaceInteractive,
      foreground: colors.textPrimary,
      borderColor: colors.border,
      borderWidth: shapes.borderWidth,
      radius: shapes.controlRadius,
    ),
    destructiveButton: ButtonStyleTokens(
      background: colors.failure,
      foreground: colors.onPrimary,
      borderColor: colors.failure,
      borderWidth: shapes.borderWidth,
      radius: shapes.controlRadius,
    ),
    disabledButton: ButtonStyleTokens(
      background: colors.unselected,
      foreground: colors.textDisabled,
      borderColor: colors.divider,
      borderWidth: shapes.borderWidth,
      radius: shapes.controlRadius,
    ),
    input: surface(colors.surfaceElevated, radius: shapes.inputRadius),
    chip: surface(colors.surfaceInteractive, radius: shapes.controlRadius),
    dialog: surface(colors.surfaceElevated),
    bottomSheet: surface(colors.surfaceElevated),
  );
}
