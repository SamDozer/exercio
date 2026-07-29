import 'package:practice_audio_api/practice_audio_api.dart';
import 'package:test/test.dart';

void main() {
  group('regular patterns', () {
    test('firstOfBar(4) accents only the downbeat', () {
      final pattern = AccentPattern.firstOfBar(4);

      expect(pattern.length, 4);
      expect(pattern.toWire(), [1, 0, 0, 0]);
      expect(pattern.isAccented(0), isTrue);
      expect(pattern.isAccented(1), isFalse);
      expect(pattern.isAccented(2), isFalse);
      expect(pattern.isAccented(3), isFalse);
    });

    test('none() produces a flat click with no accent', () {
      final pattern = AccentPattern.none();

      expect(pattern.hasAccent, isFalse);
      for (var i = 0; i < 10; i++) {
        expect(pattern.isAccented(i), isFalse);
      }
    });

    test('firstOfBar clamps a nonsensical bar length', () {
      expect(AccentPattern.firstOfBar(0).length, 1);
      expect(AccentPattern.firstOfBar(-3).length, 1);
    });
  });

  group('arbitrary patterns', () {
    test('an irregular 5-beat pattern is representable', () {
      // 5/8 grouped 2+3 — impossible if the engine computed accents from a
      // bar length instead of reading a pattern.
      const pattern = AccentPattern([
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.regular,
      ]);

      expect(pattern.toWire(), [1, 0, 1, 0, 0]);
      expect(
        [for (var i = 0; i < 5; i++) pattern.isAccented(i)],
        [true, false, true, false, false],
      );
    });

    test('every beat may be accented', () {
      const pattern = AccentPattern([BeatAccent.accent, BeatAccent.accent]);
      expect(pattern.isAccented(0), isTrue);
      expect(pattern.isAccented(1), isTrue);
    });
  });

  group('wrapping', () {
    test('a 4-beat pattern repeats indefinitely', () {
      final pattern = AccentPattern.firstOfBar(4);

      expect(pattern.isAccented(4), isTrue);
      expect(pattern.isAccented(8), isTrue);
      expect(pattern.isAccented(400), isTrue);
      expect(pattern.isAccented(401), isFalse);
    });

    test('a 5-beat pattern wraps on 5, not on 4', () {
      const pattern = AccentPattern([
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.regular,
      ]);

      expect(pattern.isAccented(5), isTrue, reason: 'index 5 wraps to 0');
      expect(pattern.isAccented(7), isTrue, reason: 'index 7 wraps to 2');
      expect(pattern.isAccented(4), isFalse);
    });

    test('a negative index still lands inside the pattern', () {
      final pattern = AccentPattern.firstOfBar(4);
      expect(() => pattern.accentAt(-1), returnsNormally);
      expect(pattern.isAccented(-4), isTrue);
    });
  });

  group('wire form', () {
    test('round trips', () {
      const pattern = AccentPattern([
        BeatAccent.accent,
        BeatAccent.regular,
        BeatAccent.accent,
      ]);
      expect(AccentPattern.fromWire(pattern.toWire()), pattern);
    });

    test('rejects an empty or malformed payload', () {
      expect(AccentPattern.fromWire(null), isNull);
      expect(AccentPattern.fromWire(<int>[]), isNull);
      expect(AccentPattern.fromWire('nope'), isNull);
      expect(AccentPattern.fromWire([1, 'x', 0]), isNull);
    });

    test('an empty pattern is invalid rather than silently accepted', () {
      expect(const AccentPattern([]).isValid, isFalse);
      expect(const AccentPattern([]).accentAt(0), BeatAccent.regular);
    });
  });
}
