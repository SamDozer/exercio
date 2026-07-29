/// What happened, in practice terms. NOT how it sounds.
///
/// No frequency, sample, envelope, or timbre appears anywhere in this package.
/// The app maps these onto audio identities, and the active theme decides what
/// they actually sound like.
///
/// Both cues are advisory: they announce that a target was reached and never
/// stop, switch, or advance anything.
enum PracticeCue { sectionTargetReached, exerciseTargetReached }
