import 'package:flutter/material.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';
import 'theme_builder.dart';

const String prismEchoId = 'prism_echo';

/// Atmospheric and near-black, with colour appearing selectively.
///
/// Art direction extracts principles — darkness, space, light through a prism,
/// minimal geometry, absence — rather than reproducing any album artwork. All
/// assets are original; nothing here copies a cover, a logo, or a photograph.
PracticeTheme buildPrismEcho() {
  const prismCyan = Color(0xFF58DDE5);
  const prismBlue = Color(0xFF4776E6);
  const prismViolet = Color(0xFF8559D9);
  const prismMagenta = Color(0xFFE85AA6);
  const prismRed = Color(0xFFE74B3C);
  const prismAmber = Color(0xFFF5C84C);

  const colors = ColorTokens(
    canvas: Color(0xFF07080B),
    surface: Color(0xFF0C0E13),
    surfaceElevated: Color(0xFF101827),
    surfaceInteractive: Color(0xFF16203247),
    primary: Color(0xFFEFF2F1),
    onPrimary: Color(0xFF07080B),
    secondary: prismBlue,
    onSecondary: Color(0xFFEFF2F1),
    accent: prismCyan,
    textPrimary: Color(0xFFEFF2F1),
    textSecondary: Color(0xFF8E97A3),
    textDisabled: Color(0xFF4A515C),
    border: Color(0xFF1B2230),
    divider: Color(0xFF12171F),
    focus: prismCyan,
    selected: prismCyan,
    unselected: Color(0xFF232C3B),
    success: Color(0xFF6FD9A6),
    warning: prismAmber,
    failure: prismRed,
    neutral: Color(0xFF7A8391),
  );

  return PracticeTheme(
    brightness: Brightness.dark,
    branding: const BrandingProfile(
      themeId: prismEchoId,
      displayName: 'Prism Echo',
      shortDescription:
          'Near-black and spacious, with light entering selectively.',
    ),
    visual: buildVisualProfile(
      colors: colors,
      // Cormorant carries the display voice; everything readable stays on
      // Space Grotesk, including all numerics.
      families: const FontFamilies(
        display: 'Cormorant',
        heading: 'Space Grotesk',
        body: 'Space Grotesk',
        label: 'Space Grotesk',
        displayIsDecorative: true,
        numeric: 'Space Grotesk',
      ),
      // Thin geometry, generous space, surfaces that do not dominate.
      shapes: const ShapeTokens(
        cornerRadius: 4,
        cardRadius: 4,
        controlRadius: 3,
        inputRadius: 3,
        borderWidth: 1,
        selectedBorderWidth: 2,
      ),
      spacing: const SpacingTokens(
        xs: 6,
        sm: 12,
        md: 20,
        lg: 32,
        xl: 44,
        xxl: 64,
      ),
      timerFontSize: 88,
      timerWeight: FontWeight.w300,
      timerLetterSpacing: 2,
      displayFontSize: 40,
      displayWeight: FontWeight.w300,
      displayLetterSpacing: 3,
      timerGlow: prismCyan,
      timerGlowRadius: 28,
      progressStyle: ProgressStyle.spectralLine,
      progressThickness: 2,
      progressSpectrum: const [
        prismRed,
        prismAmber,
        prismCyan,
        prismBlue,
        prismViolet,
        prismMagenta,
      ],
      decorative: const DecorativeTokens(
        backgroundStyle: BackgroundStyle.gradient,
        gradientColors: [Color(0xFF07080B), Color(0xFF0B1018)],
        glowIntensity: 0.35,
      ),
    ),
    audio: const AudioProfile(
      regularBeat: SynthSound(
        frequencyHz: 880,
        durationMs: 16,
        gain: 0.7,
        decay: 55,
        character: SynthCharacter.percussive,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1760,
        durationMs: 20,
        gain: 0.9,
        decay: 50,
        character: SynthCharacter.metallic,
      ),
      exerciseTargetCue: SynthSound(
        frequencyHz: 784,
        secondFrequencyHz: 1175,
        durationMs: 110,
        decay: 5,
        character: SynthCharacter.soft,
      ),
      sectionTargetCue: SynthSound(
        frequencyHz: 392,
        secondFrequencyHz: 294,
        durationMs: 160,
        gapMs: 70,
        decay: 3,
        character: SynthCharacter.soft,
      ),
    ),
  );
}
