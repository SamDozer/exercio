import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

const _minute = Duration(minutes: 1);

/// Plays and rests by moving the two clocks the session has.
class _Player {
  _Player([Duration after = BreakReminder.usual])
      : reminder = BreakReminder(after) {
    reminder.observe(now: now, active: active);
  }

  final BreakReminder reminder;
  Duration now = const Duration(hours: 3);
  Duration active = Duration.zero;

  void play(Duration time, {Duration step = const Duration(seconds: 1)}) {
    for (var left = time; left > Duration.zero; left -= step) {
      now += step;
      active += step;
      reminder.observe(now: now, active: active);
    }
  }

  /// One look at the clock before and after, like a phone asleep in a pause.
  void rest(Duration time) {
    now += time;
    reminder.observe(now: now, active: active);
  }
}

void main() {
  test('due at 45 minutes and not a second sooner', () {
    final player = _Player()..play(const Duration(minutes: 44, seconds: 59));
    expect(player.reminder.isDue, isFalse);
    player.play(const Duration(seconds: 1));
    expect(player.reminder.isDue, isTrue);
  });

  test('a pause of 4:59 is not a break, one of 5:00 is', () {
    final short = _Player()
      ..play(_minute * 40)
      ..rest(const Duration(minutes: 4, seconds: 59))
      ..play(_minute * 5);
    expect(short.reminder.isDue, isTrue);

    final real = _Player()
      ..play(_minute * 40)
      ..rest(_minute * 5)
      ..play(const Duration(minutes: 44, seconds: 59));
    expect(real.reminder.isDue, isFalse);
    real.play(const Duration(seconds: 1));
    expect(real.reminder.isDue, isTrue);
  });

  test('short pauses do not add up to a break', () {
    final player = _Player();
    for (var i = 0; i < 9; i++) {
      player
        ..play(_minute * 5)
        ..rest(_minute * 3);
    }
    expect(player.reminder.isDue, isTrue);
  });

  test('a break in several looks at the clock still counts as one', () {
    final player = _Player()..play(_minute * 45);
    for (var i = 0; i < 5; i++) {
      expect(player.reminder.isDue, isTrue, reason: 'minute $i');
      player.rest(_minute);
    }
    expect(player.reminder.isDue, isFalse);
  });

  test('hands that need care get it after 25 minutes', () {
    final player = _Player(BreakReminder.gentle)
      ..play(const Duration(minutes: 24, seconds: 59));
    expect(player.reminder.isDue, isFalse);
    player.play(const Duration(seconds: 1));
    expect(player.reminder.isDue, isTrue);
  });

  test('a continued session does not count what was played before', () {
    final reminder = BreakReminder(BreakReminder.usual)
      ..observe(now: Duration.zero, active: _minute * 50);
    expect(reminder.isDue, isFalse);
  });

  group('the setting', () {
    test('is on until it is turned off, in settings from any version', () {
      expect(PracticeFields.defaults.breakReminder, isTrue);
      for (final stored in [null, '', 'targetBpm,streak']) {
        expect(PracticeFields.fromStorage(stored).breakReminder, isTrue,
            reason: '$stored');
      }
    });

    test('off survives storage, and leaves the other fields alone', () {
      for (final fields in [
        PracticeFields.defaults,
        PracticeFields.fromStorage(''),
      ]) {
        final off = fields.copyWith(breakReminder: false);
        final loaded = PracticeFields.fromStorage(off.toStorage());
        expect(loaded, off);
        expect(loaded.breakReminder, isFalse);
        expect(loaded.copyWith(breakReminder: true), fields);
      }
    });
  });
}
