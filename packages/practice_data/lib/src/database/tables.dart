import 'package:drift/drift.dart';

// Storage conventions, applied uniformly:
//
//  * Durations      -> integer microseconds. Never strings; summing planned
//                      time must never be a parsing problem.
//  * Timestamps     -> integer microseconds since the Unix epoch, always UTC.
//  * practiceLocalDate -> integer day key `yyyymmdd`, so date queries are a
//                      cheap indexed integer comparison.
//  * Enums          -> their Dart `name`, so a stored value stays readable in
//                      a raw SQL session.
//  * Soft delete    -> `deletedAtUtc` non-null means deleted. Rows are never
//                      removed; history referencing them must stay readable.

/// Mutation metadata for editable content and user-authored text.
///
/// Machine-recorded history deliberately does NOT use this.
mixin LifecycleColumns on Table {
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  IntColumn get deletedAtUtc => integer().nullable()();
  IntColumn get revision => integer().withDefault(const Constant(1))();
}

/// A tempo progression policy, stored inline.
///
/// All four are nullable and **all-or-none**: the repository rejects a
/// partially populated policy rather than storing something meaningless.
mixin ProgressionColumns on Table {
  IntColumn get progressionStartBpm => integer().nullable()();
  IntColumn get progressionTargetBpm => integer().nullable()();
  IntColumn get progressionIncrementBpm => integer().nullable()();
  IntColumn get progressionCleanAttemptsRequired => integer().nullable()();
}

// --- content tier: mutable, soft-deletable, revisioned --------------------

@DataClassName('SessionTemplateRow')
class SessionTemplates extends Table with LifecycleColumns {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SectionTemplateRow')
@TableIndex(name: 'idx_section_templates_parent', columns: {#sessionTemplateId})
class SectionTemplates extends Table with LifecycleColumns {
  TextColumn get id => text()();
  TextColumn get sessionTemplateId => text()();

  /// Free text. Section kinds are deliberately not an enum — a user wanting
  /// 'Sight Reading' must not need a developer or a migration.
  TextColumn get name => text()();

  /// The only input to the section timer.
  IntColumn get plannedDurationUs => integer()();
  IntColumn get position => integer()();
  TextColumn get description => text().nullable()();
  TextColumn get notes => text().nullable()();

  /// Which catalog entry suggested this section, if any.
  ///
  /// Recommendation provenance, not behaviour: nothing in the app branches on
  /// it. Null is entirely normal — a custom-named section has no catalog
  /// association and never needs one. Added in v4.
  TextColumn get catalogCategoryId => text().nullable()();
  TextColumn get catalogTopicId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ExerciseRow')
class Exercises extends Table with LifecycleColumns, ProgressionColumns {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get instructions => text().nullable()();
  IntColumn get defaultBpm => integer().nullable()();
  IntColumn get targetBpm => integer().nullable()();
  IntColumn get defaultFocusDurationUs => integer().nullable()();

  /// Opaque free text: 'Standard', 'Drop D', 'D A D G A D'. Never parsed.
  TextColumn get defaultTuningLabel => text().nullable()();

  /// 1..5, descriptive only. Never an input to progression. Added in v4.
  IntColumn get difficulty => integer().nullable()();

  /// An external reference, opened in the browser. Nothing is downloaded,
  /// embedded or cached. Added in v4.
  TextColumn get videoUrl => text().nullable()();
  TextColumn get videoLabel => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ExerciseSlotRow')
@TableIndex(name: 'idx_exercise_slots_section', columns: {#sectionTemplateId})
@TableIndex(name: 'idx_exercise_slots_exercise', columns: {#exerciseId})
class ExerciseSlots extends Table with LifecycleColumns, ProgressionColumns {
  TextColumn get id => text()();
  TextColumn get sectionTemplateId => text()();
  TextColumn get exerciseId => text()();
  IntColumn get position => integer()();
  IntColumn get bpmOverride => integer().nullable()();
  IntColumn get targetBpmOverride => integer().nullable()();
  IntColumn get focusTargetDurationUs => integer().nullable()();
  TextColumn get tuningOverride => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// --- history tier: append-only, NO lifecycle columns -----------------------

@DataClassName('SessionRunRow')
@TableIndex(name: 'idx_session_runs_date', columns: {#practiceLocalDate})
class SessionRuns extends Table {
  TextColumn get id => text()();

  /// Nullable soft reference. The snapshot below keeps the row readable if the
  /// template is renamed or deleted.
  TextColumn get templateId => text().nullable()();
  TextColumn get templateNameSnapshot => text()();

  IntColumn get startedAtUtc => integer()();
  IntColumn get endedAtUtc => integer()();

  /// `yyyymmdd` in the user's local terms. Indexed: 'which days did I
  /// practise' is a query, not a scan.
  IntColumn get practiceLocalDate => integer()();
  IntColumn get timezoneOffsetMinutes => integer()();

  IntColumn get plannedDurationUs => integer()();
  IntColumn get activeDurationUs => integer()();
  IntColumn get pausedDurationUs => integer()();
  TextColumn get completionStatus => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SectionRunRow')
@TableIndex(name: 'idx_section_runs_run', columns: {#sessionRunId})
class SectionRuns extends Table {
  TextColumn get id => text()();
  TextColumn get sessionRunId => text()();
  TextColumn get sectionTemplateId => text().nullable()();
  TextColumn get sectionNameSnapshot => text()();
  IntColumn get position => integer()();
  IntColumn get plannedDurationUs => integer()();
  IntColumn get activeDurationUs => integer()();
  IntColumn get pausedDurationUs => integer()();
  TextColumn get status => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// One Start Focus -> Finish Focus cycle. Append-only.
///
/// Carries no outcome: judgement lives in [AttemptAssessments] and can be
/// edited without touching this row.
@DataClassName('ExerciseAttemptRow')
@TableIndex(
  name: 'idx_attempts_exercise_time',
  columns: {#exerciseId, #startedAtUtc},
)
@TableIndex(
  name: 'idx_attempts_slot_time',
  columns: {#exerciseSlotId, #startedAtUtc},
)
@TableIndex(name: 'idx_attempts_run', columns: {#sessionRunId})
class ExerciseAttempts extends Table {
  TextColumn get id => text()();
  TextColumn get sessionRunId => text()();
  TextColumn get sectionRunId => text()();

  /// Nullable soft reference, retained for cross-time BPM queries.
  TextColumn get exerciseId => text().nullable()();

  /// The progression context this attempt happened in.
  TextColumn get exerciseSlotId => text().nullable()();

  /// Non-null: history stays readable after content is renamed or deleted.
  TextColumn get exerciseNameSnapshot => text()();

  IntColumn get targetDurationUs => integer().nullable()();
  IntColumn get activeDurationUs => integer()();
  IntColumn get pausedDurationUs => integer()();
  IntColumn get bpmUsed => integer().nullable()();
  IntColumn get targetBpm => integer().nullable()();

  /// The tuning in force at the time, copied forward so history stays truthful.
  TextColumn get tuningSnapshot => text().nullable()();

  IntColumn get startedAtUtc => integer()();
  IntColumn get endedAtUtc => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// --- user-authored tier: mutable, soft-deletable, revisioned ---------------

@DataClassName('SessionNoteRow')
@TableIndex(name: 'idx_session_notes_run', columns: {#sessionRunId})
class SessionNotes extends Table with LifecycleColumns {
  TextColumn get id => text()();
  TextColumn get sessionRunId => text()();
  /// Column named `body`: `text` would collide with drift's own text() builder.
  TextColumn get body => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// 'What exactly did I practise?' At most one active row per attempt,
/// enforced by a partial unique index created in the migration.
@DataClassName('PracticeDetailRow')
@TableIndex(name: 'idx_practice_details_attempt', columns: {#exerciseAttemptId})
class PracticeDetails extends Table with LifecycleColumns {
  TextColumn get id => text()();
  TextColumn get exerciseAttemptId => text()();
  /// Column named `body`: `text` would collide with drift's own text() builder.
  TextColumn get body => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// 'How did it go?' The absence of an active row is exactly equivalent to
/// [AttemptOutcome.unrated].
@DataClassName('AttemptAssessmentRow')
@TableIndex(name: 'idx_assessments_attempt', columns: {#exerciseAttemptId})
class AttemptAssessments extends Table with LifecycleColumns {
  TextColumn get id => text()();
  TextColumn get exerciseAttemptId => text()();

  /// Stored as the enum's `name`.
  TextColumn get outcome => text()();

  /// Optional per-attempt ratings, 1..5. Null is normal and always allowed:
  /// an attempt recorded before these existed simply has neither. Added in v4.
  IntColumn get fatigueRating => integer().nullable()();
  IntColumn get qualityScore => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// 'What did I notice?' Distinct from a practice detail, which records what
/// was practised rather than what was observed.
@DataClassName('ObservationRow')
@TableIndex(name: 'idx_observations_exercise', columns: {#exerciseId})
@TableIndex(name: 'idx_observations_run', columns: {#sessionRunId})
class Observations extends Table with LifecycleColumns {
  TextColumn get id => text()();
  TextColumn get sessionRunId => text()();
  TextColumn get exerciseId => text().nullable()();
  TextColumn get exerciseAttemptId => text().nullable()();
  TextColumn get exerciseNameSnapshot => text()();
  /// Column named `body`: `text` would collide with drift's own text() builder.
  TextColumn get body => text()();
  IntColumn get bpmAtTime => integer().nullable()();
  IntColumn get practiceLocalDate => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// --- settings singleton ----------------------------------------------------

/// Exactly one row, id 1. A typed row rather than a key-value bag, so a typo
/// is a compile error rather than a silent default.
@DataClassName('SettingsRow')
/// Tags the user has invented, e.g. 'Fusion', 'Metal', 'Tuesday'.
///
/// [normalizedName] is unique, so 'Metal' and 'metal' are one tag rather than
/// two. Added in schema v4.
/// The player's Guitar DNA answers. At most one row.
///
/// The ANSWERS are stored; artist weight matrices are not. Presets live in
/// bundled configuration, so adjusting a recommendation never needs a
/// migration. [computedWeights] is a snapshot for reproducibility only.
@DataClassName('GuitarDnaProfileRow')
class GuitarDnaProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get mission => text()();
  IntColumn get durationMinutes => integer()();
  IntColumn get daysPerWeek => integer()();
  TextColumn get experience => text()();
  TextColumn get weakness => text()();
  TextColumn get dreamSkill => text()();
  TextColumn get generatedPathName => text().nullable()();
  TextColumn get generatedSummary => text().nullable()();

  /// Comma-separated `categoryId=score`. A cache, never the truth.
  TextColumn get computedWeights => text().nullable()();

  /// Which shape of answers this row holds, so a future question set can be
  /// read rather than discarded.
  IntColumn get profileVersion => integer().withDefault(const Constant(1))();

  // Added in schema v7. Null means the question was never answered.
  TextColumn get guitar => text().nullable()();
  TextColumn get playedWith => text().nullable()();

  /// Comma-separated names. Empty means "none of these yet", which is an
  /// answer; null is not.
  TextColumn get cleanSkills => text().nullable()();
  TextColumn get problem => text().nullable()();
  TextColumn get comingUp => text().nullable()();
  TextColumn get currentSong => text().nullable()();
  BoolColumn get backAfterBreak => boolean().nullable()();
  BoolColumn get stretchesBother => boolean().nullable()();
  TextColumn get practiceWay => text().nullable()();

  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// The inspirations chosen, in order, by stable id.
///
/// [customDisplayName] holds a typed name so a retired preset — or a guitarist
/// the app never shipped — keeps their name forever.
@DataClassName('ProfileInspirationRow')
class ProfileInspirations extends Table {
  TextColumn get profileId => text()
      .references(GuitarDnaProfiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get inspirationId => text()();
  TextColumn get customDisplayName => text().nullable()();
  IntColumn get position => integer()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, inspirationId, position};
}

/// Why each inspiration inspires them.
@DataClassName('ProfileInspirationTraitRow')
class ProfileInspirationTraits extends Table {
  TextColumn get profileId => text()
      .references(GuitarDnaProfiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get inspirationId => text()();
  TextColumn get traitId => text()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, inspirationId, traitId};
}

/// Musical worlds that pull at them. Affinities, never classifications.
@DataClassName('ProfileStyleRow')
class ProfileStyles extends Table {
  TextColumn get profileId => text()
      .references(GuitarDnaProfiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get styleId => text()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, styleId};
}

@DataClassName('PracticeTagRow')
class PracticeTags extends Table {
  TextColumn get id => text()();
  TextColumn get displayName => text()();
  TextColumn get normalizedName => text().unique()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Which exercises carry which tags.
@DataClassName('ExerciseTagRow')
class ExerciseTags extends Table {
  TextColumn get exerciseId =>
      text().references(Exercises, #id, onDelete: KeyAction.cascade)();
  TextColumn get tagId =>
      text().references(PracticeTags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {exerciseId, tagId};
}

/// Which catalog topics an exercise trains — "techniques trained".
///
/// [topicId] names a `PracticeCatalog` topic by its stable id, so the link
/// survives renaming either the exercise or the topic's display name. The
/// catalog itself is bundled code rather than rows, so there is no foreign key
/// here and none is wanted: a topic retired in a future version leaves a
/// harmless dangling id rather than deleting the user's exercise.
@DataClassName('ExerciseTopicRow')
class ExerciseTopics extends Table {
  TextColumn get exerciseId =>
      text().references(Exercises, #id, onDelete: KeyAction.cascade)();
  TextColumn get topicId => text()();

  @override
  Set<Column<Object>> get primaryKey => {exerciseId, topicId};
}

class SettingsRows extends Table {
  IntColumn get id => integer()();
  TextColumn get sectionCompletionMode => text()();
  TextColumn get themeId => text()();
  BoolColumn get keepScreenOn => boolean()();

  /// The tempo the metronome starts at, remembered between sessions.
  ///
  /// The metronome owns its own tempo: it must work with no exercise selected,
  /// in a section with no exercises, and for an exercise that carries no BPM.
  /// Added in schema v2 with a default, so an existing row upgrades cleanly.
  IntColumn get metronomeBpm =>
      integer().withDefault(const Constant(120))();

  /// Which metronome voice to use. Independent of [themeId] — a visual theme
  /// and a click sound are separate choices. Added in schema v3.
  TextColumn get metronomeSoundPackId =>
      text().withDefault(const Constant('studio_click'))();

  /// Which optional practice fields are visible, as a comma-separated flag
  /// list. Null means never saved, which takes the shipped defaults. Added in
  /// schema v4.
  TextColumn get practiceFields => text().nullable()();

  /// The chosen language code. Null follows the phone. Added in schema v8.
  TextColumn get language => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// The session being practised right now, so a killed app can offer it back.
///
/// Never more than one row, and gone as soon as the session is in history.
/// The session is one JSON value: it is only ever read whole, and a later
/// field then needs no migration. Added in schema v6.
@DataClassName('ActiveSessionRow')
class ActiveSessions extends Table {
  @override
  String get tableName => 'active_session';

  IntColumn get id => integer()();
  IntColumn get savedAtUtc => integer()();
  IntColumn get formatVersion => integer()();
  TextColumn get payload => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
