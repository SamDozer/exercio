import 'package:drift/native.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

/// A fresh in-memory database per test. No file, no cleanup, no shared state.
PracticeDatabase newTestDatabase() =>
    PracticeDatabase(NativeDatabase.memory());

final DateTime testNow = DateTime.utc(2026, 7, 29, 12);

Lifecycle testLifecycle() => Lifecycle.initial(testNow);

Exercise testExercise({
  String id = 'ex-1',
  String name = 'Alternate Picking',
  int? defaultBpm,
  int? targetBpm,
  Duration? defaultFocusDuration,
  String? defaultTuningLabel,
  TempoProgressionPolicy? defaultProgression,
}) =>
    Exercise(
      id: id,
      name: name,
      defaultBpm: defaultBpm,
      targetBpm: targetBpm,
      defaultFocusDuration: defaultFocusDuration,
      defaultTuningLabel: defaultTuningLabel,
      defaultProgression: defaultProgression,
      lifecycle: testLifecycle(),
    );

SessionTemplate testTemplate({
  String id = 'tpl-1',
  String name = 'Normal Practice',
}) =>
    SessionTemplate(id: id, name: name, lifecycle: testLifecycle());

SectionTemplate testSection({
  String id = 'sec-1',
  String sessionTemplateId = 'tpl-1',
  String name = 'Technique',
  Duration plannedDuration = const Duration(minutes: 30),
  int position = 0,
}) =>
    SectionTemplate(
      id: id,
      sessionTemplateId: sessionTemplateId,
      name: name,
      plannedDuration: plannedDuration,
      position: position,
      lifecycle: testLifecycle(),
    );

ExerciseSlot testSlot({
  String id = 'slot-1',
  String sectionTemplateId = 'sec-1',
  String exerciseId = 'ex-1',
  int position = 0,
  int? bpmOverride,
  Duration? focusTargetDuration,
  String? tuningOverride,
  TempoProgressionPolicy? progressionOverride,
}) =>
    ExerciseSlot(
      id: id,
      sectionTemplateId: sectionTemplateId,
      exerciseId: exerciseId,
      position: position,
      bpmOverride: bpmOverride,
      focusTargetDuration: focusTargetDuration,
      tuningOverride: tuningOverride,
      progressionOverride: progressionOverride,
      lifecycle: testLifecycle(),
    );

SessionRun testRun({
  String id = 'run-1',
  String? templateId = 'tpl-1',
  DateTime? startedAt,
  DateTime? localDate,
}) =>
    SessionRun(
      id: id,
      templateId: templateId,
      templateNameSnapshot: 'Normal Practice',
      startedAtUtc: startedAt ?? testNow,
      endedAtUtc: (startedAt ?? testNow).add(const Duration(minutes: 75)),
      practiceLocalDate: localDate ?? DateTime.utc(2026, 7, 29),
      timezoneOffsetMinutes: 180,
      plannedDuration: const Duration(minutes: 75),
      activeDuration: const Duration(minutes: 70),
      pausedDuration: const Duration(minutes: 5),
      completionStatus: SessionCompletionStatus.completed,
    );

SectionRun testSectionRun({
  String id = 'sr-1',
  String sessionRunId = 'run-1',
  int position = 0,
}) =>
    SectionRun(
      id: id,
      sessionRunId: sessionRunId,
      sectionTemplateId: 'sec-1',
      sectionNameSnapshot: 'Technique',
      position: position,
      plannedDuration: const Duration(minutes: 30),
      activeDuration: const Duration(minutes: 31),
      pausedDuration: Duration.zero,
      status: SectionRunStatus.completed,
    );

ExerciseAttempt testAttempt({
  String id = 'att-1',
  String sessionRunId = 'run-1',
  String sectionRunId = 'sr-1',
  String? exerciseId = 'ex-1',
  String? exerciseSlotId = 'slot-1',
  String name = 'Alternate Picking',
  int? bpmUsed = 120,
  String? tuningSnapshot = 'Drop D',
  DateTime? startedAt,
}) =>
    ExerciseAttempt(
      id: id,
      sessionRunId: sessionRunId,
      sectionRunId: sectionRunId,
      exerciseId: exerciseId,
      exerciseSlotId: exerciseSlotId,
      exerciseNameSnapshot: name,
      targetDuration: const Duration(minutes: 10),
      activeDuration: const Duration(minutes: 12),
      pausedDuration: Duration.zero,
      bpmUsed: bpmUsed,
      targetBpm: 160,
      tuningSnapshot: tuningSnapshot,
      startedAtUtc: startedAt ?? testNow,
      endedAtUtc: (startedAt ?? testNow).add(const Duration(minutes: 12)),
    );
