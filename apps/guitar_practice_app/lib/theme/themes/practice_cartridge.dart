import 'package:flutter/material.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';
import 'theme_builder.dart';

const String practiceCartridgeId = 'practice_cartridge';

/// Retro game HUD: hard edges, discrete steps, a limited palette.
///
/// This theme exists partly to prove the architecture supports a non-Material
/// visual identity — no rounded cards, no blur, no glassmorphism, and stepped
/// rather than fluid progress. All sounds are original, not game samples.
PracticeTheme buildPracticeCartridge() {
  const violet = Color(0xFF9567E8);
  const cyan = Color(0xFF37D5E8);
  const pink = Color(0xFFEF5A9D);
  const lime = Color(0xFFA5D94A);
  const gold = Color(0xFFF3C94C);

  const colors = ColorTokens(
    canvas: Color(0xFF0D1021),
    surface: Color(0xFF1C2340),
    surfaceElevated: Color(0xFF232C50),
    surfaceInteractive: Color(0xFF2C376180),
    primary: violet,
    // Deep void rather than cream: cream on violet measures ~3.4:1, below the
    // AA floor for button labels. Dark-on-bright also reads as more correct
    // for a retro HUD.
    onPrimary: Color(0xFF0D1021),
    secondary: cyan,
    onSecondary: Color(0xFF0D1021),
    accent: gold,
    textPrimary: Color(0xFFFFF4D6),
    textSecondary: Color(0xFFB9C0DE),
    textDisabled: Color(0xFF6A739B),
    border: Color(0xFF3B4680),
    divider: Color(0xFF2A3358),
    focus: cyan,
    selected: cyan,
    unselected: Color(0xFF3B4680),
    success: lime,
    warning: gold,
    failure: pink,
    neutral: Color(0xFF8C95BF),
  );

  return PracticeTheme(
    brightness: Brightness.dark,
    branding: const BrandingProfile(
      themeId: practiceCartridgeId,
      displayName: 'Practice Cartridge',
      shortDescription: 'Pixel HUD. Hard edges, segmented bars, no blur.',
      iconTreatment: IconTreatment.sharp,
    ),
    visual: buildVisualProfile(
      colors: colors,
      // The pixel face is display-only. Long instructions and settings copy
      // stay on Manrope — a pixel font is unreadable at paragraph length.
      families: const FontFamilies(
        display: 'Press Start 2P',
        heading: 'Press Start 2P',
        body: 'Manrope',
        label: 'Manrope',
        displayIsDecorative: true,
        numeric: 'Press Start 2P',
      ),
      // Zero radius everywhere: hard edges are the point.
      shapes: const ShapeTokens(
        cornerRadius: 0,
        cardRadius: 0,
        controlRadius: 0,
        inputRadius: 0,
        borderWidth: 2,
        selectedBorderWidth: 4,
      ),
      spacing: const SpacingTokens(
        xs: 4,
        sm: 8,
        md: 16,
        lg: 24,
        xl: 32,
        xxl: 48,
      ),
      // A pixel face needs more room per glyph, so the timer runs smaller than
      // the other themes while staying readable across a room.
      timerFontSize: 46,
      timerWeight: FontWeight.w400,
      timerLetterSpacing: 2,
      displayFontSize: 18,
      displayWeight: FontWeight.w400,
      displayLetterSpacing: 1,
      progressStyle: ProgressStyle.segmentedPixel,
      progressThickness: 16,
      progressSegments: 16,
      progressSegmentGap: 3,
      // Hard offset shadow, no blur: a drawn drop-shadow, not a soft one.
      cardShadowColor: const Color(0xFF090B18),
      cardShadowBlur: 0,
      decorative: const DecorativeTokens(
        backgroundStyle: BackgroundStyle.flat,
        grainIntensity: 0.0,
      ),
      cleanIcon: Icons.videogame_asset_outlined,
      shakyIcon: Icons.error_outline,
      failedIcon: Icons.close,
    ),
    audio: const AudioProfile(
      regularBeat: SynthSound(
        frequencyHz: 880,
        durationMs: 20,
        decay: 60,
        character: SynthCharacter.digital,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1320,
        durationMs: 24,
        gain: 1.0,
        decay: 55,
        character: SynthCharacter.digital,
      ),
      exerciseTargetCue: SynthSound(
        frequencyHz: 988,
        secondFrequencyHz: 1319,
        durationMs: 70,
        decay: 20,
        character: SynthCharacter.digital,
      ),
      sectionTargetCue: SynthSound(
        frequencyHz: 659,
        secondFrequencyHz: 1047,
        durationMs: 120,
        gapMs: 40,
        gain: 0.95,
        decay: 16,
        character: SynthCharacter.digital,
      ),
    ),
  );
}
