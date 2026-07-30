import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

/// One attempt with everything the review shows about it.
@immutable
class ReviewedAttempt {
  const ReviewedAttempt({
    required this.attempt,
    required this.outcome,
    this.detail,
  });

  final ExerciseAttempt attempt;

  /// Absence of an assessment IS unrated, so this is never null.
  final AttemptOutcome outcome;

  final PracticeDetail? detail;

  String get id => attempt.id;
  String get name => attempt.exerciseNameSnapshot;
}

/// One section run with the attempts made inside it.
@immutable
class ReviewedSection {
  const ReviewedSection({required this.run, required this.attempts});

  final SectionRun run;
  final List<ReviewedAttempt> attempts;

  String get name => run.sectionNameSnapshot;
  Duration get overrun => run.overrun;
  bool get hasOverrun => run.overrun > Duration.zero;
}

/// Progression status for one placement, recomputed from history.
@immutable
class ReviewedProgression {
  const ReviewedProgression({
    required this.exerciseName,
    required this.state,
    required this.isSlotContext,
  });

  final String exerciseName;
  final ProgressionState state;

  /// True when the policy came from a slot, so this reflects one placement
  /// rather than the exercise everywhere.
  final bool isSlotContext;
}

/// Drives reviewing one recorded session.
///
/// Everything shown is built from **immutable run snapshots**, never
/// reconstructed from current templates — so renaming or deleting a routine
/// leaves history exactly as it was.
class SessionReviewController extends ChangeNotifier {
  SessionReviewController({
    required HistoryRepository history,
    required NotesRepository notes,
    required ContentRepository content,
    required ProgressionQuery progression,
    required this.sessionRunId,
  })  : _history = history,
        _notes = notes,
        _content = content,
        _progression = progression;

  final HistoryRepository _history;
  final NotesRepository _notes;
  final ContentRepository _content;
  final ProgressionQuery _progression;
  final String sessionRunId;

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// notifyListeners, but never after disposal.
  ///
  /// Loads are triggered after awaits that can outlive the screen — a pop that
  /// races a reload, a lifecycle teardown — and notifying a disposed
  /// ChangeNotifier throws.
  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  SessionRun? _run;
  List<ReviewedSection> _sections = const [];
  List<ReviewedProgression> _progressions = const [];
  List<Observation> _observations = const [];
  SessionNote? _note;
  bool _isLoading = false;

  SessionRun? get run => _run;
  List<ReviewedSection> get sections => _sections;
  List<ReviewedProgression> get progressions => _progressions;
  List<Observation> get observations => _observations;
  SessionNote? get note => _note;
  bool get isLoading => _isLoading;
  bool get isMissing => !_isLoading && _run == null;

  int get attemptCount =>
      _sections.fold(0, (total, section) => total + section.attempts.length);

  bool get isSectionOnly => attemptCount == 0;

  Future<void> load() async {
    _isLoading = true;
    _notify();

    try {
      _run = await _history.findSessionRun(sessionRunId);
      if (_run == null) {
        _sections = const [];
        return;
      }

      final sectionRuns = await _history.listSectionRuns(sessionRunId);
      final attempts = await _history.listAttemptsForRun(sessionRunId);

      final reviewed = <ReviewedSection>[];
      for (final sectionRun in sectionRuns) {
        final inSection =
            attempts.where((a) => a.sectionRunId == sectionRun.id).toList();

        reviewed.add(
          ReviewedSection(
            run: sectionRun,
            attempts: [
              for (final attempt in inSection)
                ReviewedAttempt(
                  attempt: attempt,
                  outcome: (await _notes.findAssessment(attempt.id))?.outcome ??
                      AttemptOutcome.unrated,
                  detail: await _notes.findPracticeDetail(attempt.id),
                ),
            ],
          ),
        );
      }
      _sections = reviewed;

      _note = await _notes.findSessionNote(sessionRunId);
      _observations = await _notes.listObservationsForRun(sessionRunId);
      await _loadProgressions(attempts, sectionRuns);
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  /// Recomputes progression for every placement practised in this session.
  ///
  /// Slot context is kept distinct from exercise context: the same exercise in
  /// a warm-up slot and a speed-work slot has different goals, and merging them
  /// would misreport both.
  Future<void> _loadProgressions(
    List<ExerciseAttempt> attempts,
    List<SectionRun> sectionRuns,
  ) async {
    final seenSlots = <String>{};
    final results = <ReviewedProgression>[];

    // A slot belongs to a section TEMPLATE, so the run must be mapped back to
    // the template it came from before its slots can be looked up.
    final templateIdByRunId = {
      for (final run in sectionRuns)
        if (run.sectionTemplateId != null) run.id: run.sectionTemplateId!,
    };

    for (final attempt in attempts) {
      final slotId = attempt.exerciseSlotId;
      final exerciseId = attempt.exerciseId;
      if (slotId == null || exerciseId == null) continue;
      if (!seenSlots.add(slotId)) continue;

      // The live slot may have been deleted; without it there is no policy to
      // evaluate, and history simply shows no progression for that placement.
      final exercise = await _content.findExercise(exerciseId);
      if (exercise == null) continue;

      final templateId = templateIdByRunId[attempt.sectionRunId];
      final slots =
          templateId == null ? const <ExerciseSlot>[] : await _content.listSlots(templateId);
      final slot = slots.where((s) => s.id == slotId).firstOrNull;

      final policy = slot?.progressionOverride ?? exercise.defaultProgression;
      if (policy == null) continue;

      final usesSlotContext = slot?.progressionOverride != null;
      final records = usesSlotContext
          ? await _progression.attemptsForSlot(slotId)
          : await _progression.attemptsForExercise(exerciseId);

      final state = evaluateProgression(
        policy: policy,
        historyOldestFirst: records,
      );
      if (state == null) continue;

      results.add(
        ReviewedProgression(
          exerciseName: attempt.exerciseNameSnapshot,
          state: state,
          isSlotContext: usesSlotContext,
        ),
      );
    }

    _progressions = results;
  }

  // --- user-authored edits -------------------------------------------------

  /// Changes a historical rating.
  ///
  /// The [ExerciseAttempt] is never touched — it is a machine fact. Only the
  /// separate, user-authored assessment changes, and because the streak is
  /// derived this immediately alters the progression recommendation.
  Future<void> setOutcome(
    String attemptId,
    AttemptOutcome outcome,
    DateTime nowUtc,
  ) async {
    await _notes.rateAttempt(
      exerciseAttemptId: attemptId,
      outcome: outcome,
      nowUtc: nowUtc,
    );
    await load();
  }

  Future<void> setPracticeDetail(
    String attemptId,
    String? text,
    DateTime nowUtc,
  ) async {
    final existing = await _notes.findPracticeDetail(attemptId);
    final trimmed = text?.trim() ?? '';

    if (trimmed.isEmpty) {
      if (existing != null) {
        await _notes.softDeletePracticeDetail(existing.id, nowUtc);
      }
    } else {
      await _notes.savePracticeDetail(
        PracticeDetail(
          id: existing?.id ?? '',
          exerciseAttemptId: attemptId,
          text: trimmed,
          lifecycle: existing == null
              ? Lifecycle.initial(nowUtc)
              : existing.lifecycle.touched(nowUtc),
        ),
      );
    }
    await load();
  }

  Future<void> setSessionNote(String? text, DateTime nowUtc) async {
    final existing = _note;
    final trimmed = text?.trim() ?? '';

    if (trimmed.isEmpty) {
      if (existing != null) {
        await _notes.softDeleteSessionNote(existing.id, nowUtc);
      }
    } else {
      await _notes.saveSessionNote(
        SessionNote(
          id: existing?.id ?? '',
          sessionRunId: sessionRunId,
          text: trimmed,
          lifecycle: existing == null
              ? Lifecycle.initial(nowUtc)
              : existing.lifecycle.touched(nowUtc),
        ),
      );
    }
    await load();
  }

  /// Records something noticed, optionally against a specific attempt.
  Future<void> addObservation({
    required String text,
    required DateTime nowUtc,
    ExerciseAttempt? attempt,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _run == null) return;

    await _notes.saveObservation(
      Observation(
        id: '',
        sessionRunId: sessionRunId,
        exerciseId: attempt?.exerciseId,
        exerciseAttemptId: attempt?.id,
        exerciseNameSnapshot: attempt?.exerciseNameSnapshot ?? 'Session',
        text: trimmed,
        bpmAtTime: attempt?.bpmUsed,
        practiceLocalDate: _run!.practiceLocalDate,
        lifecycle: Lifecycle.initial(nowUtc),
      ),
    );
    await load();
  }

  Future<void> deleteObservation(String id, DateTime nowUtc) async {
    await _notes.softDeleteObservation(id, nowUtc);
    await load();
  }
}
