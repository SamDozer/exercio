import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 30, 20);

/// The routine as text, so any difference at all changes the hash.
String _text(GuitarDNAProfile profile) {
  final draft = RoutineGenerator.generate(profile);
  return [
    draft.name,
    for (final s in draft.sections)
      '${s.categoryId}|${s.name}|${s.minutes}|${s.topicIds.join(',')}|'
          '${s.reasons.join(',')}',
  ].join('\n');
}

/// 32-bit FNV-1a.
int _hash(int seed, String text) {
  var hash = seed;
  for (final unit in text.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
  }
  return hash;
}

const _seed = 0x811C9DC5;

/// The guitarists that shipped before v0.3, with the traits they had then.
const _firstTraits = {
  'inspiration:joe-satriani': 5,
  'inspiration:steve-vai': 6,
  'inspiration:guthrie-govan': 7,
  'inspiration:tom-quayle': 6,
  'inspiration:rick-graham': 5,
  'inspiration:pat-metheny': 5,
  'inspiration:plini': 5,
  'inspiration:mateus-asato': 5,
  'inspiration:eric-johnson': 5,
  'inspiration:john-petrucci': 5,
  'inspiration:allan-holdsworth': 5,
  'inspiration:tosin-abasi': 5,
  'inspiration:andy-timmons': 5,
  'inspiration:polyphia': 5,
};

GuitarDNAProfile _profile({
  required Mission mission,
  Weakness weakness = Weakness.timing,
  DreamSkill dream = DreamSkill.playClean,
  ExperienceProfile experience = ExperienceProfile.plateaued,
  int minutes = 60,
  List<InspirationSelection> inspirations = const [],
  List<MusicalStyle> styles = const [],
}) =>
    GuitarDNAProfile(
      id: 'dna-1',
      createdAtUtc: _utc,
      updatedAtUtc: _utc,
      mission: mission,
      sessionDurationMinutes: minutes,
      daysPerWeek: 4,
      experience: experience,
      weakness: weakness,
      dreamSkill: dream,
      inspirations: inspirations,
      styles: styles,
    );

/// Recorded from v0.2.1, before the new questions existed. A player who
/// answers none of them must keep getting the routine they get today.
void main() {
  const byMission = <Mission, int>{
    Mission.techniqueUnreal: 3513759255,
    Mission.solosTellStories: 2902647128,
    Mission.ridiculousGroove: 2235499349,
    Mission.phrasingGoosebumps: 2087833356,
    Mission.fretboardInsideOut: 1487707143,
    Mission.improviseOverAnything: 1607485583,
    Mission.incredibleTone: 4059924679,
  };

  for (final mission in Mission.values) {
    test('routines for $mission are the ones v0.2.1 gave', () {
      var hash = _seed;
      for (final weakness in Weakness.values) {
        for (final dream in DreamSkill.values) {
          for (final experience in ExperienceProfile.values) {
            for (final minutes in [15, 30, 45, 60, 90]) {
              hash = _hash(
                hash,
                _text(
                  _profile(
                    mission: mission,
                    weakness: weakness,
                    dream: dream,
                    experience: experience,
                    minutes: minutes,
                  ),
                ),
              );
            }
          }
        }
      }
      expect(hash, byMission[mission]);
    });
  }

  test('routines for each guitarist and style are the ones v0.2.1 gave', () {
    var hash = _seed;
    for (final MapEntry(key: id, value: count) in _firstTraits.entries) {
      final traits = [
        for (final t in InspirationRegistry.traitsFor(id).take(count)) t.id,
      ];
      expect(traits, hasLength(count), reason: id);
      for (final mission in Mission.values) {
        for (final style in MusicalStyle.values) {
          hash = _hash(
            hash,
            _text(
              _profile(
                mission: mission,
                inspirations: [
                  InspirationSelection(inspirationId: id, traitIds: traits),
                ],
                styles: [style],
              ),
            ),
          );
        }
      }
    }
    expect(hash, 3291708436);
  });
}
