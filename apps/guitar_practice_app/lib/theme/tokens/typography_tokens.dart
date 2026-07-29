import 'package:flutter/widgets.dart';

/// Font families for a theme.
///
/// **Font family names appear here and nowhere else.** No feature widget may
/// contain `fontFamily:`.
///
/// A null family means "use the platform default", which keeps a theme valid
/// before its font assets are bundled.
@immutable
class FontFamilies {
  const FontFamilies({
    this.display,
    this.heading,
    this.body,
    this.label,
    this.numeric,
    this.displayIsDecorative = false,
  });

  /// The display voice. May be decorative — see [displayIsDecorative].
  final String? display;
  final String? heading;

  /// Whether [display] is a decorative face (a pixel font, an editorial serif,
  /// a futuristic geometric) rather than a neutral one.
  ///
  /// Stated rather than inferred: a theme may legitimately use one neutral
  /// family everywhere, and that is not the same as putting a pixel face into
  /// paragraph copy. When true, [display] must never reach body roles.
  final bool displayIsDecorative;

  /// Must stay highly readable: instructions and settings use this.
  final String? body;
  final String? label;

  /// Must distinguish every digit and stay stable as values change.
  final String? numeric;
}

/// Semantic typography roles.
///
/// Widgets ask for a role, never for a size or a family.
@immutable
class TypographyTokens {
  const TypographyTokens({
    required this.families,
    required this.displayLarge,
    required this.displayMedium,
    required this.timerLarge,
    required this.timerCompact,
    required this.headingLarge,
    required this.headingMedium,
    required this.headingSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.numericLarge,
    required this.numericMedium,
    required this.metronomeReadout,
  });

  final FontFamilies families;

  final TextStyle displayLarge;
  final TextStyle displayMedium;

  /// The main practice timer. Readable across a room.
  final TextStyle timerLarge;
  final TextStyle timerCompact;

  final TextStyle headingLarge;
  final TextStyle headingMedium;
  final TextStyle headingSmall;

  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;

  final TextStyle labelLarge;
  final TextStyle labelMedium;

  final TextStyle numericLarge;
  final TextStyle numericMedium;

  /// BPM readout. Changes constantly, so it must not reflow as digits change.
  final TextStyle metronomeReadout;

  /// Every role, for tests that assert completeness.
  List<TextStyle> get allRoles => [
        displayLarge,
        displayMedium,
        timerLarge,
        timerCompact,
        headingLarge,
        headingMedium,
        headingSmall,
        bodyLarge,
        bodyMedium,
        bodySmall,
        labelLarge,
        labelMedium,
        numericLarge,
        numericMedium,
        metronomeReadout,
      ];

  /// Roles carrying long or critical prose. A decorative family must never
  /// reach these: instructions and settings have to stay readable at length.
  ///
  /// Numeric roles are deliberately excluded. A pixel or geometric face can be
  /// an excellent digit face provided it is monospaced and unambiguous, which
  /// the tabular-figures requirement enforces separately.
  List<TextStyle> get proseRoles => [bodyLarge, bodyMedium, bodySmall];

  /// Roles that must keep digits stable and unambiguous.
  List<TextStyle> get numericRoles => [
        timerLarge,
        timerCompact,
        metronomeReadout,
        numericLarge,
        numericMedium,
      ];
}
