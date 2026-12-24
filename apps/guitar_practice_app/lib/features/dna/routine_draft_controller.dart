import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../runtime/plain_error.dart';
import '../routines/routine_repository_bundle.dart';

/// Drives the editable routine draft.
///
/// The generator proposes; this holds what the player then made of it. Nothing
/// here is persisted until [save] — the draft is a suggestion on screen, and
/// closing the screen throws it away without touching a single row.
class RoutineDraftController extends ChangeNotifier {
  RoutineDraftController({
    required RoutineRepositories repositories,
    required GuitarDNAProfile profile,
    DateTime Function()? now,
  })  : _repositories = repositories,
        _profile = profile,
        _now = now ?? (() => DateTime.now().toUtc()) {
    _draft = RoutineGenerator.generate(profile);
    _name = currentL10n.pathName(_draft.name);
  }

  final RoutineRepositories _repositories;
  final GuitarDNAProfile _profile;
  final DateTime Function() _now;

  late RoutineDraft _draft;
  late String _name;
  bool _isSaving = false;
  String? _error;

  /// A save can outlive the screen: the user leaves while it is writing.
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  ContentRepository get _content => _repositories.content;
  CatalogRepository get _catalog => _repositories.catalog;

  GuitarDNAProfile get profile => _profile;
  List<DraftSection> get sections => _draft.sections;
  String get name => _name;
  bool get isSaving => _isSaving;
  String? get error => _error;

  /// True once the player changed what the generator proposed.
  bool get isEdited => _isEdited;
  bool _isEdited = false;

  /// What the sections currently add up to. Shown against the requested
  /// length rather than silently corrected — the player may want 70 minutes.
  int get allocatedMinutes => _draft.allocatedMinutes;
  int get requestedMinutes => _profile.sessionDurationMinutes;
  bool get matchesRequestedLength => allocatedMinutes == requestedMinutes;

  /// Categories not already in the draft, so adding one cannot duplicate.
  List<PracticeCategory> get availableCategories {
    final used = sections.map((s) => s.categoryId).toSet();
    return [
      for (final category in PracticeCatalog.categories)
        if (!used.contains(category.id)) category,
    ];
  }

  void rename(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed == _name) return;
    _name = trimmed;
    _isEdited = true;
    _notify();
  }

  /// Back to what the answers suggest, discarding every edit.
  void regenerate() {
    _draft = RoutineGenerator.generate(_profile);
    _name = currentL10n.pathName(_draft.name);
    _isEdited = false;
    _error = null;
    _notify();
  }

  void setMinutes(int index, int minutes) {
    if (!_inRange(index)) return;
    final clamped = minutes.clamp(1, 240);
    _replace(index, sections[index].copyWith(minutes: clamped));
  }

  void removeSection(int index) {
    if (!_inRange(index)) return;
    final next = [...sections]..removeAt(index);
    _apply(next);
  }

  /// [newIndex] is the destination in the FINAL list, matching
  /// `ReorderableListView.onReorder` semantics after the removal.
  void reorder(int oldIndex, int newIndex) {
    if (!_inRange(oldIndex)) return;
    final next = [...sections];
    final moved = next.removeAt(oldIndex);
    next.insert(newIndex.clamp(0, next.length), moved);
    _apply(next);
  }

  /// Swaps a section's category, keeping its minutes and dropping the topics —
  /// a Rhythm topic has no meaning inside a Theory section.
  void changeCategory(int index, String categoryId) {
    if (!_inRange(index)) return;
    if (sections.any((s) => s.categoryId == categoryId)) return;
    final category = PracticeCatalog.findCategory(categoryId);
    if (category == null) return;

    final existing = sections[index];
    final next = [...sections];
    next[index] = DraftSection(
      categoryId: category.id,
      name: category.name,
      minutes: existing.minutes,
      topicIds: const [],
      // The reasons belonged to the old category. Keeping them here would be
      // an explanation of a choice the player has just overruled.
      reasons: const [],
    );
    _apply(next);
  }

  void setTopics(int index, List<String> topicIds) {
    if (!_inRange(index)) return;
    final section = sections[index];
    final valid = [
      for (final id in topicIds)
        if (PracticeCatalog.findTopic(id)?.categoryId == section.categoryId) id,
    ];
    _replace(index, section.copyWith(topicIds: valid));
  }

  void addSection(String categoryId) {
    final category = PracticeCatalog.findCategory(categoryId);
    if (category == null) return;
    if (sections.any((s) => s.categoryId == categoryId)) return;

    _apply([
      ...sections,
      DraftSection(
        categoryId: category.id,
        name: category.name,
        minutes: RoutineGenerator.minimumSectionMinutes * 2,
      ),
    ]);
  }

  /// Persists the draft as an ordinary routine.
  ///
  /// What comes out is a plain `SessionTemplate` with plain sections and
  /// slots. Practice mode neither knows nor cares that a profile produced it,
  /// and deleting the profile later leaves the routine working.
  Future<String?> save() async {
    if (sections.isEmpty) {
      _error = 'Add at least one section before saving.';
      _notify();
      return null;
    }

    _isSaving = true;
    _error = null;
    _notify();

    try {
      return await _repositories.atomically(_write);
    } on Object catch (error, stack) {
      _error = plainError(
        'Could not save this routine. Nothing was changed.',
        error,
        stack,
      );
      return null;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  Future<String> _write() async {
    final nowUtc = _now();
    final routine = await _content.saveSessionTemplate(
      SessionTemplate(
        id: '',
        name: _name,
        description: _profile.generatedSummary,
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );

    for (var i = 0; i < sections.length; i++) {
      final draft = sections[i];
      final section = await _content.saveSection(
        SectionTemplate(
          id: '',
          sessionTemplateId: routine.id,
          name: currentL10n.term(draft.name),
          plannedDuration: Duration(minutes: draft.minutes),
          position: i,
          // Provenance only. Nothing branches on it.
          catalogCategoryId: draft.categoryId,
          catalogTopicId:
              draft.topicIds.isEmpty ? null : draft.topicIds.first,
          lifecycle: Lifecycle.initial(nowUtc),
        ),
      );

      final exercises = [
        if (draft.song != null) await _exerciseForSong(draft.song!, nowUtc),
        for (final topicId in draft.topicIds)
          if (await _exerciseForTopic(topicId, nowUtc) case final exercise?)
            exercise,
      ];
      final tempo = RoutineGenerator.tempoFor(_profile, draft.categoryId);
      for (var j = 0; j < exercises.length; j++) {
        final exercise = exercises[j];
        await _content.saveSlot(
          ExerciseSlot(
            id: '',
            sectionTemplateId: section.id,
            exerciseId: exercise.id,
            position: j,
            // An exercise that already has a tempo keeps it.
            progressionOverride: exercise.defaultBpm == null &&
                    exercise.defaultProgression == null
                ? tempo
                : null,
            focusTargetDuration: RoutineGenerator.timesEachExercise(_profile)
                ? _timeFor(j, exercises.length, draft.minutes)
                : null,
            lifecycle: Lifecycle.initial(nowUtc),
          ),
        );
      }
    }

    return routine.id;
  }

  /// An equal part of the section, the first exercise taking what is left over
  /// so the parts add up to the whole.
  static Duration _timeFor(int index, int count, int minutes) {
    final total = minutes * 60;
    final each = total ~/ count;
    return Duration(seconds: index == 0 ? total - each * (count - 1) : each);
  }

  /// The player's own song, under its own name. One they already practise is
  /// used as it is, history and tempo included.
  Future<Exercise> _exerciseForSong(String song, DateTime nowUtc) async {
    for (final existing in await _content.listExercises()) {
      if (existing.name.trim().toLowerCase() == song.toLowerCase()) {
        return existing;
      }
    }
    return _content.saveExercise(
      Exercise(id: '', name: song, lifecycle: Lifecycle.initial(nowUtc)),
    );
  }

  /// Reuses the exercise already linked to a topic rather than creating a
  /// second "Alternate Picking" every time a routine is generated.
  Future<Exercise?> _exerciseForTopic(String topicId, DateTime nowUtc) async {
    final topic = PracticeCatalog.findTopic(topicId);
    if (topic == null) return null;

    for (final id in await _catalog.exerciseIdsForTopic(topicId)) {
      final existing = await _content.findExercise(id);
      if (existing != null) return existing;
    }

    final created = await _content.saveExercise(
      Exercise(
        id: '',
        name: currentL10n.term(topic.name),
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );
    await _catalog.setTopicsFor(created.id, [topicId]);
    return created;
  }

  bool _inRange(int index) => index >= 0 && index < sections.length;

  void _replace(int index, DraftSection section) {
    final next = [...sections];
    next[index] = section;
    _apply(next);
  }

  void _apply(List<DraftSection> next) {
    _isEdited = true;
    _draft = RoutineDraft(
      name: _draft.name,
      sections: next,
      totalMinutes: _draft.totalMinutes,
    );
    _notify();
  }
}
