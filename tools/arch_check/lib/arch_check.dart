/// Enforces the package dependency direction defined in the frozen Method v6.
///
/// See `docs/superpowers/specs/2026-07-27-guitar-practice-design.md` section 1.
library;

/// Every package that participates in the workspace dependency rules.
const Set<String> workspacePackages = {
  'guitar_practice_app',
  'practice_core',
  'practice_data',
  'practice_audio_api',
  'practice_audio_android',
};

/// The rule applied to one package.
class PackageRule {
  const PackageRule({
    required this.allowedWorkspaceDeps,
    required this.allowsFlutter,
    this.allowedExternalDeps,
  });

  /// Workspace packages this package may depend on.
  final Set<String> allowedWorkspaceDeps;

  /// Whether this package may depend on the Flutter SDK.
  final bool allowsFlutter;

  /// When non-null, the only external packages permitted. When null, external
  /// dependencies are unrestricted.
  final Set<String>? allowedExternalDeps;
}

/// The dependency direction rules. Packages absent from this map are not
/// policed, so adding a package does not fail CI before its rule is written.
const Map<String, PackageRule> packageRules = {
  'practice_core': PackageRule(
    allowedWorkspaceDeps: {},
    allowsFlutter: false,
    allowedExternalDeps: {'meta', 'collection', 'uuid'},
  ),
  'practice_audio_api': PackageRule(
    allowedWorkspaceDeps: {},
    allowsFlutter: false,
  ),
  'practice_data': PackageRule(
    allowedWorkspaceDeps: {'practice_core'},
    allowsFlutter: false,
  ),
  'practice_audio_android': PackageRule(
    allowedWorkspaceDeps: {'practice_audio_api'},
    allowsFlutter: true,
  ),
  'guitar_practice_app': PackageRule(
    allowedWorkspaceDeps: {
      'practice_core',
      'practice_data',
      'practice_audio_api',
      'practice_audio_android',
    },
    allowsFlutter: true,
  ),
};

/// Returns a sorted, human-readable violation for every forbidden dependency.
///
/// Flutter and workspace edges are policed in both dependency sets: a
/// `flutter_test` dev dependency would drag Flutter into a package that must
/// stay pure, and a dev-only workspace edge still inverts the layering.
///
/// The external allowlist applies to runtime dependencies only. Dev-only
/// tooling such as `test` and `lints` never reaches consumers, so restricting
/// it would police nothing real.
List<String> findViolations({
  required String packageName,
  required Set<String> dependencies,
  Set<String> devDependencies = const {},
}) {
  final rule = packageRules[packageName];
  if (rule == null) return const [];

  final violations = <String>[];

  void checkStructural(String dependency) {
    if (dependency == 'flutter' || dependency == 'flutter_test') {
      if (!rule.allowsFlutter) {
        violations.add('$packageName must not depend on $dependency');
      }
    } else if (workspacePackages.contains(dependency) &&
        !rule.allowedWorkspaceDeps.contains(dependency)) {
      violations.add('$packageName must not depend on $dependency');
    }
  }

  for (final dependency in dependencies) {
    checkStructural(dependency);

    final isStructural = dependency == 'flutter' ||
        dependency == 'flutter_test' ||
        workspacePackages.contains(dependency);
    if (isStructural) continue;

    final allowedExternal = rule.allowedExternalDeps;
    if (allowedExternal != null && !allowedExternal.contains(dependency)) {
      violations.add('$packageName must not depend on $dependency');
    }
  }

  for (final dependency in devDependencies) {
    checkStructural(dependency);
  }

  violations.sort();
  return violations;
}
