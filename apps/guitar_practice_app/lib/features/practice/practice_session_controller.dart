import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:practice_audio_api/practice_audio_api.dart';
import 'package:practice_core/practice_core.dart';
import 'package:uuid/uuid.dart';

import '../../l10n/l10n.dart';
import '../../audio/metronome_sound_pack.dart';
import '../../audio/practice_audio_binding.dart';
import '../../runtime/practice_deadline_scheduler.dart';
import '../../theme/audio_resolver.dart';
import '../../theme/practice_theme.dart';
import 'exercise_insight.dart';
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
    required this.metronomeState,
    required this.metronomeBpm,
    required this.isBpmLocked,
    required this.isFinishing,
    required this.isEnding,
    required this.endFailed,
    required this.canGoNext,
    required this.canGoPrevious,
    required this.canPause,
    required this.canResume,
    required this.canEnd,
    required this.canStartFocus,
    required this.canFinishFocus,
    required this.canSelectExercise,
    required this.isNavigating,
    required this.sectionNames,
    this.suggestedBpm,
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
  final MetronomeState metronomeState;

  /// The metronome's own tempo. Always valid, never null.
  final int metronomeBpm;

  /// True during an active attempt, when tempo is fixed.
  final bool isBpmLocked;

  /// True while End Session completes; practice controls are disabled.
  final bool isFinishing;

  /// True while ending or already ended.
  final bool isEnding;

  /// True when ending failed and a retry is offered.
  final bool endFailed;

  // Derived capabilities. The transport renders from these and holds no
  // opinion of its own, so no control can be enabled for a state the
  // controller would refuse.
  final bool canGoNext;
  final bool canGoPrevious;
  final bool canPause;
  final bool canResume;
  final bool canEnd;
  final bool canStartFocus;
  final bool canFinishFocus;
  final bool canSelectExercise;
  final bool isNavigating;

  /// Every section in running order, for the section strip.
  final List<String> sectionNames;

  /// The selected exercise's recommendation, when it differs from [metronomeBpm].
  final int? suggestedBpm;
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

  /// Read from what was recorded, so the summary and History always agree.
  factory PracticeSummary.of(CompletedSession session) => PracticeSummary(
        routineName: session.run.templateNameSnapshot,
        activeDuration: session.run.activeDuration,
        pausedDuration: session.run.pausedDuration,
        sectionsVisited: session.sectionRuns
            .where((section) => section.activeDuration > Duration.zero)
            .length,
        sectionCount: session.sectionRuns.length,
        attemptCount: session.attempts.length,
      );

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
/// What the metronome is actually doing.
///
/// Distinct from "the user asked for it": the UI may only claim the metronome
/// is on once the platform has confirmed it started.
enum MetronomeState { off, starting, running, failed }

/// Where a session is in the business of ending.
///
/// [failed] is a real, recoverable state: the user is told, and may retry
/// without any risk of a second copy of the session being written.
enum EndSessionPhase { idle, finishing, failed, done }

class PracticeSessionController extends ChangeNotifier {
  PracticeSessionController({
    required this.plan,
    required MonotonicClock monotonic,
    required WallClock wall,
    required HistoryRepository history,
    required ProgressionQuery progression,
    required PracticeAudioBinding audio,
    required PracticeTheme theme,
    PracticeDeadlineScheduler deadlines = const NoopPracticeDeadlineScheduler(),
    ExerciseInsightLoader? insights,
    ActiveSessionRepository? activeSessions,
    ActiveSession? resume,
    BreakReminder? breakReminder,
    this.fields = PracticeFields.defaults,
    SectionCompletionMode completionMode = SectionCompletionMode.manual,
    int metronomeBpm = MetronomeBpm.defaultBpm,
    MetronomeSoundPack? soundPack,
    this.onMetronomeBpmChanged,
    Uuid? uuid,
    Duration tickInterval = const Duration(seconds: 1),
  })  : _completionMode = completionMode,
        _sessionMetronomeBpm =
            MetronomeBpm.clamp(resume?.metronomeBpm ?? metronomeBpm),
        _activeSessions = activeSessions,
        _resumed = resume,
        _breakReminder = breakReminder,
        _soundPack = soundPack ?? MetronomeSoundPacks.defaultPack,
        _deadlines = deadlines,
        _insights = insights,
        _monotonic = monotonic,
        _wall = wall,
        _history = history,
        _progression = progression,
        _audio = audio,
        _theme = theme,
        _uuid = uuid ?? const Uuid(),
        _tickInterval = tickInterval;

  final PracticePlan plan;
  final MonotonicClock _monotonic;
  final WallClock _wall;
  final HistoryRepository _history;
  final ProgressionQuery _progression;
  final PracticeAudioBinding _audio;
  final PracticeTheme _theme;
  final PracticeDeadlineScheduler _deadlines;

  /// Loads the derived figures for a selection. Optional: without it the
  /// practice screen simply shows no statistics.
  final ExerciseInsightLoader? _insights;

  /// Which optional fields the user wants to see.
  final PracticeFields fields;

  /// Null when the player turned it off.
  final BreakReminder? _breakReminder;

  /// Whether to suggest a rest. It never pauses or stops anything.
  bool get isBreakDue => _breakReminder?.isDue ?? false;

  void _observeBreak() =>
      _breakReminder?.observe(now: _now, active: _state.activeAt(_now));

  ExerciseInsight _insight = ExerciseInsight.empty;

  /// Derived statistics for the current selection. Never stored.
  ExerciseInsight get insight => _insight;
  final Uuid _uuid;
  final Duration _tickInterval;

  /// Fixed for the life of the session. Changing the rule under a running
  /// timer would make the same tick mean two different things.
  final SectionCompletionMode _completionMode;

  late SessionState _state =
      plan.toSessionState(completionMode: _completionMode);
  Duration _now = Duration.zero;
  Timer? _ticker;

  /// Where the running session is saved. Without it nothing is saved until the
  /// session ends.
  final ActiveSessionRepository? _activeSessions;

  /// The interrupted session this one continues, if any.
  final ActiveSession? _resumed;

  late final String _sessionRunId =
      _resumed?.sessionRunId ?? const Uuid().v4();
  late final Map<String, String> _sectionRunIds = {
    for (final section in plan.sections) section.id: const Uuid().v4(),
    for (final section in _resumed?.sections ?? const <ActiveSection>[])
      section.sectionTemplateId: section.sectionRunId,
  };

  /// Completed attempts, buffered until the session ends so history is written
  /// in one transaction rather than in fragments.
  final List<ExerciseAttempt> _attempts = [];
  final Map<String, AttemptOutcome> _outcomes = {};
  final Map<String, int> _qualityScores = {};
  final Map<String, int> _fatigueRatings = {};

  /// Deadline ids native has sounded but Dart has not yet reconciled.
  final Set<String> _deliveredByNative = {};

  /// Bumped on every dispatch, including plain ticks.
  ///
  /// The timer readouts listen to THIS; the rest of the screen listens to the
  /// controller. A tick that changes nothing but the clock repaints the timer
  /// area alone instead of rebuilding the exercise list, the metronome panel
  /// and the transport once a second.
  final ValueNotifier<int> timerTick = ValueNotifier<int>(0);

  /// A cheap signature of everything the screen's STRUCTURE depends on.
  ///
  /// When it is unchanged, a dispatch was a clock refresh and nothing more.
  Object _structureSignature() => Object.hashAll([
        _state.status,
        _state.currentIndex,
        _state.focus.status,
        _state.focus.selectedSlotId,
        _state.focus.attemptId,
        _state.autoAdvancePending,
        _metronomeState,
        _endPhase,
        _awaitingRating?.id,
        _attempts.length,
        _sessionMetronomeBpm,
        suggestedBpm,
        isBreakDue,
      ]);
  final Map<String, String> _details = {};

  /// Persists the user's preferred tempo. Called at boundaries, never per
  /// slider frame.
  final void Function(int bpm)? onMetronomeBpmChanged;

  DateTime? _startedAtUtc;

  /// The metronome's OWN tempo.
  ///
  /// Never null, never derived from a selection: the metronome must work with
  /// nothing selected, in a section with no exercises, and for an exercise that
  /// carries no BPM. An exercise's BPM is a recommendation the user may copy in.
  int _sessionMetronomeBpm;

  /// The metronome's voice for this session. Chosen in settings, not by the
  /// visual theme.
  final MetronomeSoundPack _soundPack;

  MetronomeState _metronomeState = MetronomeState.off;
  String? _metronomeError;

  /// True once dispose() has run. Every await in this class re-checks it.
  bool _disposed = false;

  /// Guards the 1 Hz ticker against overlapping dispatches.
  bool _tickInFlight = false;

  /// Guards against a double tap creating two attempts, or ending one twice.
  bool _startingFocus = false;
  bool _finishingFocus = false;

  /// Guards a rapid double tap on an exercise row from racing itself.
  bool _selecting = false;

  /// True while a section change is executing.
  bool _navigating = false;

  /// Guards Pause and Resume, which are one control with two labels.
  bool _pauseInFlight = false;

  /// The tempo the running attempt was started at.
  int? _attemptBpm;

  /// Whether the metronome was running when practice was paused.
  bool _metronomeWasRunning = false;

  /// How long a burst of BPM changes is collapsed before reaching native.
  static const Duration _bpmPushInterval = Duration(milliseconds: 120);

  EndSessionPhase _endPhase = EndSessionPhase.idle;
  String? _endFailure;

  /// Written exactly once, however many times ending is attempted.
  bool _historyCommitted = false;

  /// What the player chose for a session that ran long.
  bool? _trimToPlan;

  /// Fixed at the first attempt, so a retry records the same end time.
  DateTime? _endedAtUtc;

  /// Coalesces native tempo updates while the user drags the slider.
  Timer? _bpmPush;
  int? _lastPushedBpm;

  int? _stagedBpmOverride;
  ProgressionState? _progressionState;
  PracticeSummary? _summary;

  /// The most recently finished attempt, awaiting an optional rating.
  ExerciseAttempt? _awaitingRating;

  SessionState get state => _state;
  PracticeSummary? get summary => _summary;
  ExerciseAttempt? get awaitingRating => _awaitingRating;
  /// The metronome's tempo, always valid.
  int get metronomeBpm => _sessionMetronomeBpm;

  MetronomeState get metronomeState => _metronomeState;
  String? get metronomeError => _metronomeError;

  /// True only when the platform has confirmed the engine is running.
  bool get metronomeEnabled => _metronomeState == MetronomeState.running;

  /// Tempo is fixed for the duration of an attempt, so bpmUsed keeps meaning.
  bool get isBpmLocked => _state.focus.isActive;

  /// True while End Session is running. Practice controls are disabled.
  bool get isFinishing => _endPhase == EndSessionPhase.finishing;

  /// True when ending failed and the user may retry.
  bool get endFailed => _endPhase == EndSessionPhase.failed;

  /// True while ending or already ended — practice controls stay disabled.
  bool get isEnding => _endPhase != EndSessionPhase.idle;

  EndSessionPhase get endPhase => _endPhase;

  // --- capabilities --------------------------------------------------------
  //
  // Every transport control renders from these. The UI holds no opinion of its
  // own about what is possible, so a button can never be enabled for a state
  // the controller would refuse.

  bool get isNavigating => _navigating;

  /// True once ending has begun. Nothing may mutate the session after that.
  bool get _locked => isEnding || _disposed;

  bool get canGoNext => !_locked && !_navigating && _state.canGoNext;

  bool get canGoPrevious => !_locked && !_navigating && _state.canGoPrevious;

  bool canGoToSection(int index) =>
      !_locked && !_navigating && _state.canGoToSection(index);

  bool get canPause =>
      !_locked && !_pauseInFlight && _state.status != SessionStatus.paused &&
      _state.isNavigable;

  bool get canResume =>
      !_locked && !_pauseInFlight && _state.status == SessionStatus.paused;

  /// A failed completion may be retried; a finished one may not be re-ended.
  bool get canEnd =>
      !_disposed &&
      _endPhase != EndSessionPhase.finishing &&
      _endPhase != EndSessionPhase.done;

  bool get canSelectExercise =>
      !_locked && !_navigating && !_selecting && !_state.focus.isActive;

  bool get canStartFocus =>
      !_locked &&
      !_navigating &&
      !_startingFocus &&
      _state.focus.status == FocusStatus.selected;

  bool get canFinishFocus =>
      !_disposed && !_finishingFocus && _state.focus.isActive;

  /// The exercise's recommendation, when it differs from the current tempo.
  ///
  /// Offered as an explicit action; selecting an exercise never changes the
  /// running tempo on its own.
  int? get suggestedBpm {
    final staged = _stagedBpmOverride ?? _state.focus.stagedBpm;
    if (staged == null || staged == _sessionMetronomeBpm) return null;
    return MetronomeBpm.isValid(staged) ? staged : null;
  }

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
      metronomeEnabled: metronomeEnabled,
      metronomeState: _metronomeState,
      metronomeBpm: _sessionMetronomeBpm,
      isBpmLocked: isBpmLocked,
      isFinishing: isFinishing,
      isEnding: isEnding,
      endFailed: endFailed,
      canGoNext: canGoNext,
      canGoPrevious: canGoPrevious,
      canPause: canPause,
      canResume: canResume,
      canEnd: canEnd,
      canStartFocus: canStartFocus,
      canFinishFocus: canFinishFocus,
      canSelectExercise: canSelectExercise,
      isNavigating: isNavigating,
      sectionNames: [for (final section in _state.sections) section.name],
      suggestedBpm: suggestedBpm,
      stagedBpm: _stagedBpmOverride ?? _state.focus.stagedBpm,
      progression: _progressionState,
      attemptCount: _attempts.length,
    );
  }

  // --- lifecycle -----------------------------------------------------------

  Future<void> startSession() async {
    if (_state.status != SessionStatus.idle) return;

    final resumed = _resumed;
    if (resumed != null) return _continue(resumed);

    _startedAtUtc = _wall.nowUtc();
    await _dispatch(StartSession(startedAtUtc: _startedAtUtc!));
    _startTicker();
  }

  /// Puts an interrupted session back, paused.
  ///
  /// Paused rather than running: the player has only just opened the app, and
  /// time spent picking up the guitar is not practice.
  Future<void> _continue(ActiveSession saved) async {
    _now = await _monotonic.elapsed();
    if (_disposed) return;

    _startedAtUtc = saved.startedAtUtc;
    _state = saved.toSessionState(_now);
    _observeBreak();
    _attempts.addAll(saved.attempts);
    _outcomes.addAll(saved.outcomes);
    _qualityScores.addAll(saved.qualityScores);
    _fatigueRatings.addAll(saved.fatigueRatings);
    _details.addAll(saved.details);
    _attemptBpm = saved.focus?.bpmUsed;
    _startTicker();
    _notify();

    final slotId = saved.focus?.slotId;
    final exercise = slotId == null ? null : plan.exerciseBySlotId(slotId);
    if (exercise == null) return;
    _progressionState = await _evaluateProgression(exercise);
    await _loadInsight(exercise);
  }

  // --- saving as it happens ------------------------------------------------

  /// The most practice a killed app can lose.
  static const Duration saveInterval = Duration(seconds: 5);

  Duration? _lastSaveAt;
  Future<void>? _saving;
  bool _saveAgain = false;

  /// The session as it stands, for saving and for recording alike.
  ActiveSession _snapshot(DateTime atUtc) {
    final focus = _state.focus;
    return ActiveSession(
      sessionRunId: _sessionRunId,
      templateId: plan.template.id,
      routineName: plan.routineName,
      startedAtUtc: _startedAtUtc ?? atUtc,
      savedAtUtc: atUtc,
      timezoneOffsetMinutes: _wall.timezoneOffsetMinutes,
      completionMode: _state.completionMode,
      currentIndex: _state.currentIndex,
      autoAdvancePending: _state.autoAdvancePending,
      metronomeBpm: _sessionMetronomeBpm,
      sections: [
        for (final section in _state.sections)
          ActiveSection(
            sectionRunId: _sectionRunIds[section.sectionTemplateId]!,
            sectionTemplateId: section.sectionTemplateId,
            name: section.name,
            position: section.position,
            plannedDuration: section.plannedDuration,
            activeDuration: section.activeAt(_now),
            pausedDuration: section.pausedAt(_now),
            targetCueEmitted: section.targetCueEmitted,
          ),
      ],
      attempts: [..._attempts],
      outcomes: {..._outcomes},
      qualityScores: {..._qualityScores},
      fatigueRatings: {..._fatigueRatings},
      details: {..._details},
      focus: !focus.isActive
          ? null
          : ActiveFocus(
              attemptId: focus.attemptId ?? _uuid.v4(),
              exerciseId: focus.selectedExerciseId,
              slotId: focus.selectedSlotId,
              exerciseName: focus.selectedExerciseName ??
                  currentL10n.term('Unknown exercise'),
              startedAtUtc: focus.startedAtUtc ?? atUtc,
              activeDuration: focus.activeAt(_now),
              pausedDuration: focus.pausedAt(_now),
              targetCueEmitted: focus.targetCueEmitted,
              targetDuration: focus.targetDuration,
              targetBpm: focus.targetBpm,
              stagedBpm: focus.stagedBpm,
              bpmUsed: _attemptBpm ?? focus.stagedBpm,
              tuningLabel: focus.tuningLabel,
              detail: focus.practiceDetailDraft,
            ),
    );
  }

  /// Saves what has happened so far. Never throws, and never holds practice up.
  void _requestSave() {
    // Nothing may be written once ending begins: a late save would bring a
    // recorded session back as an interrupted one.
    if (_activeSessions == null || _locked || !_state.isNavigable) return;
    _lastSaveAt = _now;
    if (_saving != null) {
      _saveAgain = true;
      return;
    }
    _saving = _saveUntilCurrent().whenComplete(() => _saving = null);
  }

  Future<void> _saveUntilCurrent() async {
    do {
      _saveAgain = false;
      try {
        await _activeSessions!.save(_snapshot(_wall.nowUtc()));
      } on Object catch (error) {
        // The next save is seconds away, and practice matters more.
        _log('could not save the running session', error);
      }
    } while (_saveAgain && !_locked);
  }

  /// Saves right now. Called when the app leaves the screen, because Android
  /// may close it without another word.
  Future<void> saveProgress() async {
    await tick();
    _requestSave();
    await _saving;
  }

  /// The sections that look forgotten, as they stand at this moment.
  Future<List<SectionRun>> longSections() async {
    if (!_state.isNavigable) return const [];
    await tick();
    final now = _wall.nowUtc();
    return _snapshot(now)
        .toCompletedSession(
          endedAtUtc: now,
          timezoneOffsetMinutes: _wall.timezoneOffsetMinutes,
          newId: _uuid.v4,
        )
        .longSections;
  }

  void _startTicker() {
    _ticker?.cancel();
    // The ticker triggers a refresh. It is NOT a time source: every dispatch
    // reads the monotonic clock afresh.
    _ticker = Timer.periodic(_tickInterval, (_) => tick());
  }

  /// Exposed so tests can drive the loop deterministically without waiting.
  Future<void> tick() async {
    if (_disposed) return;
    if (_state.status == SessionStatus.finished) return;

    // A tick is a refresh, not a time source. If the previous one is still
    // waiting on the platform clock, skipping this one loses nothing: the next
    // tick reads the current monotonic time anyway. Queueing them instead
    // would let replies land out of order and the timer jump backwards.
    if (_tickInFlight) return;
    _tickInFlight = true;
    try {
      await _dispatch(const Tick());
      final last = _lastSaveAt;
      if (_state.status != SessionStatus.paused &&
          (last == null || _now - last >= saveInterval)) {
        _requestSave();
      }
      await _syncMetronome();
    } finally {
      _tickInFlight = false;
    }
  }

  /// Notices an engine that stopped without being asked to from here: Stop
  /// pressed on the notification, or the audio output dying. Without this the
  /// switch stayed on over silence.
  Future<void> _syncMetronome() async {
    if (_disposed || _metronomeState != MetronomeState.running) return;

    final MetronomeStatus status;
    try {
      status = await _audio.metronomeStatus();
    } on Object catch (error) {
      _log('metronome status failed', error);
      return;
    }

    if (_disposed || _metronomeState != MetronomeState.running) return;
    if (status.isRunning) return;

    if (status.failedSilently) {
      _metronomeState = MetronomeState.failed;
      _metronomeError = 'The metronome stopped.';
    } else {
      _metronomeState = MetronomeState.off;
    }
    _notify();
  }

  /// One control, two labels. Rapid taps cannot interleave pause and resume.
  Future<void> togglePause() =>
      _state.status == SessionStatus.paused ? resume() : pause();

  Future<void> pause() async {
    if (!canPause) return;
    _pauseInFlight = true;
    _notify();
    try {
      await _pause();
    } finally {
      _pauseInFlight = false;
      _notify();
    }
  }

  Future<void> _pause() async {
    await _dispatch(const PauseSession());

    // Silenced while paused, but remembered: resuming brings it back.
    if (_metronomeState == MetronomeState.running) {
      _metronomeWasRunning = true;
      try {
        await _audio.stopMetronome();
      } on AudioException catch (error) {
        _log('stopMetronome failed on pause', error);
      }
      _metronomeState = MetronomeState.off;
      _notify();
    }
  }

  Future<void> resume() async {
    if (!canResume) return;
    _pauseInFlight = true;
    _notify();
    try {
      await _resume();
    } finally {
      _pauseInFlight = false;
      _notify();
    }
  }

  Future<void> _resume() async {
    await _dispatch(const ResumeSession());

    if (!_metronomeWasRunning) return;
    _metronomeWasRunning = false;

    final started = await _startMetronome();
    if (_disposed) return;
    _metronomeState =
        started ? MetronomeState.running : MetronomeState.failed;
    _notify();
  }

  /// The one navigation pathway.
  ///
  /// Next, Previous and any direct section tap all arrive here, so there is a
  /// single guard, a single set of bounds checks and a single in-flight lock —
  /// rather than one algorithm per button, which is what made the transport
  /// unreliable.
  Future<void> goToSection(int index) async {
    if (!canGoToSection(index)) return;

    // Ten taps must not enqueue ten navigations.
    _navigating = true;
    _notify();
    try {
      await _dispatch(GoToSection(index: index, atUtc: _wall.nowUtc()));
    } finally {
      // Restored even on failure: a thrown navigation must never leave the
      // transport permanently disabled.
      _navigating = false;
      _notify();
    }
  }

  Future<void> nextSection() => goToSection(_state.currentIndex + 1);

  Future<void> previousSection() => goToSection(_state.currentIndex - 1);

  /// Ends the session and commits its history.
  ///
  /// Ordered so the UI reacts first and the user waits only for the write that
  /// must not be lost. Instrumented with a [Stopwatch] purely for performance
  /// measurement — practice time comes from the monotonic clock and nothing
  /// here contributes to it.
  /// Ends the session and commits its history.
  ///
  /// **Idempotent and retryable.** Each phase records what it did, so a retry
  /// skips work already completed and can never write a second copy of the
  /// session. A failure leaves the screen in a recoverable state rather than a
  /// permanently disabled one.
  ///
  /// [trimToPlan] cuts forgotten sections to their planned time. A retry keeps
  /// the first answer.
  Future<void> endSession({bool trimToPlan = false}) async {
    if (_disposed) return;
    // Already finished and committed: nothing to do, and the summary is ready.
    if (_endPhase == EndSessionPhase.done) return;
    // One end at a time — but a FAILED attempt may be retried, which the old
    // one-way `_finishing` latch made impossible.
    if (_endPhase == EndSessionPhase.finishing) return;

    _endPhase = EndSessionPhase.finishing;
    _trimToPlan ??= trimToPlan;
    _endFailure = null;
    // Immediately, before any awaited work: the screen shows a finishing state
    // and every practice control disables.
    _notify();

    final total = Stopwatch()..start();
    final step = Stopwatch();
    endTimings.clear();

    try {
      final endedAtUtc = _endedAtUtc ??= _wall.nowUtc();

      // 1. The reducer. Idempotent: a finished session transitions to itself,
      //    so a retry re-runs this harmlessly.
      step.start();
      await _dispatch(EndSession(endedAtUtc: endedAtUtc));
      _recordPhase('reducer', step);

      _ticker?.cancel();
      _ticker = null;
      _bpmPush?.cancel();
      _bpmPush = null;

      // 2. Audio. Bounded: a wedged platform channel must not hold the user in
      //    a "Finishing…" state forever. Silence is best-effort; the write is
      //    what matters.
      step
        ..reset()
        ..start();
      if (_metronomeState != MetronomeState.off) {
        try {
          await _audio.stopMetronome().timeout(_platformTimeout);
        } on Object catch (error) {
          _log('stopMetronome failed while ending', error);
        }
        _metronomeState = MetronomeState.off;
      }
      _recordPhase('audio stop', step);

      // 3. The one thing worth waiting for, and the one thing that must not
      //    happen twice.
      step
        ..reset()
        ..start();
      if (!_historyCommitted) {
        // A save already on its way has to land before history does.
        await _saving;
        await _persistCompletedSession(endedAtUtc);
        _historyCommitted = true;
      }
      _recordPhase('history transaction', step);

      // 4. Off the critical path.
      step
        ..reset()
        ..start();
      unawaited(
        _deadlines.cancelAll().catchError(
              (Object error) => _log('cancelAll failed while ending', error),
            ),
      );
      _recordPhase('deadline cleanup (detached)', step);

      _endPhase = EndSessionPhase.done;
    } on Object catch (error, stack) {
      // A failure that stops the session being saved must be visible and
      // recoverable. Previously it left the button disabled and the user with
      // no way forward.
      _endPhase = EndSessionPhase.failed;
      _endFailure = "This session couldn't be saved.";
      _log('endSession failed in phase ${endTimings.keys.length + 1}', error);
      developer.log(
        'end session failure',
        name: 'practice.session',
        error: error,
        stackTrace: stack,
        level: 1000,
      );
    } finally {
      endTimings['TOTAL'] = total.elapsedMilliseconds;
      _notify();
    }
  }

  void _recordPhase(String name, Stopwatch step) {
    endTimings[name] = step.elapsedMilliseconds;
  }

  /// A wedged platform channel must not trap the user in a finishing state.
  static const Duration _platformTimeout = Duration(seconds: 3);

  /// Millisecond timings from the last End Session, for the diagnostics view.
  final Map<String, int> endTimings = {};

  /// Why completion failed, in words a guitarist can act on.
  String? get endFailure => _endFailure;

  /// True once history is safely written. A retry never writes it again.
  bool get historyCommitted => _historyCommitted;

  // --- exercise focus ------------------------------------------------------

  /// Selecting is inert: no timer, no audio, no attempt, no BPM change.
  ///
  /// It does compute a progression recommendation and stage it, which is a
  /// display value the user may edit before Start Focus.
  /// Selects an exercise, or deselects it when it is already selected.
  ///
  /// Tapping is a toggle, because selection is inert: it starts nothing and
  /// changes nothing, so the reverse must be available the same way. Locked
  /// during an active attempt — the attempt owns the exercise until it ends.
  Future<void> toggleExercise(PlannedExercise exercise) async {
    if (!canSelectExercise) return;
    _selecting = true;

    try {
      if (_state.focus.selectedSlotId == exercise.id) {
        await clearSelection();
      } else {
        await selectExercise(exercise);
      }
    } finally {
      _selecting = false;
    }
  }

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

    await _loadInsight(exercise);
  }

  /// Fetches the derived figures for a selection, once.
  ///
  /// Never on a tick: these come from history, and a 1 Hz database read would
  /// undo the rendering work of the last stabilisation pass.
  Future<void> _loadInsight(PlannedExercise exercise) async {
    final loader = _insights;
    if (loader == null) return;

    try {
      final insight = await loader(
        exerciseId: exercise.exercise.id,
        exerciseSlotId: exercise.id,
        // The effective policy: a slot override replaces the exercise default
        // entirely, exactly as progression already resolves it.
        policy: exercise.slot.progressionOverride ??
            exercise.exercise.defaultProgression,
      );
      if (_disposed) return;
      _insight = insight;
      _notify();
    } on Object catch (error) {
      _log('could not load exercise insight', error);
    }
  }

  Future<void> clearSelection() async {
    if (_state.focus.isActive) return;
    _progressionState = null;
    _stagedBpmOverride = null;
    _insight = ExerciseInsight.empty;
    await _dispatch(const ClearSelection());
  }

  /// Adjusts the exercise's staged tempo — its recommendation for the attempt.
  ///
  /// Deliberately does NOT touch the metronome. The two are independent: the
  /// metronome's tempo is what the user chose to hear, and it changes only
  /// through [setMetronomeBpm] or an explicit [useSuggestedBpm].
  Future<void> setStagedBpm(int bpm) async {
    if (_state.focus.isActive) return;
    _stagedBpmOverride = bpm;
    await _dispatch(SetStagedBpm(bpm));
  }

  Future<void> setPracticeDetail(String? text) async {
    if (_state.focus.isActive) return;
    await _dispatch(SetDetailDraft(text));
  }

  Future<void> startFocus() async {
    if (_disposed) return;
    if (!canStartFocus) return;
    _startingFocus = true;

    try {
      // The attempt's identity is minted here, not in the reducer, and it makes
      // the focus deadline unique per attempt.
      final attemptId = _uuid.v4();

      // The tempo this attempt runs at, snapshotted before it starts.
      //
      // With the metronome driving the attempt, the metronome's tempo IS the
      // tempo used. With it silent, the exercise's staged BPM is the best
      // record of intent, and null is honest when there is none.
      _attemptBpm = metronomeEnabled
          ? _sessionMetronomeBpm
          : (_stagedBpmOverride ?? _state.focus.stagedBpm);

      await _dispatch(
        StartFocus(startedAtUtc: _wall.nowUtc(), attemptId: attemptId),
      );
    } finally {
      _startingFocus = false;
    }
  }

  Future<void> finishFocus() async {
    if (!canFinishFocus) return;
    _finishingFocus = true;

    try {
      await _dispatch(FinishFocus(endedAtUtc: _wall.nowUtc()));
    } finally {
      _finishingFocus = false;
    }
  }

  /// Records an optional outcome for the attempt just finished.
  ///
  /// [AttemptOutcome.unrated] means "skip" and stores nothing, which is what
  /// the absence of an assessment already signifies.
  Future<void> rateLastAttempt(
    AttemptOutcome outcome, {
    int? qualityScore,
    int? fatigueRating,
  }) async {
    final attempt = _awaitingRating;
    if (attempt == null) return;

    if (outcome == AttemptOutcome.unrated) {
      _outcomes.remove(attempt.id);
    } else {
      _outcomes[attempt.id] = outcome;
    }
    // Optional and independent of the outcome: a Skip may still carry a
    // quality score the user gave before deciding not to rate it.
    if (qualityScore != null) _qualityScores[attempt.id] = qualityScore;
    if (fatigueRating != null) _fatigueRatings[attempt.id] = fatigueRating;

    _awaitingRating = null;
    _requestSave();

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

  /// Turns the metronome on or off.
  ///
  /// The UI is told it is running **only after the platform confirms it**. The
  /// previous code set the flag first, so a refused start looked like success:
  /// the switch showed ON and nothing played.
  Future<void> setMetronomeEnabled(bool enabled) async {
    if (!enabled) {
      _metronomeState = MetronomeState.off;
      _metronomeError = null;
      _notify();
      try {
        await _audio.stopMetronome();
      } on AudioException catch (error) {
        _log('stopMetronome failed', error);
      }
      return;
    }

    if (_metronomeState == MetronomeState.starting) return;

    _metronomeState = MetronomeState.starting;
    _metronomeError = null;
    _notify();

    final started = await _startMetronome();
    if (_disposed) return;

    _metronomeState =
        started ? MetronomeState.running : MetronomeState.failed;
    _notify();
  }

  /// Starts the engine at the session tempo. Returns whether it is running.
  ///
  /// There is deliberately no `if (bpm == null) return` here: the metronome
  /// owns its tempo, so a valid BPM always exists.
  Future<bool> _startMetronome() async {
    try {
      await _audio.startMetronome(
        theme: _theme,
        bpm: _sessionMetronomeBpm,
        accentPattern: AccentPattern.firstOfBar(4),
        pack: _soundPack,
      );
      _lastPushedBpm = _sessionMetronomeBpm;
      return true;
    } on AudioException catch (error) {
      // A failure the user can act on, and a diagnostic that survives.
      _metronomeError = "The metronome couldn't start.";
      _log('startMetronome failed', error);
      return false;
    } on Object catch (error) {
      _metronomeError = "The metronome couldn't start.";
      _log('startMetronome failed', error);
      return false;
    }
  }

  /// Sets the metronome's tempo.
  ///
  /// Immediate in the UI; the native update is coalesced so dragging a slider
  /// cannot flood the platform channel. Never restarts the engine — tempo
  /// changes on the running stream, preserving beat continuity.
  void setMetronomeBpm(int bpm, {bool commit = false}) {
    if (isBpmLocked || isEnding) return;

    final next = MetronomeBpm.clamp(bpm);
    if (next != _sessionMetronomeBpm) {
      _sessionMetronomeBpm = next;
      _notify();
    }

    if (commit) {
      _bpmPush?.cancel();
      _bpmPush = null;
      _pushBpmToEngine();
      // Persisted at a boundary, never per slider frame: a drag must not write
      // to SQLite forty times.
      onMetronomeBpmChanged?.call(_sessionMetronomeBpm);
      return;
    }

    _bpmPush?.cancel();
    _bpmPush = Timer(_bpmPushInterval, _pushBpmToEngine);
  }

  /// Applies the exercise's recommendation to the metronome, on request only.
  ///
  /// Selecting an exercise never does this by itself — a guitarist should not
  /// get a different tempo just because they tapped a name.
  void useSuggestedBpm() {
    final suggested = suggestedBpm;
    if (suggested == null) return;
    setMetronomeBpm(suggested, commit: true);
  }

  Future<void> _pushBpmToEngine() async {
    if (_disposed) return;
    if (_metronomeState != MetronomeState.running) return;
    if (_lastPushedBpm == _sessionMetronomeBpm) return;

    final target = _sessionMetronomeBpm;
    try {
      await _audio.setBpm(target);
      _lastPushedBpm = target;
    } on AudioException catch (error) {
      _log('setBpm failed', error);
    }
  }

  /// notifyListeners, but never after disposal.
  ///
  /// Every notification goes through here. An async operation suspended on a
  /// platform channel can outlive the screen, and notifying a disposed
  /// ChangeNotifier throws.
  void _notify() {
    if (_disposed) return;
    // The timer listeners are downstream of every change, not only of ticks.
    timerTick.value++;
    notifyListeners();
  }

  /// Diagnostics that survive a release build's silence.
  void _log(String message, Object error) {
    developer.log(
      message,
      name: 'practice.session',
      error: error,
      level: 900,
    );
  }

  // --- reducer plumbing ----------------------------------------------------

  Future<void> _dispatch(SessionEvent event) async {
    if (_disposed) return;

    // Read the authoritative clock for every dispatch. The ticker never
    // supplies a time of its own.
    _now = await _monotonic.elapsed();

    // The channel reply can arrive after the screen is gone.
    if (_disposed) return;

    // Capture the section BEFORE the transition: an attempt auto-finished by
    // navigation belongs to the section being left, not the one arrived at.
    final sectionIndexBefore = _state.currentIndex;
    final signatureBefore = _structureSignature();

    final transition = reduce(_state, event, _now);
    _state = transition.next;
    _observeBreak();

    final structureBefore = signatureBefore;

    // Effects are side effects: one failing must not abort the rest, and must
    // never leave the state transition half-applied.
    for (final effect in transition.effects) {
      if (_disposed) return;
      try {
        await _applyEffect(effect, sectionIndexBefore);
      } on Object catch (error) {
        _log('effect ${effect.runtimeType} failed', error);
      }
    }

    if (_disposed) return;

    // A pure clock refresh repaints the timers; anything else rebuilds.
    if (_structureSignature() == structureBefore) {
      timerTick.value++;
    } else {
      _requestSave();
      _notify();
    }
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
      // The tempo actually in force when the attempt began, which is the
      // metronome's when it is driving and the exercise's staging otherwise.
      bpmUsed: _attemptBpm ?? completed.bpmUsed,
      targetBpm: completed.targetBpm,
      tuningSnapshot: completed.tuningSnapshot,
      startedAtUtc: completed.startedAtUtc,
      endedAtUtc: completed.endedAtUtc,
    );

    _attempts.add(attempt);
    _awaitingRating = attempt;
    _attemptBpm = null;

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

  Future<void> _persistCompletedSession(DateTime endedAtUtc) async {
    final finished = _snapshot(endedAtUtc).toCompletedSession(
      endedAtUtc: endedAtUtc,
      timezoneOffsetMinutes: _wall.timezoneOffsetMinutes,
      newId: _uuid.v4,
    );
    final session = _trimToPlan! ? finished.trimmedToPlan() : finished;

    // ONE transaction, replacing the run write plus one awaited statement per
    // rating and per detail. That pattern cost a commit each on the path the
    // user waits on, and a crash between them left attempts without their
    // ratings.
    await _history.persistCompletedSession(session);
    _summary = PracticeSummary.of(session);
  }

  @override
  void dispose() {
    if (_disposed) return;
    // Set FIRST: every awaited operation in this class checks it, so anything
    // already suspended on a platform channel returns without notifying.
    _disposed = true;

    _ticker?.cancel();
    _ticker = null;
    _bpmPush?.cancel();
    _bpmPush = null;

    // timerTick is deliberately NOT disposed here. A parent State's dispose
    // runs before its children's, so the widgets listening to it are still
    // mounted at this point — disposing it would make their own dispose throw
    // when they detach. It holds nothing but a listener list, and dies with
    // this object.

    // A session abandoned by a disposed screen must not leave alarms armed or
    // the metronome playing over the rest of the app.
    if (_state.status != SessionStatus.finished) {
      unawaited(
        _deadlines.cancelAll().catchError(
              (Object error) => _log('cancelAll failed on dispose', error),
            ),
      );
    }
    if (_metronomeState != MetronomeState.off) {
      unawaited(
        _audio.stopMetronome().catchError(
              (Object error) => _log('stopMetronome failed on dispose', error),
            ),
      );
      _metronomeState = MetronomeState.off;
    }

    super.dispose();
  }
}
