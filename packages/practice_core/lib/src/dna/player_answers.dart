/// The guitar in the player's hands. It decides what is possible at all.
enum GuitarType {
  electric('Electric'),
  acoustic('Acoustic'),
  classical('Classical');

  const GuitarType(this.label);
  final String label;
}

/// What strikes the strings.
enum PlayedWith {
  pick('A pick'),
  fingers('Fingers'),
  both('Both, including hybrid picking');

  const PlayedWith(this.label);
  final String label;
}

/// Things the player can already do cleanly, each one checkable alone in a
/// room with a guitar.
enum CleanSkill {
  openChordChanges('Changing open chords in time'),
  barreChords('Barre chords'),
  oneScale('One scale without stopping'),
  bendsInTune('Bends in tune'),
  alternatePicking('Steady alternate picking'),
  hammerOnsPullOffs('Hammer-ons and pull-offs'),
  improvising('Improvising over a backing track'),
  wholeSong('One whole song, start to finish');

  const CleanSkill(this.label);
  final String label;
}

/// How much of the checklist is ticked. Decides tempo and difficulty.
///
/// Never shown to the player as a label: it describes the exercises, not them.
enum SkillLevel {
  starting(60, 80),
  building(72, 100),
  solid(88, 120);

  const SkillLevel(this.startBpm, this.targetBpm);
  final int startBpm;
  final int targetBpm;

  static SkillLevel forCount(int ticked) => ticked <= 2
      ? starting
      : ticked <= 5
          ? building
          : solid;
}

/// What usually ends a practice session early.
enum PracticeProblem {
  noodling('I noodle'),
  bored('I get bored'),
  unsure("I don't know what to do");

  const PracticeProblem(this.label);
  final String label;
}

/// Something with a date on it.
enum ComingUp {
  jam('A jam'),
  gig('A gig'),
  exam('An exam'),
  nothing('Nothing right now');

  const ComingUp(this.label);
  final String label;
}
