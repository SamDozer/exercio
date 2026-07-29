import 'package:flutter/widgets.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

import 'tokens/color_tokens.dart';
import 'tokens/component_tokens.dart';
import 'tokens/layout_tokens.dart';
import 'tokens/practice_tokens.dart';
import 'tokens/typography_tokens.dart';

/// Every visual decision a theme can make.
@immutable
class VisualProfile {
  const VisualProfile({
    required this.colors,
    required this.typography,
    required this.spacing,
    required this.shapes,
    required this.components,
    required this.timer,
    required this.progress,
    required this.navigation,
    required this.states,
    required this.decorative,
    this.ergonomics = const ErgonomicTokens(),
  });

  final ColorTokens colors;
  final TypographyTokens typography;
  final SpacingTokens spacing;
  final ShapeTokens shapes;
  final ComponentTokens components;
  final TimerTokens timer;
  final ProgressTokens progress;
  final NavigationTokens navigation;
  final StateTokens states;
  final DecorativeTokens decorative;

  /// Floors no theme may go below.
  final ErgonomicTokens ergonomics;
}

/// Identity and artwork for a theme.
///
/// Branding affects nothing in `practice_core`: not session state, not the
/// database, not timing, not history, not metronome semantics.
@immutable
class BrandingProfile {
  const BrandingProfile({
    required this.themeId,
    required this.displayName,
    required this.shortDescription,
    this.logoAsset,
    this.markAsset,
    this.heroArtwork,
    this.backgroundArtwork,
    this.iconTreatment = IconTreatment.outlined,
    this.decorativeAssets = const [],
  });

  final String themeId;
  final String displayName;
  final String shortDescription;

  /// All artwork must be original. Aesthetic references inform direction only;
  /// no album art, artist photography, or official logos are ever shipped.
  final String? logoAsset;
  final String? markAsset;
  final String? heroArtwork;
  final String? backgroundArtwork;
  final List<String> decorativeAssets;

  final IconTreatment iconTreatment;
}

/// How icons are drawn across a theme.
enum IconTreatment { outlined, filled, sharp, rounded }

/// A theme's sound identity — data only.
///
/// Exactly four semantic roles. No playback logic lives here or anywhere else
/// in the theme layer; Stage 5 productionises playback and consumes these.
@immutable
class AudioProfile {
  const AudioProfile({
    required this.regularBeat,
    required this.accentedBeat,
    required this.exerciseTargetCue,
    required this.sectionTargetCue,
  });

  final SoundSource regularBeat;
  final SoundSource accentedBeat;

  /// Must stay clearly distinguishable from [sectionTargetCue]: they mean
  /// different things and a guitarist must tell them apart while playing.
  final SoundSource exerciseTargetCue;
  final SoundSource sectionTargetCue;

  /// The mapping the app hands to the audio engine.
  Map<AudioCueId, SoundSource> get byCueId => {
        AudioCueId.regularBeat: regularBeat,
        AudioCueId.accentedBeat: accentedBeat,
        AudioCueId.exerciseTargetCue: exerciseTargetCue,
        AudioCueId.sectionTargetCue: sectionTargetCue,
      };

  SoundSource sourceFor(AudioCueId id) => byCueId[id]!;
}

/// A complete theme: how the app looks, what it is called, and how it sounds.
///
/// Adding a theme is a data addition. No feature widget changes, and no widget
/// may branch on [BrandingProfile.themeId] to decide layout or behaviour.
@immutable
class PracticeTheme {
  const PracticeTheme({
    required this.visual,
    required this.branding,
    required this.audio,
    required this.brightness,
  });

  final VisualProfile visual;
  final BrandingProfile branding;
  final AudioProfile audio;

  /// Drives system chrome and Material defaults only.
  final Brightness brightness;

  String get id => branding.themeId;
  String get displayName => branding.displayName;
}
