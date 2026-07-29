import 'package:flutter/material.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';
import 'theme_builder.dart';

const String handmadeDreamId = 'handmade_dream';

/// Calm, organic, surreal. Softer colour and circular motifs.
///
/// Art direction extracts nature, water, architecture, circular composition and
/// gentle colour relationships — deliberately avoiding neon progressive-metal
/// styling. All artwork is original.
PracticeTheme buildHandmadeDream() {
  const seaGlass = Color(0xFF8BC6C4);
  const softViolet = Color(0xFF887EAD);
  const sunset = Color(0xFFDF926F);
  const dustRose = Color(0xFFC78C98);

  const colors = ColorTokens(
    canvas: Color(0xFF0C1A2A),
    surface: Color(0xFF102D2A),
    surfaceElevated: Color(0xFF163A36),
    surfaceInteractive: Color(0xFF1D4741),
    primary: Color(0xFFEEE9DB),
    onPrimary: Color(0xFF0C1A2A),
    secondary: seaGlass,
    onSecondary: Color(0xFF0C1A2A),
    accent: Color(0xFFA9D2DE),
    textPrimary: Color(0xFFEEE9DB),
    textSecondary: Color(0xFFA9BDBC),
    textDisabled: Color(0xFF63807D),
    border: Color(0xFF1F4B45),
    divider: Color(0xFF163732),
    focus: seaGlass,
    selected: seaGlass,
    unselected: Color(0xFF244F49),
    success: Color(0xFF829B6E),
    warning: sunset,
    failure: dustRose,
    neutral: softViolet,
  );

  return PracticeTheme(
    brightness: Brightness.dark,
    branding: const BrandingProfile(
      themeId: handmadeDreamId,
      displayName: 'Handmade Dream',
      shortDescription: 'Calm, organic and layered. Soft colour, round forms.',
      iconTreatment: IconTreatment.rounded,
    ),
    visual: buildVisualProfile(
      colors: colors,
      families: const FontFamilies(
        display: 'Space Grotesk',
        heading: 'Manrope',
        body: 'Manrope',
        label: 'Manrope',
        numeric: 'Space Grotesk',
      ),
      // Organic curves: the softest shape language of the six.
      shapes: const ShapeTokens(
        cornerRadius: 20,
        cardRadius: 24,
        controlRadius: 28,
        inputRadius: 20,
        borderWidth: 1,
        selectedBorderWidth: 2,
      ),
      spacing: const SpacingTokens(
        xs: 6,
        sm: 10,
        md: 18,
        lg: 28,
        xl: 40,
        xxl: 56,
      ),
      timerFontSize: 80,
      timerWeight: FontWeight.w300,
      timerLetterSpacing: 1,
      displayFontSize: 34,
      displayWeight: FontWeight.w300,
      displayLetterSpacing: 4,
      bodyHeight: 1.6,
      timerFramed: true,
      progressStyle: ProgressStyle.organicArc,
      progressThickness: 10,
      cardShadowColor: const Color(0x33000000),
      cardShadowBlur: 18,
      decorative: const DecorativeTokens(
        backgroundStyle: BackgroundStyle.gradient,
        gradientColors: [Color(0xFF0C1A2A), Color(0xFF102D2A)],
        glowIntensity: 0.15,
        ornamentColor: seaGlass,
        ornamentOpacity: 0.08,
      ),
      cleanIcon: Icons.eco_outlined,
      shakyIcon: Icons.water_drop_outlined,
      failedIcon: Icons.cloud_off_outlined,
    ),
    audio: const AudioProfile(
      regularBeat: SynthSound(
        frequencyHz: 700,
        durationMs: 22,
        gain: 0.7,
        decay: 38,
        character: SynthCharacter.warm,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1100,
        durationMs: 26,
        gain: 0.85,
        decay: 34,
        character: SynthCharacter.warm,
      ),
      exerciseTargetCue: SynthSound(
        frequencyHz: 587,
        secondFrequencyHz: 880,
        durationMs: 130,
        decay: 4,
        character: SynthCharacter.warm,
      ),
      sectionTargetCue: SynthSound(
        frequencyHz: 330,
        secondFrequencyHz: 494,
        durationMs: 180,
        gapMs: 80,
        decay: 2.5,
        character: SynthCharacter.warm,
      ),
    ),
  );
}
