import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';

void main() {
  group('registration', () {
    test('all six themes are registered', () {
      expect(ThemeRegistry.all, hasLength(6));
    });

    test('the required ids are present', () {
      expect(ThemeRegistry.ids, containsAll(<String>[
        'studio_dark',
        'prism_echo',
        'alien_velocity',
        'handmade_dream',
        'practice_cartridge',
        'memento_chrome',
      ]));
    });

    test('ids are unique', () {
      expect(ThemeRegistry.ids.toSet(), hasLength(ThemeRegistry.all.length));
    });

    test('display names are unique and non-empty', () {
      final names = ThemeRegistry.all.map((t) => t.displayName).toList();
      expect(names.toSet(), hasLength(names.length));
      expect(names.every((n) => n.trim().isNotEmpty), isTrue);
    });

    test('studio_dark is the default', () {
      expect(ThemeRegistry.defaultThemeId, 'studio_dark');
      expect(ThemeRegistry.defaultTheme.id, 'studio_dark');
    });
  });

  group('resolve', () {
    test('a valid id resolves to the matching theme', () {
      for (final id in ThemeRegistry.ids) {
        expect(ThemeRegistry.resolve(id).id, id);
      }
    });

    test('null falls back to studio_dark', () {
      expect(ThemeRegistry.resolve(null).id, 'studio_dark');
    });

    test('empty falls back to studio_dark', () {
      expect(ThemeRegistry.resolve('').id, 'studio_dark');
    });

    test('whitespace falls back to studio_dark', () {
      expect(ThemeRegistry.resolve('   ').id, 'studio_dark');
    });

    test('an unknown id falls back to studio_dark', () {
      expect(ThemeRegistry.resolve('does_not_exist').id, 'studio_dark');
    });

    test('a retired id falls back rather than crashing', () {
      // A user whose stored theme was removed in an update must still get a
      // working app, not an exception on launch.
      expect(
        () => ThemeRegistry.resolve('theme_removed_in_v2'),
        returnsNormally,
      );
      expect(ThemeRegistry.resolve('theme_removed_in_v2').id, 'studio_dark');
    });

    test('isRegistered distinguishes known from unknown', () {
      expect(ThemeRegistry.isRegistered('prism_echo'), isTrue);
      expect(ThemeRegistry.isRegistered('nope'), isFalse);
      expect(ThemeRegistry.isRegistered(null), isFalse);
    });
  });
}
