import 'package:flutter/foundation.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

/// The metronome's voice: what a beat and an accent sound like.
///
/// **Independent of the visual theme.** Practice Cartridge with Studio Click is
/// as valid as Studio Dark with Retro. The theme still owns the target cues;
/// a pack owns the two beat sounds and nothing else.
///
/// Every pack is synthesised, so adding one costs no APK size and no sample
/// licensing.
@immutable
class MetronomeSoundPack {
  const MetronomeSoundPack({
    required this.id,
    required this.displayName,
    required this.description,
    required this.regularBeat,
    required this.accentedBeat,
  });

  final String id;
  final String displayName;
  final String description;

  final SoundSource regularBeat;
  final SoundSource accentedBeat;
}

/// Maps a stored `metronomeSoundPackId` to a pack.
///
/// Registration is the only step needed to add one: no screen changes, and no
/// branch on a pack id anywhere in the audio code.
abstract final class MetronomeSoundPacks {
  /// Neutral and unambiguous — the safe default.
  static const String defaultPackId = 'studio_click';

  static final List<MetronomeSoundPack> all = [
    const MetronomeSoundPack(
      id: defaultPackId,
      displayName: 'Studio Click',
      description: 'Clean and neutral. Cuts through an amplified guitar.',
      regularBeat: SynthSound(
        frequencyHz: 1000,
        durationMs: 28,
        gain: 0.55,
        decay: 90,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1600,
        durationMs: 32,
        gain: 0.75,
        decay: 80,
      ),
    ),
    const MetronomeSoundPack(
      id: 'wood_block',
      displayName: 'Wood Block',
      description: 'Warm and dry, like a rehearsal-room block.',
      regularBeat: SynthSound(
        frequencyHz: 820,
        durationMs: 42,
        gain: 0.6,
        decay: 55,
        character: SynthCharacter.warm,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1180,
        durationMs: 46,
        gain: 0.8,
        decay: 50,
        character: SynthCharacter.warm,
      ),
    ),
    const MetronomeSoundPack(
      id: 'digital',
      displayName: 'Digital',
      description: 'Square-edged and precise. Very easy to lock onto.',
      regularBeat: SynthSound(
        frequencyHz: 1200,
        durationMs: 24,
        gain: 0.5,
        decay: 110,
        character: SynthCharacter.digital,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1800,
        durationMs: 28,
        gain: 0.7,
        decay: 100,
        character: SynthCharacter.digital,
      ),
    ),
    const MetronomeSoundPack(
      id: 'soft_click',
      displayName: 'Soft Click',
      description: 'Quiet and low. For long sessions and late nights.',
      regularBeat: SynthSound(
        frequencyHz: 620,
        durationMs: 36,
        gain: 0.38,
        decay: 70,
        character: SynthCharacter.soft,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 880,
        durationMs: 40,
        gain: 0.52,
        decay: 65,
        character: SynthCharacter.soft,
      ),
    ),
    const MetronomeSoundPack(
      id: 'retro',
      displayName: 'Retro',
      description: 'Two-tone and chirpy, like an old drum machine.',
      regularBeat: SynthSound(
        frequencyHz: 900,
        durationMs: 22,
        gain: 0.55,
        decay: 120,
        character: SynthCharacter.digital,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 1400,
        durationMs: 22,
        secondFrequencyHz: 2100,
        gapMs: 12,
        gain: 0.7,
        decay: 120,
        character: SynthCharacter.digital,
      ),
    ),
    const MetronomeSoundPack(
      id: 'bright_attack',
      displayName: 'Bright Attack',
      description: 'Sharp and metallic. Audible over a loud amp.',
      regularBeat: SynthSound(
        frequencyHz: 1500,
        durationMs: 26,
        gain: 0.6,
        decay: 100,
        character: SynthCharacter.metallic,
      ),
      accentedBeat: SynthSound(
        frequencyHz: 2200,
        durationMs: 30,
        gain: 0.85,
        decay: 90,
        character: SynthCharacter.metallic,
      ),
    ),
  ];

  static final Map<String, MetronomeSoundPack> _byId = {
    for (final pack in all) pack.id: pack,
  };

  static MetronomeSoundPack get defaultPack => _byId[defaultPackId]!;

  /// Resolves a stored id, **never throwing**.
  ///
  /// A null, empty, unknown or retired id falls back to Studio Click, so a
  /// pack removed in an update cannot leave a user without a metronome.
  static MetronomeSoundPack resolve(String? id) {
    if (id == null || id.trim().isEmpty) return defaultPack;
    return _byId[id] ?? defaultPack;
  }

  static bool isRegistered(String? id) => id != null && _byId.containsKey(id);

  static List<String> get ids => all.map((pack) => pack.id).toList();
}
