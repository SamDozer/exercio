import 'package:practice_core/practice_core.dart';

/// Friendly input validation for the routine editor.
///
/// Returns a message to show the user, or null when the value is acceptable.
/// The domain remains authoritative — this exists so a mistake is caught while
/// typing rather than surfacing as a repository exception.
abstract final class RoutineValidation {
  static const int maxNameLength = 60;

  static String? routineName(String? value) => _name(value, 'Routine');

  static String? sectionName(String? value) => _name(value, 'Section');

  static String? exerciseName(String? value) => _name(value, 'Exercise');

  static String? _name(String? value, String label) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return '$label name cannot be empty';
    if (trimmed.length > maxNameLength) {
      return '$label name is too long (max $maxNameLength)';
    }
    return null;
  }

  /// Planned section duration, in minutes.
  static String? durationMinutes(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Enter a duration';
    final minutes = int.tryParse(trimmed);
    if (minutes == null) return 'Enter a whole number of minutes';
    if (minutes <= 0) return 'Duration must be more than zero';
    if (minutes > 600) return 'That is over 10 hours';
    return null;
  }

  /// An optional BPM field. Empty is allowed — BPM is optional everywhere.
  static String? optionalBpm(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final bpm = int.tryParse(trimmed);
    if (bpm == null) return 'Enter a whole number';
    if (bpm <= 0) return 'BPM must be more than zero';
    if (bpm > 400) return 'BPM must be 400 or less';
    return null;
  }

  /// An optional focus target, in minutes. Empty is allowed.
  static String? optionalMinutes(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final minutes = int.tryParse(trimmed);
    if (minutes == null) return 'Enter a whole number of minutes';
    if (minutes <= 0) return 'Must be more than zero';
    if (minutes > 600) return 'That is over 10 hours';
    return null;
  }

  /// Validates a complete progression policy.
  ///
  /// Whole-or-nothing: a policy is either fully specified and coherent, or
  /// absent. Returns null when every field is acceptable.
  static String? progression({
    required String? startBpm,
    required String? targetBpm,
    required String? incrementBpm,
    required String? cleanAttempts,
  }) {
    final start = int.tryParse(startBpm?.trim() ?? '');
    final target = int.tryParse(targetBpm?.trim() ?? '');
    final increment = int.tryParse(incrementBpm?.trim() ?? '');
    final attempts = int.tryParse(cleanAttempts?.trim() ?? '');

    if (start == null || target == null || increment == null ||
        attempts == null) {
      return 'Fill in all four progression fields';
    }
    if (start <= 0 || target <= 0) return 'Tempos must be more than zero';
    if (start > 400 || target > 400) return 'Tempos must be 400 or less';
    if (increment <= 0) return 'Increase must be more than zero';
    if (attempts <= 0) return 'Clean attempts must be at least 1';
    if (target < start) {
      return 'Target tempo cannot be below the start tempo';
    }
    return null;
  }

  /// Builds a policy from validated strings, or null if any field is unusable.
  static TempoProgressionPolicy? buildProgression({
    required String? startBpm,
    required String? targetBpm,
    required String? incrementBpm,
    required String? cleanAttempts,
  }) {
    if (progression(
          startBpm: startBpm,
          targetBpm: targetBpm,
          incrementBpm: incrementBpm,
          cleanAttempts: cleanAttempts,
        ) !=
        null) {
      return null;
    }
    return TempoProgressionPolicy(
      startBpm: int.parse(startBpm!.trim()),
      targetBpm: int.parse(targetBpm!.trim()),
      incrementBpm: int.parse(incrementBpm!.trim()),
      cleanAttemptsRequired: int.parse(cleanAttempts!.trim()),
    );
  }
}
