import 'package:flutter/material.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import '../practice_theme.dart';
import '../tokens/color_tokens.dart';
import '../tokens/layout_tokens.dart';
import '../tokens/practice_tokens.dart';
import '../tokens/typography_tokens.dart';
import 'theme_builder.dart';

const String studioDarkId = 'studio_dark';

/// The safe default: dark practice rooms, low distraction, high contrast.
///
/// Neutral and functional by intent. Every other theme is a departure from
/// this one, and this one is what a user falls back to when anything goes
/// wrong with their stored preference.
PracticeTheme buildStudioDark() {
  const colors = ColorTokens(
    canvas: Color(0xFF0B0D10),
    surface: Color(0xFF12151A),
    surfaceElevated: Color(0xFF1A1E25),
    surfaceInteractive: Color(0xFF222833),
    primary: Color(0xFFE9EDF2),
    onPrimary: Color(0xFF0B0D10),
    secondary: Color(0xFF7FC8FF),
    onSecondary: Color(0xFF06131C),
    accent: Color(0xFF7FC8FF),
    textPrimary: Color(0xFFF4F6F8),
    textSecondary: Color(0xFFA8B0BC),
    textDisabled: Color(0xFF5C6472),
    border: Color(0xFF2A303A),
    divider: Color(0xFF1E232B),
    focus: Color(0xFF7FC8FF),
    selected: Color(0xFF7FC8FF),
    unselected: Color(0xFF39414D),
    success: Color(0xFF4ADE80),
    warning: Color(0xFFFACC15),
    failure: Color(0xFFF87171),
    neutral: Color(0xFF8A93A0),
  );

  return PracticeTheme(
    brightness: Brightness.dark,
    branding: const BrandingProfile(
      themeId: studioDarkId,
      displayName: 'Studio Dark',
      shortDescription:
          'Neutral, functional, high contrast. Built for dim rooms.',
    ),
    visual: buildVisualProfile(
      colors: colors,
      // Manrope for text, Space Grotesk for numbers: both neutral, modern,
      // and unambiguous digit by digit.
      families: const FontFamilies(
        display: 'Manrope',
        heading: 'Manrope',
        body: 'Manrope',
        label: 'Manrope',
        numeric: 'Space Grotesk',
      ),
      shapes: const ShapeTokens(
        cornerRadius: 10,
        cardRadius: 12,
        controlRadius: 10,
        inputRadius: 10,
        borderWidth: 1,
        selectedBorderWidth: 2,
      ),
      progressStyle: ProgressStyle.linear,
      decorative: const DecorativeTokens(
        backgroundStyle: BackgroundStyle.flat,
      ),
    ),
    audio: const AudioProfile(
      regularBeat: SynthSound(
        frequencyHz: 1000,
        durationMs: 18,
        character: SynthCharacter.percussive,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1600,
        durationMs: 22,
        gain: 1.0,
        character: SynthCharacter.percussive,
      ),
      // Two-part and much longer than a click, so it never reads as a beat.
      exerciseTargetCue: SynthSound(
        frequencyHz: 660,
        secondFrequencyHz: 990,
        durationMs: 90,
        decay: 8,
        character: SynthCharacter.soft,
      ),
      // Lower and longer still: a section ending is a bigger event.
      sectionTargetCue: SynthSound(
        frequencyHz: 440,
        secondFrequencyHz: 440,
        durationMs: 120,
        gapMs: 60,
        decay: 6,
        character: SynthCharacter.soft,
      ),
    ),
  );
}
