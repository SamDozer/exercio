import 'package:practice_core/practice_core.dart';

/// A fixed instant, so fixtures never depend on the wall clock.
final DateTime fixedNow = DateTime.utc(2026, 7, 27, 10, 0, 0);

Lifecycle lifecycleFixture() => Lifecycle.initial(fixedNow);

Exercise exerciseFixture({
  String id = 'ex-1',
  String name = 'Alternate Picking',
  int? defaultBpm,
  int? targetBpm,
  Duration? defaultFocusDuration,
  TempoProgressionPolicy? defaultProgression,
  String? defaultTuningLabel,
}) {
  return Exercise(
    id: id,
    name: name,
    defaultBpm: defaultBpm,
    targetBpm: targetBpm,
    defaultFocusDuration: defaultFocusDuration,
    defaultProgression: defaultProgression,
    defaultTuningLabel: defaultTuningLabel,
    lifecycle: lifecycleFixture(),
  );
}

ExerciseSlot exerciseSlotFixture({
  String id = 'slot-1',
  String sectionTemplateId = 'sec-1',
  String exerciseId = 'ex-1',
  int position = 0,
  int? bpmOverride,
  int? targetBpmOverride,
  Duration? focusTargetDuration,
  TempoProgressionPolicy? progressionOverride,
  String? tuningOverride,
}) {
  return ExerciseSlot(
    id: id,
    sectionTemplateId: sectionTemplateId,
    exerciseId: exerciseId,
    position: position,
    bpmOverride: bpmOverride,
    targetBpmOverride: targetBpmOverride,
    focusTargetDuration: focusTargetDuration,
    progressionOverride: progressionOverride,
    tuningOverride: tuningOverride,
    lifecycle: lifecycleFixture(),
  );
}

SectionTemplate sectionTemplateFixture({
  String id = 'sec-1',
  String sessionTemplateId = 'tpl-1',
  String name = 'Technique',
  Duration plannedDuration = const Duration(minutes: 20),
  int position = 0,
}) {
  return SectionTemplate(
    id: id,
    sessionTemplateId: sessionTemplateId,
    name: name,
    plannedDuration: plannedDuration,
    position: position,
    lifecycle: lifecycleFixture(),
  );
}

SessionTemplate sessionTemplateFixture({
  String id = 'tpl-1',
  String name = 'Normal Practice',
}) {
  return SessionTemplate(
    id: id,
    name: name,
    lifecycle: lifecycleFixture(),
  );
}
