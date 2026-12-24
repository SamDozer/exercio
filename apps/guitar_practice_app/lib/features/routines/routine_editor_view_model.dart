import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../runtime/plain_error.dart';
import 'routine_repository_bundle.dart';

/// A section together with the exercises placed in it.
@immutable
class SectionWithSlots {
  const SectionWithSlots({
    required this.section,
    required this.slots,
    required this.exercisesById,
  });

  final SectionTemplate section;
  final List<ExerciseSlot> slots;

  /// The library exercises the slots point at, so the UI can show names
  /// without a lookup per row.
  final Map<String, Exercise> exercisesById;

  String get id => section.id;
  String get name => section.name;
  Duration get plannedDuration => section.plannedDuration;
  bool get hasExercises => slots.isNotEmpty;

  /// The name to display for a slot, falling back if the exercise is gone.
  String exerciseName(ExerciseSlot slot) =>
      exercisesById[slot.exerciseId]?.name ?? currentL10n.term('Removed exercise');

  Exercise? exerciseFor(ExerciseSlot slot) => exercisesById[slot.exerciseId];
}

/// Drives editing one routine: its sections and their exercises.
class RoutineEditorViewModel extends ChangeNotifier {
  RoutineEditorViewModel(this._repositories, this.routineId);

  final RoutineRepositories _repositories;
  final String routineId;

  ContentRepository get _content => _repositories.content;
  CatalogRepository get _catalog => _repositories.catalog;

  SessionTemplate? _routine;
  List<SectionWithSlots> _sections = const [];
  List<Exercise> _library = const [];
  bool _isLoading = false;
  String? _error;

  SessionTemplate? get routine => _routine;
  List<SectionWithSlots> get sections => _sections;

  /// Every exercise in the shared library, for the "add existing" picker.
  List<Exercise> get library => _library;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// True when the routine no longer exists — deleted elsewhere, or never was.
  bool get isMissing => !_isLoading && _routine == null;

  /// Derived, never stored.
  Duration get plannedDuration => _sections.fold(
        Duration.zero,
        (total, section) => total + section.plannedDuration,
      );

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _routine = await _content.findSessionTemplate(routineId);
      _library = await _content.listExercises();

      if (_routine == null) {
        _sections = const [];
        return;
      }

      final byId = {for (final exercise in _library) exercise.id: exercise};
      final sections = await _content.listSections(routineId);

      _sections = [
        for (final section in sections)
          SectionWithSlots(
            section: section,
            slots: await _content.listSlots(section.id),
            exercisesById: byId,
          ),
      ];
    } on Object catch (error, stack) {
      _error = plainError('Could not load routine.', error, stack);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// One past the highest, not the count: removing leaves a gap, and the count
  /// would then land on a position still in use.
  static int _after(Iterable<int> positions) =>
      positions.fold(-1, math.max) + 1;

  // --- sections ------------------------------------------------------------

  Future<SectionTemplate> addSection({
    required String name,
    required Duration plannedDuration,
    required DateTime nowUtc,
    String? catalogCategoryId,
    String? catalogTopicId,
  }) async {
    final section = await _content.saveSection(
      SectionTemplate(
        id: '',
        sessionTemplateId: routineId,
        name: name.trim(),
        plannedDuration: plannedDuration,
        // Appended at the end; explicit position, never creation order.
        position: _after(_sections.map((s) => s.section.position)),
        // Provenance only — where the suggestion came from. Nothing branches
        // on it, and null is perfectly normal.
        catalogCategoryId: catalogCategoryId,
        catalogTopicId: catalogTopicId,
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );
    await load();
    return section;
  }

  /// Sections already classified under [categoryId].
  ///
  /// Offered to the user as a choice; adding a Picking topic never silently
  /// merges into an existing Picking section.
  List<SectionWithSlots> sectionsInCategory(String categoryId) => [
        for (final section in _sections)
          if (section.section.catalogCategoryId == categoryId) section,
      ];

  /// Finds or creates the exercise for a catalog topic.
  ///
  /// Reuses an exercise already linked to the same topic rather than creating
  /// endless duplicates of "Alternate Picking" — but only ever within the
  /// user's own library, and the user may still create another explicitly.
  Future<Exercise?> exerciseForTopic({
    required String topicId,
    required String name,
    required DateTime nowUtc,
  }) async {
    final linked = await _catalog.exerciseIdsForTopic(topicId);
    for (final id in linked) {
      final existing = await _content.findExercise(id);
      if (existing != null) return existing;
    }

    final created = await createExercise(name: name, nowUtc: nowUtc);
    if (created == null) return null;
    await _catalog.setTopicsFor(created.id, [topicId]);
    return created;
  }

  Future<void> renameSection(
    String sectionId,
    String name,
    DateTime nowUtc,
  ) async {
    final existing = _findSection(sectionId);
    if (existing == null) return;

    await _content.saveSection(
      _copySection(existing, name: name.trim(), nowUtc: nowUtc),
    );
    await load();
  }

  Future<void> setSectionDuration(
    String sectionId,
    Duration duration,
    DateTime nowUtc,
  ) async {
    final existing = _findSection(sectionId);
    if (existing == null) return;

    await _content.saveSection(
      _copySection(existing, plannedDuration: duration, nowUtc: nowUtc),
    );
    await load();
  }

  Future<void> deleteSection(String sectionId, DateTime nowUtc) async {
    await _content.softDeleteSection(sectionId, nowUtc);
    await load();
  }

  /// Moves a section, then persists the whole order explicitly.
  ///
  /// [newIndex] is the destination in the FINAL list, already adjusted for the
  /// removal — the semantics of `ReorderableListView.onReorderItem`.
  ///
  /// Identity never changes: the same rows are rewritten with new positions,
  /// and order is stored explicitly rather than inferred from creation time.
  Future<void> reorderSections(int oldIndex, int newIndex, DateTime nowUtc) async {
    final ids = _sections.map((s) => s.id).toList();
    if (oldIndex < 0 || oldIndex >= ids.length) return;

    final moved = ids.removeAt(oldIndex);
    ids.insert(newIndex.clamp(0, ids.length), moved);

    await _content.reorderSections(routineId, ids, nowUtc);
    await load();
  }

  // --- exercises -----------------------------------------------------------

  /// Creates a library exercise. Reusable across every routine.
  Future<Exercise?> createExercise({
    required String name,
    required DateTime nowUtc,
    int? defaultBpm,
    Duration? defaultFocusDuration,
    String? defaultTuningLabel,
    TempoProgressionPolicy? defaultProgression,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return null;

    final saved = await _content.saveExercise(
      Exercise(
        id: '',
        name: trimmed,
        defaultBpm: defaultBpm,
        defaultFocusDuration: defaultFocusDuration,
        defaultTuningLabel: defaultTuningLabel,
        defaultProgression: defaultProgression,
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );
    await load();
    return saved;
  }

  /// Places an existing library exercise into a section.
  ///
  /// The same exercise may appear in many sections; each placement is its own
  /// slot with its own overrides.
  Future<void> addExerciseToSection({
    required String sectionId,
    required String exerciseId,
    required DateTime nowUtc,
  }) async {
    final section = _sections.where((s) => s.id == sectionId).firstOrNull;
    if (section == null) return;

    await _content.saveSlot(
      ExerciseSlot(
        id: '',
        sectionTemplateId: sectionId,
        exerciseId: exerciseId,
        position: _after(section.slots.map((slot) => slot.position)),
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );
    await load();
  }

  Future<void> removeSlot(String slotId, DateTime nowUtc) async {
    await _content.softDeleteSlot(slotId, nowUtc);
    await load();
  }

  /// Puts a removed placement back exactly as it was.
  ///
  /// Cheap because the delete was soft: the same slot id, position and every
  /// override return, so undo restores the placement rather than a lookalike.
  Future<void> restoreSlot(ExerciseSlot slot, DateTime nowUtc) async {
    await _content.saveSlot(
      ExerciseSlot(
        id: slot.id,
        sectionTemplateId: slot.sectionTemplateId,
        exerciseId: slot.exerciseId,
        position: slot.position,
        bpmOverride: slot.bpmOverride,
        targetBpmOverride: slot.targetBpmOverride,
        focusTargetDuration: slot.focusTargetDuration,
        progressionOverride: slot.progressionOverride,
        tuningOverride: slot.tuningOverride,
        lifecycle: slot.lifecycle.restored(nowUtc),
      ),
    );
    await load();
  }

  Future<void> reorderSlots(
    String sectionId,
    int oldIndex,
    int newIndex,
    DateTime nowUtc,
  ) async {
    final section = _sections.where((s) => s.id == sectionId).firstOrNull;
    if (section == null) return;

    final ids = section.slots.map((s) => s.id).toList();
    if (oldIndex < 0 || oldIndex >= ids.length) return;

    final moved = ids.removeAt(oldIndex);
    ids.insert(newIndex.clamp(0, ids.length), moved);

    await _content.reorderSlots(sectionId, ids, nowUtc);
    await load();
  }

  /// Updates one placement's overrides.
  ///
  /// Passing null for a field clears it, which is how a user removes an
  /// override and falls back to the exercise default.
  Future<void> updateSlot({
    required String slotId,
    required DateTime nowUtc,
    int? bpmOverride,
    int? targetBpmOverride,
    Duration? focusTargetDuration,
    String? tuningOverride,
    TempoProgressionPolicy? progressionOverride,
  }) async {
    final slot = _findSlot(slotId);
    if (slot == null) return;

    await _content.saveSlot(
      ExerciseSlot(
        id: slot.id,
        sectionTemplateId: slot.sectionTemplateId,
        exerciseId: slot.exerciseId,
        position: slot.position,
        bpmOverride: bpmOverride,
        targetBpmOverride: targetBpmOverride,
        focusTargetDuration: focusTargetDuration,
        tuningOverride: tuningOverride,
        progressionOverride: progressionOverride,
        lifecycle: slot.lifecycle.touched(nowUtc),
      ),
    );
    await load();
  }

  /// The values that actually apply to a placement, after resolution.
  EffectiveExerciseConfig? effectiveConfig(ExerciseSlot slot) {
    final exercise = _library.where((e) => e.id == slot.exerciseId).firstOrNull;
    if (exercise == null) return null;
    return resolveExerciseConfig(exercise: exercise, slot: slot);
  }

  // --- helpers -------------------------------------------------------------

  SectionTemplate? _findSection(String id) =>
      _sections.where((s) => s.id == id).map((s) => s.section).firstOrNull;

  ExerciseSlot? _findSlot(String id) {
    for (final section in _sections) {
      for (final slot in section.slots) {
        if (slot.id == id) return slot;
      }
    }
    return null;
  }

  SectionTemplate _copySection(
    SectionTemplate section, {
    required DateTime nowUtc,
    String? name,
    Duration? plannedDuration,
  }) {
    return SectionTemplate(
      id: section.id,
      sessionTemplateId: section.sessionTemplateId,
      name: name ?? section.name,
      plannedDuration: plannedDuration ?? section.plannedDuration,
      position: section.position,
      description: section.description,
      notes: section.notes,
      // Leaving these out unclassified the section on every rename or
      // duration change, which turned off its exercise recommendations.
      catalogCategoryId: section.catalogCategoryId,
      catalogTopicId: section.catalogTopicId,
      lifecycle: section.lifecycle.touched(nowUtc),
    );
  }
}
