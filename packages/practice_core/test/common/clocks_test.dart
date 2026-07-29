import 'package:practice_core/testing.dart';
import 'package:test/test.dart';

void main() {
  group('FakeMonotonicClock', () {
    test('starts at zero and advances only when told', () async {
      final clock = FakeMonotonicClock();

      expect(await clock.elapsed(), Duration.zero);

      clock.advance(const Duration(minutes: 5));
      expect(await clock.elapsed(), const Duration(minutes: 5));

      clock.advance(const Duration(minutes: 2));
      expect(await clock.elapsed(), const Duration(minutes: 7));
    });

    test('is monotonic: it refuses to go backwards', () {
      final clock = FakeMonotonicClock()..advance(const Duration(minutes: 5));

      expect(
        () => clock.advance(const Duration(minutes: -1)),
        throwsArgumentError,
      );
    });

    test('satisfies the MonotonicClock contract', () {
      expect(FakeMonotonicClock(), isA<MonotonicClock>());
    });
  });

  group('FakeWallClock', () {
    test('returns the instant it was given', () {
      final clock = FakeWallClock(DateTime.utc(2026, 7, 27, 21, 30));

      expect(clock.nowUtc(), DateTime.utc(2026, 7, 27, 21, 30));
      expect(clock.timezoneOffsetMinutes, 0);
    });

    test('reports a configured timezone offset', () {
      final clock = FakeWallClock(
        DateTime.utc(2026, 7, 27),
        timezoneOffsetMinutes: 180,
      );

      expect(clock.timezoneOffsetMinutes, 180);
    });

    test('satisfies the WallClock contract', () {
      expect(FakeWallClock(DateTime.utc(2026)), isA<WallClock>());
    });
  });
}
