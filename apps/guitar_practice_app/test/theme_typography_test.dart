import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:yaml/yaml.dart' as yaml;

/// The font family each theme is expected to resolve to, per semantic role.
///
/// Asserting the *resolved* families — not merely that a string appears in
/// configuration — is what proves typography genuinely changes with the theme.
const _expected = <String, Map<String, String>>{
  'studio_dark': {
    'display': 'Manrope',
    'body': 'Manrope',
    'numeric': 'Space Grotesk',
  },
  'prism_echo': {
    'display': 'Cormorant',
    'body': 'Space Grotesk',
    'numeric': 'Space Grotesk',
  },
  'alien_velocity': {
    'display': 'Orbitron',
    'heading': 'Rajdhani',
    'body': 'Space Grotesk',
    'numeric': 'Space Grotesk',
  },
  'handmade_dream': {
    'display': 'Space Grotesk',
    'body': 'Manrope',
    'numeric': 'Space Grotesk',
  },
  'practice_cartridge': {
    'display': 'Press Start 2P',
    'body': 'Manrope',
    'numeric': 'Press Start 2P',
  },
  'memento_chrome': {
    'display': 'Bodoni Moda',
    'body': 'Space Grotesk',
    'numeric': 'Space Grotesk',
  },
};

void main() {
  group('bundled font files', () {
    final fontsDir = Directory('assets/fonts');

    test('every declared family has its file on disk', () {
      final pubspec = yaml.loadYaml(File('pubspec.yaml').readAsStringSync());
      final families = (pubspec['flutter']['fonts'] as yaml.YamlList);

      expect(families, isNotEmpty);

      for (final family in families) {
        for (final font in family['fonts'] as yaml.YamlList) {
          final asset = font['asset'] as String;
          expect(
            File(asset).existsSync(),
            isTrue,
            reason: '${family['family']} declares a missing file: $asset',
          );
        }
      }
    });

    test('all seven families are registered', () {
      final pubspec = yaml.loadYaml(File('pubspec.yaml').readAsStringSync());
      final names = (pubspec['flutter']['fonts'] as yaml.YamlList)
          .map((f) => f['family'] as String)
          .toSet();

      expect(names, {
        'Manrope',
        'Space Grotesk',
        'Cormorant',
        'Orbitron',
        'Bodoni Moda',
        'Rajdhani',
        'Press Start 2P',
      });
    });

    test('a licence accompanies every bundled family', () {
      final licences = Directory('${fontsDir.path}/licenses')
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last)
          .toSet();

      expect(licences, hasLength(7));
      for (final licence in licences) {
        final text = File('${fontsDir.path}/licenses/$licence')
            .readAsStringSync();
        expect(
          text,
          contains('SIL OPEN FONT LICENSE Version 1.1'),
          reason: '$licence must be OFL 1.1 to be redistributable',
        );
      }
    });

    test('no font is fetched at runtime', () {
      // Offline operation is a hard requirement, so nothing may reach for a
      // font over the network.
      final pubspec = File('pubspec.yaml').readAsStringSync();
      expect(pubspec, isNot(contains('google_fonts')));
    });
  });

  for (final theme in ThemeRegistry.all) {
    final expected = _expected[theme.id]!;

    group('${theme.displayName} typography resolves', () {
      final families = theme.visual.typography.families;

      test('to the configured display family', () {
        expect(families.display, expected['display']);
        expect(
          theme.visual.typography.displayLarge.fontFamily,
          expected['display'],
        );
      });

      test('to the configured body family across all prose roles', () {
        for (final style in theme.visual.typography.proseRoles) {
          expect(style.fontFamily, expected['body']);
        }
      });

      test('to the configured numeric family across all numeric roles', () {
        for (final style in theme.visual.typography.numericRoles) {
          expect(style.fontFamily, expected['numeric']);
        }
      });

      if (expected.containsKey('heading')) {
        test('to the configured heading family', () {
          expect(families.heading, expected['heading']);
          expect(
            theme.visual.typography.headingLarge.fontFamily,
            expected['heading'],
          );
        });
      }

      test('into ThemeData, so Material widgets inherit it too', () {
        final data = toThemeData(theme);

        expect(data.textTheme.bodyMedium?.fontFamily, expected['body']);
        expect(data.textTheme.displayLarge?.fontFamily, expected['display']);
        expect(
          data.textTheme.bodyLarge?.fontFamily,
          expected['body'],
          reason: 'the adapter must carry token families into TextTheme',
        );
      });

      test('with tabular figures preserved on numeric roles', () {
        for (final style in theme.visual.typography.numericRoles) {
          expect(
            style.fontFeatures,
            contains(const FontFeature.tabularFigures()),
          );
        }
      });
    });
  }

  test('themes genuinely differ in their display face', () {
    final displays = ThemeRegistry.all
        .map((t) => t.visual.typography.families.display)
        .toSet();
    expect(
      displays.length,
      greaterThanOrEqualTo(5),
      reason: 'typography must actually change between themes',
    );
  });

  test('a decorative face never reaches prose in any theme', () {
    for (final theme in ThemeRegistry.all) {
      final families = theme.visual.typography.families;
      if (!families.displayIsDecorative) continue;
      for (final style in theme.visual.typography.proseRoles) {
        expect(
          style.fontFamily,
          isNot(equals(families.display)),
          reason: '${theme.id} puts a decorative face into prose',
        );
      }
    }
  });

  test('the pixel face never renders long instructions', () {
    final cartridge = ThemeRegistry.resolve('practice_cartridge');
    for (final style in cartridge.visual.typography.proseRoles) {
      expect(style.fontFamily, 'Manrope');
    }
  });
}
