import 'package:practice_core/practice_core.dart';

/// Conversions between domain types and their stored representations.
///
/// Kept in one file so the storage conventions are stated once and cannot
/// drift apart between repositories.

/// Microseconds since the Unix epoch, always UTC.
int toStoredTime(DateTime value) => value.toUtc().microsecondsSinceEpoch;

DateTime fromStoredTime(int value) =>
    DateTime.fromMicrosecondsSinceEpoch(value, isUtc: true);

int toStoredDuration(Duration value) => value.inMicroseconds;

Duration fromStoredDuration(int value) => Duration(microseconds: value);

/// `yyyymmdd`, so date filtering is an indexed integer comparison rather than
/// string or timestamp arithmetic.
int toDayKey(DateTime localDate) =>
    localDate.year * 10000 + localDate.month * 100 + localDate.day;

DateTime fromDayKey(int key) =>
    DateTime.utc(key ~/ 10000, (key % 10000) ~/ 100, key % 100);

/// Enum storage uses `name`, so a stored value stays readable in raw SQL.
AttemptOutcome outcomeFromName(String name) => AttemptOutcome.values.firstWhere(
      (value) => value.name == name,
      orElse: () => AttemptOutcome.unrated,
    );

SessionCompletionStatus sessionStatusFromName(String name) =>
    SessionCompletionStatus.values.firstWhere(
      (value) => value.name == name,
      orElse: () => SessionCompletionStatus.partial,
    );

SectionRunStatus sectionStatusFromName(String name) =>
    SectionRunStatus.values.firstWhere(
      (value) => value.name == name,
      orElse: () => SectionRunStatus.partial,
    );

SectionCompletionMode completionModeFromName(String name) =>
    SectionCompletionMode.values.firstWhere(
      (value) => value.name == name,
      // Manual is the product default; an unreadable value must not silently
      // opt the user into automation.
      orElse: () => SectionCompletionMode.manual,
    );

/// Rebuilds a policy from four nullable columns.
///
/// All-or-none: a partially populated policy describes nothing, so anything
/// short of all four reads as "no progression".
TempoProgressionPolicy? policyFromColumns({
  required int? startBpm,
  required int? targetBpm,
  required int? incrementBpm,
  required int? cleanAttemptsRequired,
}) {
  if (startBpm == null ||
      targetBpm == null ||
      incrementBpm == null ||
      cleanAttemptsRequired == null) {
    return null;
  }
  return TempoProgressionPolicy(
    startBpm: startBpm,
    targetBpm: targetBpm,
    incrementBpm: incrementBpm,
    cleanAttemptsRequired: cleanAttemptsRequired,
  );
}

/// Thrown when a caller supplies a progression policy that is partially
/// populated. Storing it would produce a policy neither the exercise nor the
/// slot author intended.
class PartialProgressionPolicyException implements Exception {
  const PartialProgressionPolicyException(this.message);
  final String message;

  @override
  String toString() => 'PartialProgressionPolicyException: $message';
}
