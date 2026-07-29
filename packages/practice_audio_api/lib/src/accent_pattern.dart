/// Whether a beat is accented.
enum BeatAccent { regular, accent }

/// Which beats of a repeating cycle are accented.
///
/// The engine schedules exactly what this says. It must **never** compute
/// accents itself — `beatIndex % beatsPerBar` would hard-code 4/4 thinking and
/// make irregular patterns impossible without changing the engine.
///
/// ```dart
/// AccentPattern.firstOfBar(4);                 // [accent, regular, regular, regular]
/// AccentPattern([accent, regular, accent, regular, regular]); // 5/8 grouped 2+3
/// AccentPattern.none();                        // no accents at all
/// ```
class AccentPattern {
  const AccentPattern(this.beats);

  /// Accent on the first beat of a bar of [beatsPerBar].
  factory AccentPattern.firstOfBar(int beatsPerBar) {
    final count = beatsPerBar < 1 ? 1 : beatsPerBar;
    return AccentPattern([
      BeatAccent.accent,
      for (var i = 1; i < count; i++) BeatAccent.regular,
    ]);
  }

  /// Every beat regular — a flat click with no accent.
  factory AccentPattern.none() => const AccentPattern([BeatAccent.regular]);

  final List<BeatAccent> beats;

  int get length => beats.length;

  bool get isValid => beats.isNotEmpty;

  bool get hasAccent => beats.contains(BeatAccent.accent);

  /// The accent for a beat index, wrapping at the end of the pattern.
  ///
  /// Wrapping is what makes a five-beat pattern repeat correctly against an
  /// unbounded beat counter.
  BeatAccent accentAt(int beatIndex) {
    if (beats.isEmpty) return BeatAccent.regular;
    final index = beatIndex % beats.length;
    return beats[index < 0 ? index + beats.length : index];
  }

  bool isAccented(int beatIndex) => accentAt(beatIndex) == BeatAccent.accent;

  /// Wire form: a list of ints, 1 for accent and 0 for regular.
  ///
  /// Ints rather than strings keep the payload small for patterns that could
  /// grow long, and `StandardMessageCodec` transmits `List<int>` natively.
  List<int> toWire() =>
      beats.map((b) => b == BeatAccent.accent ? 1 : 0).toList();

  /// Rebuilds from wire form. Returns null for anything empty or malformed, so
  /// a bad payload falls back rather than producing a silent metronome.
  static AccentPattern? fromWire(Object? wire) {
    if (wire is! List || wire.isEmpty) return null;
    final beats = <BeatAccent>[];
    for (final value in wire) {
      if (value is! int) return null;
      beats.add(value == 1 ? BeatAccent.accent : BeatAccent.regular);
    }
    return AccentPattern(beats);
  }

  @override
  bool operator ==(Object other) {
    if (other is! AccentPattern || other.beats.length != beats.length) {
      return false;
    }
    for (var i = 0; i < beats.length; i++) {
      if (other.beats[i] != beats[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(beats);

  @override
  String toString() =>
      'AccentPattern(${beats.map((b) => b == BeatAccent.accent ? 'A' : '.').join()})';
}
