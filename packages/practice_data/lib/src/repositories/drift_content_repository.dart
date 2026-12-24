import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';
import 'package:uuid/uuid.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

/// Drift-backed editable content.
///
/// Every delete is soft: rows stay so that history referencing them remains
/// readable. Queries filter deleted rows by default.
class DriftContentRepository implements ContentRepository {
  DriftContentRepository(this._db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final PracticeDatabase _db;
  final Uuid _uuid;

  String _newId() => _uuid.v4();

  // --- session templates ---------------------------------------------------

  @override
  Future<List<SessionTemplate>> listSessionTemplates() async {
    final rows = await (_db.select(_db.sessionTemplates)
          ..where((t) => t.deletedAtUtc.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return rows.map(_toSessionTemplate).toList();
  }

  @override
  Future<SessionTemplate?> findSessionTemplate(String id) async {
    final row = await (_db.select(_db.sessionTemplates)
          ..where((t) => t.id.equals(id) & t.deletedAtUtc.isNull()))
        .getSingleOrNull();
    return row == null ? null : _toSessionTemplate(row);
  }

  @override
  Future<SessionTemplate> saveSessionTemplate(SessionTemplate template) async {
    final id = template.id.isEmpty ? _newId() : template.id;
    await _db.into(_db.sessionTemplates).insertOnConflictUpdate(
          SessionTemplatesCompanion.insert(
            id: id,
            name: template.name,
            description: Value(template.description),
            createdAtUtc: toStoredTime(template.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(template.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              template.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(template.lifecycle.deletedAtUtc!),
            ),
            revision: Value(template.lifecycle.revision),
          ),
        );
    return (await findSessionTemplate(id))!;
  }

  @override
  Future<void> softDeleteSessionTemplate(String id, DateTime nowUtc) =>
      (_db.update(_db.sessionTemplates)..where((t) => t.id.equals(id))).write(
        SessionTemplatesCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
          revision: const Value.absent(),
        ),
      );

  // --- sections ------------------------------------------------------------

  @override
  Future<List<SectionTemplate>> listSections(String sessionTemplateId) async {
    final rows = await (_db.select(_db.sectionTemplates)
          ..where((t) =>
              t.sessionTemplateId.equals(sessionTemplateId) &
              t.deletedAtUtc.isNull())
          ..orderBy([
            (t) => OrderingTerm.asc(t.position),
            // Older versions could store the same position twice.
            (t) => OrderingTerm.asc(t.createdAtUtc),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
    return rows.map(_toSection).toList();
  }

  @override
  Future<SectionTemplate> saveSection(SectionTemplate section) async {
    final id = section.id.isEmpty ? _newId() : section.id;
    await _db.into(_db.sectionTemplates).insertOnConflictUpdate(
          SectionTemplatesCompanion.insert(
            id: id,
            sessionTemplateId: section.sessionTemplateId,
            name: section.name,
            plannedDurationUs: toStoredDuration(section.plannedDuration),
            catalogCategoryId: Value(section.catalogCategoryId),
            catalogTopicId: Value(section.catalogTopicId),
            position: section.position,
            description: Value(section.description),
            notes: Value(section.notes),
            createdAtUtc: toStoredTime(section.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(section.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              section.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(section.lifecycle.deletedAtUtc!),
            ),
            revision: Value(section.lifecycle.revision),
          ),
        );
    final saved = await (_db.select(_db.sectionTemplates)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    return _toSection(saved);
  }

  @override
  Future<void> softDeleteSection(String id, DateTime nowUtc) =>
      (_db.update(_db.sectionTemplates)..where((t) => t.id.equals(id))).write(
        SectionTemplatesCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
        ),
      );

  @override
  Future<void> reorderSections(
    String sessionTemplateId,
    List<String> orderedSectionIds,
    DateTime nowUtc,
  ) async {
    await _db.transaction(() async {
      for (var index = 0; index < orderedSectionIds.length; index++) {
        await (_db.update(_db.sectionTemplates)
              ..where((t) =>
                  t.id.equals(orderedSectionIds[index]) &
                  t.sessionTemplateId.equals(sessionTemplateId)))
            .write(
          SectionTemplatesCompanion(
            position: Value(index),
            updatedAtUtc: Value(toStoredTime(nowUtc)),
          ),
        );
      }
    });
  }

  // --- exercises -----------------------------------------------------------

  @override
  Future<List<Exercise>> listExercises() async {
    final rows = await (_db.select(_db.exercises)
          ..where((t) => t.deletedAtUtc.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return rows.map(_toExercise).toList();
  }

  @override
  Future<Exercise?> findExercise(String id) async {
    final row = await (_db.select(_db.exercises)
          ..where((t) => t.id.equals(id) & t.deletedAtUtc.isNull()))
        .getSingleOrNull();
    return row == null ? null : _toExercise(row);
  }

  @override
  Future<Exercise> saveExercise(Exercise exercise) async {
    _requireWholePolicy(exercise.defaultProgression, 'Exercise.defaultProgression');
    // Rejected rather than clamped: a difficulty of 9 is a caller bug, and
    // silently storing 5 would hide it.
    if (!Exercise.isValidDifficulty(exercise.difficulty)) {
      throw ArgumentError.value(
        exercise.difficulty,
        'difficulty',
        'Difficulty must be null or 1..5',
      );
    }
    if (!Exercise.isValidVideoUrl(exercise.videoUrl)) {
      throw ArgumentError.value(
        exercise.videoUrl,
        'videoUrl',
        'Video reference must be null or an http(s) URL',
      );
    }
    final id = exercise.id.isEmpty ? _newId() : exercise.id;
    final policy = exercise.defaultProgression;

    await _db.into(_db.exercises).insertOnConflictUpdate(
          ExercisesCompanion.insert(
            id: id,
            name: exercise.name,
            description: Value(exercise.description),
            instructions: Value(exercise.instructions),
            defaultBpm: Value(exercise.defaultBpm),
            targetBpm: Value(exercise.targetBpm),
            defaultFocusDurationUs: Value(
              exercise.defaultFocusDuration == null
                  ? null
                  : toStoredDuration(exercise.defaultFocusDuration!),
            ),
            defaultTuningLabel: Value(exercise.defaultTuningLabel),
            difficulty: Value(exercise.difficulty),
            videoUrl: Value(exercise.videoUrl),
            videoLabel: Value(exercise.videoLabel),
            progressionStartBpm: Value(policy?.startBpm),
            progressionTargetBpm: Value(policy?.targetBpm),
            progressionIncrementBpm: Value(policy?.incrementBpm),
            progressionCleanAttemptsRequired:
                Value(policy?.cleanAttemptsRequired),
            createdAtUtc: toStoredTime(exercise.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(exercise.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              exercise.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(exercise.lifecycle.deletedAtUtc!),
            ),
            revision: Value(exercise.lifecycle.revision),
          ),
        );
    final saved =
        await (_db.select(_db.exercises)..where((t) => t.id.equals(id)))
            .getSingle();
    return _toExercise(saved);
  }

  @override
  Future<void> softDeleteExercise(String id, DateTime nowUtc) =>
      (_db.update(_db.exercises)..where((t) => t.id.equals(id))).write(
        ExercisesCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
        ),
      );

  // --- slots ---------------------------------------------------------------

  @override
  Future<List<ExerciseSlot>> listSlots(String sectionTemplateId) async {
    final rows = await (_db.select(_db.exerciseSlots)
          ..where((t) =>
              t.sectionTemplateId.equals(sectionTemplateId) &
              t.deletedAtUtc.isNull())
          ..orderBy([
            (t) => OrderingTerm.asc(t.position),
            // Older versions could store the same position twice.
            (t) => OrderingTerm.asc(t.createdAtUtc),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
    return rows.map(_toSlot).toList();
  }

  @override
  Future<ExerciseSlot> saveSlot(ExerciseSlot slot) async {
    _requireWholePolicy(slot.progressionOverride, 'ExerciseSlot.progressionOverride');
    final id = slot.id.isEmpty ? _newId() : slot.id;
    final policy = slot.progressionOverride;

    await _db.into(_db.exerciseSlots).insertOnConflictUpdate(
          ExerciseSlotsCompanion.insert(
            id: id,
            sectionTemplateId: slot.sectionTemplateId,
            exerciseId: slot.exerciseId,
            position: slot.position,
            bpmOverride: Value(slot.bpmOverride),
            targetBpmOverride: Value(slot.targetBpmOverride),
            focusTargetDurationUs: Value(
              slot.focusTargetDuration == null
                  ? null
                  : toStoredDuration(slot.focusTargetDuration!),
            ),
            tuningOverride: Value(slot.tuningOverride),
            progressionStartBpm: Value(policy?.startBpm),
            progressionTargetBpm: Value(policy?.targetBpm),
            progressionIncrementBpm: Value(policy?.incrementBpm),
            progressionCleanAttemptsRequired:
                Value(policy?.cleanAttemptsRequired),
            createdAtUtc: toStoredTime(slot.lifecycle.createdAtUtc),
            updatedAtUtc: toStoredTime(slot.lifecycle.updatedAtUtc),
            deletedAtUtc: Value(
              slot.lifecycle.deletedAtUtc == null
                  ? null
                  : toStoredTime(slot.lifecycle.deletedAtUtc!),
            ),
            revision: Value(slot.lifecycle.revision),
          ),
        );
    final saved =
        await (_db.select(_db.exerciseSlots)..where((t) => t.id.equals(id)))
            .getSingle();
    return _toSlot(saved);
  }

  @override
  Future<void> softDeleteSlot(String id, DateTime nowUtc) =>
      (_db.update(_db.exerciseSlots)..where((t) => t.id.equals(id))).write(
        ExerciseSlotsCompanion(
          deletedAtUtc: Value(toStoredTime(nowUtc)),
          updatedAtUtc: Value(toStoredTime(nowUtc)),
        ),
      );

  @override
  Future<void> reorderSlots(
    String sectionTemplateId,
    List<String> orderedSlotIds,
    DateTime nowUtc,
  ) async {
    await _db.transaction(() async {
      for (var index = 0; index < orderedSlotIds.length; index++) {
        await (_db.update(_db.exerciseSlots)
              ..where((t) =>
                  t.id.equals(orderedSlotIds[index]) &
                  t.sectionTemplateId.equals(sectionTemplateId)))
            .write(
          ExerciseSlotsCompanion(
            position: Value(index),
            updatedAtUtc: Value(toStoredTime(nowUtc)),
          ),
        );
      }
    });
  }

  // --- mapping -------------------------------------------------------------

  void _requireWholePolicy(TempoProgressionPolicy? policy, String where) {
    // The domain type already enforces all four fields, so a partial policy
    // can only arrive from hand-built data. Rejecting it here keeps the
    // all-or-none guarantee true at the storage boundary as well.
    if (policy == null) return;
    if (policy.startBpm <= 0 ||
        policy.targetBpm <= 0 ||
        policy.incrementBpm <= 0 ||
        policy.cleanAttemptsRequired <= 0) {
      throw PartialProgressionPolicyException(
        '$where must have all four positive values, or none at all',
      );
    }
  }

  Lifecycle _lifecycle(int created, int updated, int? deleted, int revision) =>
      Lifecycle(
        createdAtUtc: fromStoredTime(created),
        updatedAtUtc: fromStoredTime(updated),
        deletedAtUtc: deleted == null ? null : fromStoredTime(deleted),
        revision: revision,
      );

  SessionTemplate _toSessionTemplate(SessionTemplateRow row) => SessionTemplate(
        id: row.id,
        name: row.name,
        description: row.description,
        lifecycle: _lifecycle(
          row.createdAtUtc,
          row.updatedAtUtc,
          row.deletedAtUtc,
          row.revision,
        ),
      );

  SectionTemplate _toSection(SectionTemplateRow row) => SectionTemplate(
        id: row.id,
        sessionTemplateId: row.sessionTemplateId,
        name: row.name,
        plannedDuration: fromStoredDuration(row.plannedDurationUs),
        catalogCategoryId: row.catalogCategoryId,
        catalogTopicId: row.catalogTopicId,
        position: row.position,
        description: row.description,
        notes: row.notes,
        lifecycle: _lifecycle(
          row.createdAtUtc,
          row.updatedAtUtc,
          row.deletedAtUtc,
          row.revision,
        ),
      );

  Exercise _toExercise(ExerciseRow row) => Exercise(
        id: row.id,
        name: row.name,
        description: row.description,
        instructions: row.instructions,
        defaultBpm: row.defaultBpm,
        targetBpm: row.targetBpm,
        defaultFocusDuration: row.defaultFocusDurationUs == null
            ? null
            : fromStoredDuration(row.defaultFocusDurationUs!),
        defaultTuningLabel: row.defaultTuningLabel,
        difficulty: row.difficulty,
        videoUrl: row.videoUrl,
        videoLabel: row.videoLabel,
        defaultProgression: policyFromColumns(
          startBpm: row.progressionStartBpm,
          targetBpm: row.progressionTargetBpm,
          incrementBpm: row.progressionIncrementBpm,
          cleanAttemptsRequired: row.progressionCleanAttemptsRequired,
        ),
        lifecycle: _lifecycle(
          row.createdAtUtc,
          row.updatedAtUtc,
          row.deletedAtUtc,
          row.revision,
        ),
      );

  ExerciseSlot _toSlot(ExerciseSlotRow row) => ExerciseSlot(
        id: row.id,
        sectionTemplateId: row.sectionTemplateId,
        exerciseId: row.exerciseId,
        position: row.position,
        bpmOverride: row.bpmOverride,
        targetBpmOverride: row.targetBpmOverride,
        focusTargetDuration: row.focusTargetDurationUs == null
            ? null
            : fromStoredDuration(row.focusTargetDurationUs!),
        tuningOverride: row.tuningOverride,
        progressionOverride: policyFromColumns(
          startBpm: row.progressionStartBpm,
          targetBpm: row.progressionTargetBpm,
          incrementBpm: row.progressionIncrementBpm,
          cleanAttemptsRequired: row.progressionCleanAttemptsRequired,
        ),
        lifecycle: _lifecycle(
          row.createdAtUtc,
          row.updatedAtUtc,
          row.deletedAtUtc,
          row.revision,
        ),
      );
}
