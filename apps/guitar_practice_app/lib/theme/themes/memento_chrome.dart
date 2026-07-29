import 'package:flutter/material.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';
import 'theme_builder.dart';

const String mementoChromeId = 'memento_chrome';

/// Editorial black and porcelain with chrome and mauve accents.
///
/// Art direction extracts broad ideas — high-fashion restraint, metallic
/// surfaces, ornamental geometry, symmetry, classical ornament meeting digital
/// futurism. It reproduces no logo, album typography, artwork, or signature
/// instrument design. Any decorative motifs are original abstractions.
PracticeTheme buildMementoChrome() {
  const porcelain = Color(0xFFF3F0EA);
  const chrome = Color(0xFFBCC3CA);
  const mauve = Color(0xFFA77A96);
  const roseQuartz = Color(0xFFD3A6B8);
  const oxidisedCyan = Color(0xFF78BBB7);
  const bloodAccent = Color(0xFFC94C59);

  const colors = ColorTokens(
    canvas: Color(0xFF09090B),
    surface: Color(0xFF111114),
    surfaceElevated: Color(0xFF17171B),
    surfaceInteractive: Color(0xFF1E1E23),
    primary: porcelain,
    onPrimary: Color(0xFF09090B),
    secondary: chrome,
    onSecondary: Color(0xFF09090B),
    accent: mauve,
    textPrimary: porcelain,
    textSecondary: chrome,
    textDisabled: Color(0xFF5A5F66),
    border: Color(0xFF34383D),
    divider: Color(0xFF1C1C21),
    focus: mauve,
    selected: mauve,
    unselected: Color(0xFF2A2E33),
    success: oxidisedCyan,
    warning: roseQuartz,
    failure: bloodAccent,
    neutral: Color(0xFF7C828A),
  );

  return PracticeTheme(
    brightness: Brightness.dark,
    branding: const BrandingProfile(
      themeId: mementoChromeId,
      displayName: 'Memento Chrome',
      shortDescription:
          'Editorial black and porcelain. Ornate, precise, restrained.',
    ),
    visual: buildVisualProfile(
      colors: colors,
      // A high-fashion serif for display only. Body and numerics stay on a
      // neutral sans — an editorial serif is wrong for instructions and worse
      // for a timer.
      families: const FontFamilies(
        display: 'Bodoni Moda',
        heading: 'Space Grotesk',
        body: 'Space Grotesk',
        label: 'Space Grotesk',
        displayIsDecorative: true,
        numeric: 'Space Grotesk',
      ),
      // Thin borders, near-sharp corners: controlled and precise.
      shapes: const ShapeTokens(
        cornerRadius: 2,
        cardRadius: 3,
        controlRadius: 2,
        inputRadius: 2,
        borderWidth: 0.75,
        selectedBorderWidth: 1.5,
      ),
      spacing: const SpacingTokens(
        xs: 6,
        sm: 12,
        md: 20,
        lg: 30,
        xl: 42,
        xxl: 60,
      ),
      timerFontSize: 84,
      timerWeight: FontWeight.w200,
      timerLetterSpacing: 3,
      displayFontSize: 38,
      displayWeight: FontWeight.w400,
      displayLetterSpacing: 1,
      timerFramed: true,
      progressStyle: ProgressStyle.chromeLine,
      progressThickness: 2,
      decorative: const DecorativeTokens(
        backgroundStyle: BackgroundStyle.grain,
        grainIntensity: 0.06,
        glowIntensity: 0.1,
        ornamentColor: mauve,
        ornamentOpacity: 0.14,
      ),
      cleanIcon: Icons.diamond_outlined,
      shakyIcon: Icons.filter_drama_outlined,
      failedIcon: Icons.dangerous_outlined,
    ),
    audio: const AudioProfile(
      regularBeat: SynthSound(
        frequencyHz: 950,
        durationMs: 14,
        gain: 0.75,
        decay: 75,
        character: SynthCharacter.percussive,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1900,
        durationMs: 18,
        gain: 0.95,
        decay: 60,
        character: SynthCharacter.metallic,
      ),
      exerciseTargetCue: SynthSound(
        frequencyHz: 1046,
        secondFrequencyHz: 1568,
        durationMs: 95,
        decay: 12,
        character: SynthCharacter.metallic,
      ),
      sectionTargetCue: SynthSound(
        frequencyHz: 349,
        secondFrequencyHz: 523,
        durationMs: 165,
        gapMs: 55,
        decay: 7,
        character: SynthCharacter.metallic,
      ),
    ),
  );
}
