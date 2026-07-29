/// A playable sound identity.
///
/// Distinct from `practice_core`'s `PracticeCue`, which describes what happened
/// in practice terms. The app maps one onto the other, which is why
/// `practice_core` never depends on this package.
enum AudioCueId {
  /// Every beat that is not the first of the bar.
  regularBeat,

  /// The first beat of the bar, when a bar length is configured.
  accentedBeat,

  /// An exercise focus target was reached. Advisory only.
  exerciseTargetCue,

  /// A section target was reached. Advisory only.
  sectionTargetCue,
}
