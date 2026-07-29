import 'package:flutter/material.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';
import 'theme_builder.dart';

const String alienVelocityId = 'alien_velocity';

/// Technical, electric, instrument-panel energy.
///
/// Art direction extracts speed, chrome, and science-fiction precision. No
/// album artwork is reproduced and all assets are original.
PracticeTheme buildAlienVelocity() {
  const plasmaBlue = Color(0xFF1479FF);
  const electricCyan = Color(0xFF00D7FF);
  const alienOrange = Color(0xFFF2582A);

  const colors = ColorTokens(
    canvas: Color(0xFF080A0E),
    surface: Color(0xFF12161C),
    surfaceElevated: Color(0xFF171A20),
    surfaceInteractive: Color(0xFF1E242D),
    primary: electricCyan,
    onPrimary: Color(0xFF04070A),
    secondary: plasmaBlue,
    onSecondary: Color(0xFFDCE3EA),
    accent: electricCyan,
    textPrimary: Color(0xFFDCE3EA),
    textSecondary: Color(0xFF8D99A8),
    textDisabled: Color(0xFF4C5663),
    border: Color(0xFF2B3542),
    divider: Color(0xFF1B222B),
    focus: electricCyan,
    selected: electricCyan,
    unselected: Color(0xFF2B3542),
    success: Color(0xFF3DDC91),
    warning: Color(0xFFFFD43B),
    failure: alienOrange,
    neutral: Color(0xFF7E8996),
  );

  return PracticeTheme(
    brightness: Brightness.dark,
    branding: const BrandingProfile(
      themeId: alienVelocityId,
      displayName: 'Alien Velocity',
      shortDescription: 'Technical instrument panel. Fast, electric, precise.',
      iconTreatment: IconTreatment.sharp,
    ),
    visual: buildVisualProfile(
      colors: colors,
      // Orbitron carries display only. Body stays on Space Grotesk — Orbitron
      // is unreadable at paragraph length.
      families: const FontFamilies(
        display: 'Orbitron',
        heading: 'Rajdhani',
        body: 'Space Grotesk',
        label: 'Rajdhani',
        displayIsDecorative: true,
        numeric: 'Space Grotesk',
      ),
      // Angular: near-square corners give the technical panel feel.
      shapes: const ShapeTokens(
        cornerRadius: 2,
        cardRadius: 2,
        controlRadius: 2,
        inputRadius: 2,
        borderWidth: 1.5,
        selectedBorderWidth: 3,
      ),
      // Tighter than Prism Echo, denser instrumentation.
      spacing: const SpacingTokens(
        xs: 4,
        sm: 8,
        md: 12,
        lg: 18,
        xl: 26,
        xxl: 38,
      ),
      timerFontSize: 92,
      timerWeight: FontWeight.w700,
      timerLetterSpacing: 1,
      displayFontSize: 30,
      displayWeight: FontWeight.w700,
      displayLetterSpacing: 2,
      timerFramed: true,
      timerGlow: electricCyan,
      timerGlowRadius: 16,
      progressStyle: ProgressStyle.energyMeter,
      progressThickness: 14,
      decorative: const DecorativeTokens(
        backgroundStyle: BackgroundStyle.geometric,
        glowIntensity: 0.5,
        ornamentColor: plasmaBlue,
        ornamentOpacity: 0.12,
      ),
      cleanIcon: Icons.bolt,
      shakyIcon: Icons.warning_amber_outlined,
      failedIcon: Icons.block,
    ),
    audio: const AudioProfile(
      regularBeat: SynthSound(
        frequencyHz: 1200,
        durationMs: 14,
        decay: 70,
        character: SynthCharacter.electric,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 2000,
        durationMs: 18,
        gain: 1.0,
        decay: 65,
        character: SynthCharacter.electric,
      ),
      exerciseTargetCue: SynthSound(
        frequencyHz: 880,
        secondFrequencyHz: 1320,
        durationMs: 80,
        decay: 14,
        character: SynthCharacter.electric,
      ),
      sectionTargetCue: SynthSound(
        frequencyHz: 523,
        secondFrequencyHz: 784,
        durationMs: 140,
        gapMs: 50,
        gain: 0.95,
        decay: 10,
        character: SynthCharacter.electric,
      ),
    ),
  );
}
