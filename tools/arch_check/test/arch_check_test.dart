import 'package:arch_check/arch_check.dart';
import 'package:test/test.dart';

void main() {
  group('practice_core', () {
    test('rejects a dependency on flutter', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'flutter'},
      );
      expect(violations, ['practice_core must not depend on flutter']);
    });

    test('rejects flutter_test even as a dev dependency', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {},
        devDependencies: {'flutter_test'},
      );
      expect(violations, ['practice_core must not depend on flutter_test']);
    });

    test('rejects a dependency on practice_audio_api', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'practice_audio_api'},
      );
      expect(violations, ['practice_core must not depend on practice_audio_api']);
    });

    test('rejects a workspace package even as a dev dependency', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {},
        devDependencies: {'practice_data'},
      );
      expect(violations, ['practice_core must not depend on practice_data']);
    });

    test('rejects a runtime dependency outside the allowlist', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'http'},
      );
      expect(violations, ['practice_core must not depend on http']);
    });

    test('accepts allowlisted runtime dependencies', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'meta', 'collection', 'uuid'},
      );
      expect(violations, isEmpty);
    });

    test('allows unlisted dev-only tooling, which never reaches consumers', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'meta'},
        devDependencies: {'lints', 'test'},
      );
      expect(violations, isEmpty);
    });
  });

  group('practice_data', () {
    test('accepts a dependency on practice_core', () {
      final violations = findViolations(
        packageName: 'practice_data',
        dependencies: {'practice_core', 'drift'},
      );
      expect(violations, isEmpty);
    });

    test('rejects a dependency on practice_audio_api', () {
      final violations = findViolations(
        packageName: 'practice_data',
        dependencies: {'practice_audio_api'},
      );
      expect(violations, ['practice_data must not depend on practice_audio_api']);
    });
  });

  group('practice_audio_api', () {
    test('rejects a dependency on practice_core', () {
      final violations = findViolations(
        packageName: 'practice_audio_api',
        dependencies: {'practice_core'},
      );
      expect(violations, ['practice_audio_api must not depend on practice_core']);
    });

    test('rejects a dependency on flutter', () {
      final violations = findViolations(
        packageName: 'practice_audio_api',
        dependencies: {'flutter'},
      );
      expect(violations, ['practice_audio_api must not depend on flutter']);
    });
  });

  group('practice_audio_android', () {
    test('accepts practice_audio_api and flutter', () {
      final violations = findViolations(
        packageName: 'practice_audio_android',
        dependencies: {'practice_audio_api', 'flutter'},
        devDependencies: {'flutter_test', 'lints'},
      );
      expect(violations, isEmpty);
    });

    test('rejects a dependency on practice_data', () {
      final violations = findViolations(
        packageName: 'practice_audio_android',
        dependencies: {'practice_data'},
      );
      expect(
        violations,
        ['practice_audio_android must not depend on practice_data'],
      );
    });
  });

  group('guitar_practice_app', () {
    test('accepts every workspace package', () {
      final violations = findViolations(
        packageName: 'guitar_practice_app',
        dependencies: {
          'practice_core',
          'practice_data',
          'practice_audio_api',
          'practice_audio_android',
          'flutter',
        },
        devDependencies: {'flutter_test', 'lints'},
      );
      expect(violations, isEmpty);
    });
  });

  test('unknown packages are not policed', () {
    final violations = findViolations(
      packageName: 'some_future_package',
      dependencies: {'anything'},
    );
    expect(violations, isEmpty);
  });
}
