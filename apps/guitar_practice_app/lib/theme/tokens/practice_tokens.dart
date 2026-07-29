import 'package:flutter/widgets.dart';

/// How the timer looks.
///
/// Feature logic supplies only the value — `42:18`. Everything about how that
/// reads is decided here.
@immutable
class TimerTokens {
  const TimerTokens({
    required this.primaryColor,
    required this.secondaryColor,
    required this.surface,
    required this.borderColor,
    required this.borderWidth,
    required this.radius,
    required this.padding,
    this.glowColor,
    this.glowRadius = 0,
    this.framed = false,
  });

  /// The running value.
  final Color primaryColor;

  /// Supporting values: planned duration, overrun, next section.
  final Color secondaryColor;

  final Color surface;
  final Color borderColor;
  final double borderWidth;
  final double radius;
  final EdgeInsets padding;

  /// Null means no bloom. Only atmospheric themes use it.
  final Color? glowColor;
  final double glowRadius;

  /// Whether the timer sits inside a decorative frame.
  final bool framed;

  bool get hasGlow => glowColor != null && glowRadius > 0;
}

/// The visual metaphor a theme uses for progress.
///
/// A shared progress widget switches on this **style token**, never on a theme
/// id — which is how six very different progress treatments coexist without any
/// feature widget knowing which theme is active.
enum ProgressStyle {
  /// Clean linear bar.
  linear,

  /// Narrow line that shifts through spectral accents.
  spectralLine,

  /// Technical energy meter with a filled/unfilled boundary.
  energyMeter,

  /// Soft arc or organic curve.
  organicArc,

  /// Discrete blocks, no partial fill.
  segmentedPixel,

  /// Thin precise line with a metallic highlight.
  chromeLine,
}

/// Progress appearance, per semantic progress kind.
@immutable
class ProgressTokens {
  const ProgressTokens({
    required this.style,
    required this.trackColor,
    required this.sessionColor,
    required this.sectionColor,
    required this.focusColor,
    required this.targetBpmColor,
    required this.thickness,
    required this.radius,
    this.segmentCount = 0,
    this.segmentGap = 0,
    this.spectrum = const [],
  });

  final ProgressStyle style;

  final Color trackColor;

  /// One colour per semantic progress kind, so a glance distinguishes overall
  /// session progress from the current section and the current attempt.
  final Color sessionColor;
  final Color sectionColor;
  final Color focusColor;
  final Color targetBpmColor;

  final double thickness;
  final double radius;

  /// Used by [ProgressStyle.segmentedPixel].
  final int segmentCount;
  final double segmentGap;

  /// Used by [ProgressStyle.spectralLine]. Empty for every other style.
  final List<Color> spectrum;
}

/// Background treatment behind everything else.
enum BackgroundStyle {
  /// A single flat colour.
  flat,

  /// A soft vertical or radial gradient.
  gradient,

  /// Flat colour plus a subtle grain overlay.
  grain,

  /// Flat colour plus faint geometric ornament.
  geometric,
}

/// Theme-specific decoration, kept in one controlled place.
///
/// Feature widgets never implement decoration themselves; they read these
/// values, so adding a richer artwork pack later changes no widget.
@immutable
class DecorativeTokens {
  const DecorativeTokens({
    required this.backgroundStyle,
    this.gradientColors = const [],
    this.backgroundAsset,
    this.overlayAsset,
    this.textureAsset,
    this.backgroundOpacity = 1.0,
    this.glowIntensity = 0.0,
    this.grainIntensity = 0.0,
    this.ornamentColor,
    this.ornamentOpacity = 0.0,
  });

  final BackgroundStyle backgroundStyle;
  final List<Color> gradientColors;

  final String? backgroundAsset;
  final String? overlayAsset;
  final String? textureAsset;

  final double backgroundOpacity;

  /// 0 disables the treatment entirely.
  final double glowIntensity;
  final double grainIntensity;

  final Color? ornamentColor;
  final double ornamentOpacity;
}
