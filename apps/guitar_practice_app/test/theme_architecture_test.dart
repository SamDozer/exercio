import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Source-level architecture rules for the theme layer.
///
/// These are cheap greps, but they catch exactly the drift that erodes a theme
/// system: a colour literal inlined into a widget "just this once", a font
/// family hard-coded, or a screen branching on the active theme.
void main() {
  final appLib = Directory('lib');
  final featureDirs = ['lib/harness'];
  final themeDir = Directory('lib/theme');

  List<File> dartFilesIn(String path) {
    final dir = Directory(path);
    if (!dir.existsSync()) return [];
    return dir
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .toList();
  }

  test('the theme layer exists where expected', () {
    expect(appLib.existsSync(), isTrue);
    expect(themeDir.existsSync(), isTrue);
  });

  test('feature code declares no font families', () {
    for (final dir in featureDirs) {
      for (final file in dartFilesIn(dir)) {
        expect(
          file.readAsStringSync(),
          isNot(contains('fontFamily:')),
          reason: '${file.path} must take typography from theme tokens',
        );
      }
    }
  });

  test('feature code declares no raw colour literals', () {
    final literal = RegExp(r'Color\(0x');
    for (final dir in featureDirs) {
      for (final file in dartFilesIn(dir)) {
        expect(
          literal.hasMatch(file.readAsStringSync()),
          isFalse,
          reason: '${file.path} must take colours from theme tokens',
        );
      }
    }
  });

  test('feature code never branches on a theme id', () {
    // The whole point of the token layer: a screen may not know which theme is
    // active, so it cannot special-case one.
    final ids = [
      'studio_dark',
      'prism_echo',
      'alien_velocity',
      'handmade_dream',
      'practice_cartridge',
      'memento_chrome',
    ];
    for (final dir in featureDirs) {
      for (final file in dartFilesIn(dir)) {
        final source = file.readAsStringSync();
        for (final id in ids) {
          expect(
            source.contains("== '$id'"),
            isFalse,
            reason: '${file.path} compares against the theme id $id',
          );
          expect(
            source.contains("case '$id'"),
            isFalse,
            reason: '${file.path} switches on the theme id $id',
          );
        }
      }
    }
  });

  test('the theme layer defines no domain or persistence behaviour', () {
    final forbidden = [
      'SessionState',
      'reduce(',
      'PracticeDatabase',
      'drift',
      'AudioTrack',
      'MethodChannel',
    ];
    for (final file in dartFilesIn('lib/theme')) {
      final source = file.readAsStringSync();
      for (final term in forbidden) {
        expect(
          source.contains(term),
          isFalse,
          reason: '${file.path} must not reference $term — themes style '
              'features, they do not implement them',
        );
      }
    }
  });

  test('the theme layer never mentions practice content', () {
    // Themes style features; they must have no relationship to what is being
    // practised. 'Triads' or 'Ear Training' appearing here would be a leak.
    final content = ['Triads', 'Ear Training', 'Sight Reading', 'Pentatonic'];
    for (final file in dartFilesIn('lib/theme')) {
      final source = file.readAsStringSync();
      for (final term in content) {
        expect(source.contains(term), isFalse,
            reason: '${file.path} couples a theme to practice content');
      }
    }
  });

  test('practice_core carries no theme implementation', () {
    final core = Directory('../../packages/practice_core/lib');
    if (!core.existsSync()) return;

    final files = core
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'));

    for (final file in files) {
      final source = file.readAsStringSync();
      expect(source.contains('PracticeTheme'), isFalse,
          reason: '${file.path} must stay unaware of the theme layer');
      expect(source.contains('package:flutter'), isFalse,
          reason: '${file.path} must stay pure Dart');
    }
  });
}
