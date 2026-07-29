import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:practice_audio_api/practice_audio_api.dart';
import 'package:practice_core/practice_core.dart';
import 'package:uuid/uuid.dart';

import '../../audio/practice_audio_binding.dart';
import '../../runtime/practice_deadline_scheduler.dart';
import '../../theme/audio_resolver.dart';
import '../../theme/practice_theme.dart';
import 'practice_plan.dart';

/// What the practice screen renders. Everything here is derived.
@immutable
class PracticeView {
  const PracticeView({
    required this.routineName,
    required this.status,
    required this.sectionName,
    required this.sectionPlanned,
    required this.sectionElapsed,
    required this.sessionElapsed,
    required this.sessionPlanned,
    required this.sectionIndex,
    required this.sectionCount,
    required this.exercises,
    required this.focus,
    required this.focusElapsed,
    required this.nextSectionName,
    required this.metronomeEnabled,
    required this.stagedBpm,
    required this.progression,
    required this.attemptCount,
  });

  final String routineName;
  final SessionStatus status;

  final String sectionName;
  final Duration sectionPlanned;
  final Duration sectionElapsed;
  final Duration sessionElapsed;
  final Duration sessionPlanned;
  final int sectionIndex;
  final int sectionCount;
  final String? nextSectionName;

  final List<PlannedExercise> exercises;
  final FocusState focus;

  /// Derived from the SAME monotonic instant as the section timer, so the two
  /// clocks on screen can never disagree.
  final Duration focusElapsed;

  final bool metronomeEnabled;
  final int? stagedBpm;
  final ProgressionState? progression;
  final int attemptCount;

  bool get isPaused => status == SessionStatus.paused;
  bool get isFinished => status == SessionStatus.finished;
  bool get isRunning =>
      status == SessionStatus.running || status == SessionStatus.awaitingAdvance;

  /// Positive while inside the planned time, negative once overrunning.
  Duration get sectionRemaining => sectionPlanned - sectionElapsed;
  bool get isOverrunning => sectionElapsed > sectionPlanned;
  Duration get sectionOverrun =>
      isOverrunning ? sectionElapsed - sectionPlanned : Duration.zero;

  double get sessionProgress => sessionPlanned.inMicroseconds == 0
      ? 0
      : (sessionElapsed.inMicroseconds / sessionPlanned.inMicroseconds)
          .clamp(0.0, 1.0);

  double get sectionProgress => sectionPlanned.inMicroseconds == 0
      ? 0
      : (sectionElapsed.inMicroseconds / sectionPlanned.inMicroseconds)
          .clamp(0.0, 1.0);

  bool get hasExercises => exercises.isNotEmpty;
  bool get isFocusActive => focus.isActive;
  bool get hasSelection => focus.selectedSlotId != null;
}

/// Summary shown when a session ends.
@immutable
class PracticeSummary {
  const PracticeSummary({
    required this.routineName,
    required this.activeDuration,
    required this.pausedDuration,
    required this.sectionsVisited,
    required this.sectionCount,
    required this.attemptCount,
  });

  final String routineName;
  final Duration activeDuration;
  final Duration pausedDuration;
  final int sectionsVisited;
  final int sectionCount;
  final int attemptCount;
}

/// Owns a practice session at runtime.
///
/// Widgets render [view] and dispatch intent; **all timing lives in
/// `practice_core`**. The 1 Hz ticker only causes a refresh — it never
/// accumulates time. Every elapsed figure is derived from a monotonic value
/// read at dispatch, so a dropped tick or a suspended app costs nothing.
///
/// ```
/// PracticeScreen -> this -> practice_core reducers -> effects
///                                                     ├─ audio
///                                                     └─ history repositories
/// ```
class PracticeSessionController extends ChangeNotifier {
  PracticeSessionController({
    required this.plan,
    required MonotonicClock monotonic,
    required WallClock wall,
    required HistoryRepository history,
    required NotesRepository notes,
    required ProgressionQuery progression,
    required PracticeAudioBinding audio,
    required PracticeTheme theme,
    PracticeDeadlineScheduler deadlines = const NoopPracticeDeadlineScheduler(),
    SectionCompletionMode completionMode = SectionCompletionMode.manual,
    Uuid? uuid,
    Duration tickInterval = const Duration(seconds: 1),
  })  : _completionMode = completionMode,
        _deadlines = deadlines,
        _monotonic = monotonic,
        _wall = wall,
        _history = history,
        _notes = notes,
        _progression = progression,
        _audio = audio,
        _theme = theme,
        _uuid = uuid ?? const Uuid(),
        _tickInterval = tickInterval;

  final PracticePlan plan;
  final MonotonicClock _monotonic;
  final WallClock _wall;
  final HistoryRepository _history;
  final NotesRepository _notes;
  final ProgressionQuery _progression;
  final PracticeAudioBinding _audio;
  final PracticeTheme _theme;
  final PracticeDeadlineScheduler _deadlines;
  final Uuid _uuid;
  final Duration _tickInterval;

  /// Fixed for the life of the session. Changing the rule under a running
  /// timer would make the same tick mean two different things.
  final SectionCompletionMode _completionMode;

  late SessionState _state =
      plan.toSessionState(completionMode: _completionMode);
  Duration _now = Duration.zero;
  Timer? _ticker;

  final String _sessionRunId = const Uuid().v4();
  late final Map<String, String> _sectionRunIds = {
    for (final section in plan.sections) section.id: const Uuid().v4(),
  };

  /// Completed attempts, buffered until the session ends so history is written
  /// in one transaction rather than in fragments.
  final List<ExerciseAttempt> _attempts = [];
  final Map<String, AttemptOutcome> _outcomes = {};

  /// Deadline ids native has sounded but Dart has not yet reconciled.
  final Set<String> _deliveredByNative = {};
  final Map<String, String> _details = {};

  DateTime? _startedAtUtc;
  bool _metronomeEnabled = false;
  int? _stagedBpmOverride;
  ProgressionState? _progressionState;
  PracticeSummary? _summary;

  /// The most recently finished attempt, awaiting an optional rating.
  ExerciseAttempt? _awaitingRating;

  SessionState get state => _state;
  PracticeSummary? get summary => _summary;
  ExerciseAttempt? get awaitingRating => _awaitingRating;
  bool get metronomeEnabled => _metronomeEnabled;

  /// Everything the screen needs, recomputed on demand.
  PracticeView get view {
    final section = plan.sectionAt(_state.currentIndex);
    final next = plan.sectionAt(_state.currentIndex + 1);

    return PracticeView(
      routineName: plan.routineName,
      status: _state.status,
      sectionName: _state.sections.isEmpty
          ? ''
          : _state.currentSection.name,
      sectionPlanned: _state.sections.isEmpty
          ? Duration.zero
          : _state.currentSection.plannedDuration,
      sectionElapsed: _state.sections.isEmpty
          ? Duration.zero
          : _state.currentSection.activeAt(_now),
      sessionElapsed: _state.activeAt(_now),
      sessionPlanned: _state.plannedDuration,
      sectionIndex: _state.currentIndex,
      sectionCount: _state.sections.length,
      nextSectionName: next?.name,
      exercises: section?.exercises ?? const [],
      focus: _state.focus,
      focusElapsed: _state.focus.activeAt(_now),
      metronomeEnabled: _metronomeEnabled,
      stagedBpm: _stagedBpmOverride ?? _state.focus.stagedBpm,
      progression: _progressionState,
      attemptCount: _attempts.length,
    );
  }

  // --- lifecycle -----------------------------------------------------------

  Future<void> startSession() async {
    if (_state.status != SessionStatus.idle) return;

    _startedAtUtc = _wall.nowUtc();
    await _dispatch(StartSession(startedAtUtc: _startedAtUtc!));
    _startTicker();
  }

  void _startTicker() {
    _ticker?.cancel();
    // The ticker triggers a refresh. It is NOT a time source: every dispatch
    // reads the monotonic clock afresh.
    _ticker = Timer.periodic(_tickInterval, (_) => tick());
  }

  /// Exposed so tests can drive the loop deterministically without waiting.
  Future<void> tick() async {
    if (_state.status == SessionStatus.finished) return;
    await _dispatch(const Tick());
  }

  Future<void> pause() async {
    await _dispatch(const PauseSession());
    if (_metronomeEnabled) await _audio.stopMetronome();
  }

  Future<void> resume() async {
    await _dispatch(const ResumeSession());
    // Only resume audio if the user had it on for this practice context.
    if (_metronomeEnabled) await _startMetronome();
  }

  Future<void> nextSection() =>
      _dispatch(AdvanceSection(atUtc: _wall.nowUtc()));

  Future<void> previousSection() =>
      _dispatch(PreviousSection(atUtc: _wall.nowUtc()));

  Future<void> endSession() async {
    if (_state.status == SessionStatus.finished) return;

    final endedAtUtc = _wall.nowUtc();
    await _dispatch(EndSession(endedAtUtc: endedAtUtc));

    _ticker?.cancel();
    _ticker = null;

    // Belt and braces over the reducer's own cancellations: whatever the
    // session was mid-way through, nothing it armed may outlive it.
    await _deadlines.cancelAll();

    if (_metronomeEnabled) {
      await _audio.stopMetronome();
      _metronomeEnabled = false;
    }

    await _persistHistory(endedAtUtc);
    _summary = _buildSummary();
    notifyListeners();
  }

  // --- exercise focus ------------------------------------------------------

  /// Selecting is inert: no timer, no audio, no attempt, no BPM change.
  ///
  /// It does compute a progression recommendation and stage it, which is a
  /// display value the user may edit before Start Focus.
  Future<void> selectExercise(PlannedExercise exercise) async {
    if (_state.focus.isActive) return;

    _progressionState = await _evaluateProgression(exercise);
    _stagedBpmOverride = null;

    final staged = _progressionState?.recommendedNextBpm ?? exercise.config.bpm;

    await _dispatch(
      SelectExercise(
        slotId: exercise.id,
        exerciseId: exercise.exercise.id,
        exerciseName: exercise.name,
        stagedBpm: staged,
        targetBpm: exercise.config.targetBpm,
        targetDuration: exercise.config.focusTargetDuration,
        tuningLabel: exercise.config.tuningLabel,
        progression: _progressionState,
      ),
    );
  }

  Future<void> clearSelection() async {
    if (_state.focus.isActive) return;
    _progressionState = null;
    _stagedBpmOverride = null;
    await _dispatch(const ClearSelection());
  }

  /// Adjusts the tempo that a future attempt will use.
  ///
  /// Rejected once an attempt is running: tempo never changes mid-attempt.
  Future<void> setStagedBpm(int bpm) async {
    if (_state.focus.isActive) return;
    _stagedBpmOverride = bpm;
    await _dispatch(SetStagedBpm(bpm));
    if (_metronomeEnabled) await _audio.setBpm(bpm);
  }

  Future<void> setPracticeDetail(String? text) async {
    if (_state.focus.isActive) return;
    await _dispatch(SetDetailDraft(text));
  }

  Future<void> startFocus() async {
    if (_state.focus.status != FocusStatus.selected) return;

    await _dispatch(StartFocus(startedAtUtc: _wall.nowUtc()));

    // Applying the staged tempo is one of the audio side effects that belong
    // exclusively to Start Focus.
    if (_metronomeEnabled) await _startMetronome();
  }

  Future<void> finishFocus() =>
      _dispatch(FinishFocus(endedAtUtc: _wall.nowUtc()));

  /// Records an optional outcome for the attempt just finished.
  ///
  /// [AttemptOutcome.unrated] means "skip" and stores nothing, which is what
  /// the absence of an assessment already signifies.
  Future<void> rateLastAttempt(AttemptOutcome outcome) async {
    final attempt = _awaitingRating;
    if (attempt == null) return;

    if (outcome == AttemptOutcome.unrated) {
      _outcomes.remove(attempt.id);
    } else {
      _outcomes[attempt.id] = outcome;
    }
    _awaitingRating = null;

    // Re-evaluate immediately so the next recommendation reflects the rating.
    final slotId = attempt.exerciseSlotId;
    if (slotId != null) {
      final exercise = plan.exerciseBySlotId(slotId);
      if (exercise != null) {
        _progressionState = await _evaluateProgression(exercise);
      }
    }
    notifyListeners();
  }

  void dismissRating() {
    _awaitingRating = null;
    notifyListeners();
  }

  // --- metronome -----------------------------------------------------------

  Future<void> setMetronomeEnabled(bool enabled) async {
    _metronomeEnabled = enabled;
    if (enabled) {
      await _startMetronome();
    } else {
      await _audio.stopMetronome();
    }
    notifyListeners();
  }

  Future<void> _startMetronome() async {
    final bpm = _stagedBpmOverride ?? _state.focus.stagedBpm;
    if (bpm == null) return;
    await _audio.startMetronome(
      theme: _theme,
      bpm: bpm,
      accentPattern: AccentPattern.firstOfBar(4),
    );
  }

  // --- reducer plumbing ----------------------------------------------------

  Future<void> _dispatch(SessionEvent event) async {
    // Read the authoritative clock for every dispatch. The ticker never
    // supplies a time of its own.
    _now = await _monotonic.elapsed();

    // Capture the section BEFORE the transition: an attempt auto-finished by
    // navigation belongs to the section being left, not the one arrived at.
    final sectionIndexBefore = _state.currentIndex;

    final transition = reduce(_state, event, _now);
    _state = transition.next;

    for (final effect in transition.effects) {
      await _applyEffect(effect, sectionIndexBefore);
    }

    notifyListeners();
  }

  Future<void> _applyEffect(SessionEffect effect, int sectionIndex) async {
    switch (effect) {
      case PlayCue(:final cue):
        // A background alarm may already have made this sound while Flutter
        // was suspended. The reducer still transitions; only the duplicate
        // noise is suppressed.
        if (await _alreadySoundedNatively(cue)) break;
        // Sound comes from the active theme, resolved with per-role fallback.
        await _audio.playCue(cue, _theme);

      case RecordAttempt(:final attempt):
        _bufferAttempt(attempt, sectionIndex);

      case SchedulePracticeDeadline(:final deadline):
        await _deadlines.schedule(
          ScheduledDeadline(
            deadline: deadline,
            cue: _audioCueForDeadline(deadline.type),
            // Resolved here, from the theme active when the session started:
            // native receives a playable sound and never a theme id.
            sound: AudioResolver.resolve(
              _theme,
              _audioCueForDeadline(deadline.type),
            ),
            sessionToken: _sessionRunId,
          ),
        );

      case CancelPracticeDeadline(:final deadlineId):
        await _deadlines.cancel(deadlineId);
    }
  }

  static AudioCueId _audioCueForDeadline(PracticeDeadlineType type) =>
      switch (type) {
        PracticeDeadlineType.sectionTarget => AudioCueId.sectionTargetCue,
        PracticeDeadlineType.exerciseTarget => AudioCueId.exerciseTargetCue,
      };

  /// The deadline a cue corresponds to, or null when there is none.
  ///
  /// Used only to recognise a cue a background alarm already sounded. The
  /// domain transition happens either way — this suppresses a second *noise*,
  /// never a second state change.
  String? _deadlineIdFor(PracticeCue cue) => switch (cue) {
        PracticeCue.sectionTargetReached => _state.sections.isEmpty
            ? null
            : sectionDeadlineId(_state.currentSection.sectionTemplateId),
        PracticeCue.exerciseTargetReached => _state.focus.deadlineId,
      };

  /// True when native already made this exact sound.
  ///
  /// Asked only at the moment a target cue would play — a handful of times per
  /// session — rather than on every tick.
  Future<bool> _alreadySoundedNatively(PracticeCue cue) async {
    final id = _deadlineIdFor(cue);
    if (id == null) return false;

    _deliveredByNative.addAll(await _deadlines.takeDelivered());
    return _deliveredByNative.remove(id);
  }

  void _bufferAttempt(CompletedAttempt completed, int sectionIndex) {
    final section = plan.sectionAt(sectionIndex);
    final sectionRunId = section == null ? null : _sectionRunIds[section.id];

    final attempt = ExerciseAttempt(
      id: _uuid.v4(),
      sessionRunId: _sessionRunId,
      sectionRunId: sectionRunId ?? _sessionRunId,
      exerciseId: completed.exerciseId,
      exerciseSlotId: completed.exerciseSlotId,
      exerciseNameSnapshot: completed.exerciseNameSnapshot,
      targetDuration: completed.targetDuration,
      activeDuration: completed.activeDuration,
      pausedDuration: completed.pausedDuration,
      bpmUsed: completed.bpmUsed,
      targetBpm: completed.targetBpm,
      tuningSnapshot: completed.tuningSnapshot,
      startedAtUtc: completed.startedAtUtc,
      endedAtUtc: completed.endedAtUtc,
    );

    _attempts.add(attempt);
    _awaitingRating = attempt;

    final detail = completed.practiceDetailDraft?.trim();
    if (detail != null && detail.isNotEmpty) _details[attempt.id] = detail;
  }

  // --- progression ---------------------------------------------------------

  /// Evaluates progression from stored history **plus** attempts made in this
  /// session, so a rating given moments ago already counts.
  ///
  /// Nothing about the streak is stored: it is recomputed every time.
  Future<ProgressionState?> _evaluateProgression(
    PlannedExercise exercise,
  ) async {
    final policy = exercise.config.progression;
    if (policy == null) return null;

    final usesSlotContext = exercise.slot.progressionOverride != null;

    final stored = usesSlotContext
        ? await _progression.attemptsForSlot(exercise.id)
        : await _progression.attemptsForExercise(exercise.exercise.id);

    final inSession = _attempts
        .where(
          (attempt) => usesSlotContext
              ? attempt.exerciseSlotId == exercise.id
              : attempt.exerciseId == exercise.exercise.id,
        )
        .map(
          (attempt) => AttemptRecord(
            bpmUsed: attempt.bpmUsed,
            outcome: _outcomes[attempt.id] ?? AttemptOutcome.unrated,
          ),
        );

    return evaluateProgression(
      policy: policy,
      historyOldestFirst: [...stored, ...inSession],
    );
  }

  // --- persistence ---------------------------------------------------------

  Future<void> _persistHistory(DateTime endedAtUtc) async {
    final startedAtUtc = _startedAtUtc ?? endedAtUtc;
    final activeDuration = _state.activeAt(_now);
    final pausedDuration = _state.pausedAt(_now);

    final localNow = endedAtUtc.add(
      Duration(minutes: _wall.timezoneOffsetMinutes),
    );

    final run = SessionRun(
      id: _sessionRunId,
      templateId: plan.template.id,
      templateNameSnapshot: plan.routineName,
      startedAtUtc: startedAtUtc,
      endedAtUtc: endedAtUtc,
      practiceLocalDate:
          DateTime.utc(localNow.year, localNow.month, localNow.day),
      timezoneOffsetMinutes: _wall.timezoneOffsetMinutes,
      plannedDuration: _state.plannedDuration,
      activeDuration: activeDuration,
      pausedDuration: pausedDuration,
      completionStatus: _completionStatus(),
    );

    final sectionRuns = <SectionRun>[
      for (final progress in _state.sections)
        SectionRun(
          id: _sectionRunIds[progress.sectionTemplateId] ?? _uuid.v4(),
          sessionRunId: _sessionRunId,
          sectionTemplateId: progress.sectionTemplateId,
          sectionNameSnapshot: progress.name,
          position: progress.position,
          plannedDuration: progress.plannedDuration,
          activeDuration: progress.activeAt(_now),
          pausedDuration: progress.pausedAt(_now),
          status: _sectionStatus(progress),
        ),
    ];

    await _history.appendSessionRun(run, sectionRuns, _attempts);

    for (final entry in _outcomes.entries) {
      await _notes.rateAttempt(
        exerciseAttemptId: entry.key,
        outcome: entry.value,
        nowUtc: endedAtUtc,
      );
    }

    for (final entry in _details.entries) {
      await _notes.savePracticeDetail(
        PracticeDetail(
          id: _uuid.v4(),
          exerciseAttemptId: entry.key,
          text: entry.value,
          lifecycle: Lifecycle.initial(endedAtUtc),
        ),
      );
    }
  }

  SessionCompletionStatus _completionStatus() {
    final visited = _state.sections
        .where((section) => section.activeAt(_now) > Duration.zero)
        .length;
    if (visited == 0) return SessionCompletionStatus.abandoned;
    return visited == _state.sections.length
        ? SessionCompletionStatus.completed
        : SessionCompletionStatus.partial;
  }

  SectionRunStatus _sectionStatus(SectionProgress progress) {
    final active = progress.activeAt(_now);
    if (active == Duration.zero) return SectionRunStatus.skipped;
    return active >= progress.plannedDuration
        ? SectionRunStatus.completed
        : SectionRunStatus.partial;
  }

  PracticeSummary _buildSummary() => PracticeSummary(
        routineName: plan.routineName,
        activeDuration: _state.activeAt(_now),
        pausedDuration: _state.pausedAt(_now),
        sectionsVisited: _state.sections
            .where((section) => section.activeAt(_now) > Duration.zero)
            .length,
        sectionCount: _state.sections.length,
        attemptCount: _attempts.length,
      );

  @override
  void dispose() {
    // A session abandoned by a disposed screen must not leave alarms armed.
    if (_state.status != SessionStatus.finished) unawaited(_deadlines.cancelAll());
    _ticker?.cancel();
    _ticker = null;
    super.dispose();
  }
}
