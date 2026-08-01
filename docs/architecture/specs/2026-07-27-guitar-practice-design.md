# SPEC-1 Guitar Practice — Architecture & Method

**Status:** FROZEN (Method v6 — v5 plus the tempo-progression and attempt-outcome amendment)
**Date:** 2026-07-27
**Platform:** Android first (Samsung Galaxy S20 FE reference device), Flutter

Further architecture changes only upon a concrete constraint discovered during
implementation.

---

## Core principle

> **Practice content is data. Application capabilities are features.**

"Triads", "Alternate Picking", "Ear Training" are content. Running a session,
timing exercises, playing a metronome, saving history are features. Nothing in
the content list is hard-coded into business logic.

## MVP principle

> Can a guitarist create a structured practice session, see how their practice
> time is divided, practise through it with a reliable metronome, and have the
> result saved locally?

If yes, the MVP has achieved its purpose.

---

## 1. Package graph

```
                  ┌────────────────────────────────────────┐
                  │        apps/guitar_practice_app        │
                  │  UI · view-models · themes · DI ·      │
                  │  runtime layer · effect→audio mapping  │
                  └──┬───────┬──────────────┬───────┬──────┘
                     │       │              │       │
        ┌────────────┘       │              │       └────────────┐
        ▼                    ▼              ▼                    ▼
┌───────────────┐   ┌────────────────┐  ┌──────────────────┐  ┌────────────────────┐
│ practice_core │◀──│ practice_data  │  │ practice_audio_  │◀─│ practice_audio_    │
│ pure Dart     │   │ drift · DAOs   │  │      api         │  │      android       │
│ models        │   │ repo impls     │  │ MetronomeCtrl    │  │ MethodChannel      │
│ reducers      │   └────────────────┘  │ PracticeCuePlayer│  │ Kotlin FGS         │
│ PracticeCue   │                       │ + fakes          │  └────────────────────┘
└───────────────┘                       └──────────────────┘
```

**Permitted edges**

```
app → practice_core            practice_data        → practice_core
app → practice_data            practice_audio_android → practice_audio_api
app → practice_audio_api
app → practice_audio_android
```

**Forbidden**

- Any edge upward toward the app.
- Any edge between the persistence branch and the audio branch.
- `practice_core → practice_audio_api` — core emits semantic cues only.
- `practice_core →` anything Flutter, platform, persistence, UI, or audio.

**`practice_core` dependency rule.** Pure Dart. CI enforces *direction plus an
allowlist*, not a ban on all external packages:

| Allowed | Forbidden |
|---|---|
| Dart SDK | `flutter`, `flutter_test` |
| Allowlisted pure-Dart utilities (`meta`, `collection`, `uuid`, annotation-only packages) | any persistence, platform, audio, or UI package |
| | any other workspace package |

Adding to the allowlist is a deliberate, reviewable change.

**Tooling.** Dart pub workspaces (`resolution: workspace`). No Melos.

---

## 2. Time

MethodChannel is asynchronous and nothing pretends otherwise.

```dart
// practice_core — contracts only. The reducers NEVER call either of these.
abstract interface class MonotonicClock {
  Future<Duration> elapsed();      // async by nature: platform-backed
}

abstract interface class WallClock {
  DateTime nowUtc();
  int get timezoneOffsetMinutes;
}

// practice_core — the reducer stays a pure synchronous function
SessionTransition reduce(SessionState state, SessionEvent event, Duration monotonicNow);
```

**The runtime layer resolves time; the reducer receives it.** `SessionRuntime`,
in the app package, owns the 1 Hz ticker:

```
tick → await monotonicClock.elapsed() → reduce(state, Tick, now) → apply effects
```

Wall-clock values enter through event payloads (`start(startedAtUtc:)`,
`end(endedAtUtc:)`), never by a reducer calling a clock.

**Android implementation:** MethodChannel → `SystemClock.elapsedRealtimeNanos()`,
authoritative and inclusive of device suspend, from the first commit. Dart's
`Stopwatch` is backed by `CLOCK_MONOTONIC`, which stops during suspend and would
under-report a session left running with the screen off.

If a 1 Hz channel hop ever proves costly, the optimisation is to correlate once
and interpolate between syncs, re-synchronising on every lifecycle resume. That
is an optimisation, not the design, and is not in the MVP.

**Duration concepts, kept distinct:**

| Concept | Definition | Source |
|---|---|---|
| Wall duration | `endedAtUtc − startedAtUtc` | WallClock · derived · informational only |
| Active practice duration | Time in `running` or overrun | MonotonicClock · **authoritative** |
| Paused duration | Time in `paused` | MonotonicClock · authoritative |
| Overrun | `max(0, active − target)` | derived, never stored |

Active and paused come from the monotonic clock and are authoritative. Wall
duration comes from the calendar clock and is reporting only. The two are
deliberately never reconciled, so a clock change or DST shift cannot corrupt
practice totals.

---

## 3. Domain model

### 3.1 Content tier — mutable · soft-delete · revisioned

Carries `createdAtUtc`, `updatedAtUtc`, `deletedAtUtc?`, `revision`.

| Entity | Fields |
|---|---|
| `SessionTemplate` | `name`, `description?` — total duration **derived**, never stored |
| `SectionTemplate` | `sessionTemplateId`, `name`, **`plannedDuration`**, `position`, `description?`, `notes?` |
| `ExerciseSlot` | `sectionTemplateId`, `exerciseId`, `position`, `bpmOverride?`, `targetBpmOverride?`, `focusTargetDuration?`, `progressionOverride?`, `tuningOverride?` |
| `Exercise` | `name`, `description?`, `instructions?`, `defaultBpm?`, `targetBpm?`, `defaultFocusDuration?`, `defaultProgression?`, `defaultTuningLabel?` |

**Resolution chain** for every optional value: `slot override → exercise default
→ null`. Null means the feature is absent — no focus target means the focus timer
counts up with no cue.

**Progression resolves as a whole object, never field-by-field.** A slot's
`progressionOverride` replaces the exercise's `defaultProgression` entirely.
Merging two partial policies would produce combinations neither the exercise nor
the slot author intended.

**When a progression policy resolves, it is authoritative for tempo.**
`bpmOverride` and `targetBpmOverride` apply only when no policy resolves — they
are the static-tempo path. A slot never uses both.

#### Tuning — descriptive metadata only

`defaultTuningLabel?` on `Exercise` and `tuningOverride?` on `ExerciseSlot` are
free-text labels resolving `slot override → exercise default → null`.

Examples: `Standard` · `Drop D` · `D Standard` · `Open G` · `D A D G A D`

They exist so practice content can state what tuning is intended, nothing more.
The app displays the label and never interprets it.

**Explicit non-goals.** None of the following will be built:

- tuning detection
- pitch detection
- automatic retuning
- a tuning rules engine, validation, or normalisation of labels

The string is opaque to the application. `D A D G A D` and `DADGAD` are simply
two different labels, and the app has no opinion about either.

### 3.2 History tier — append-only machine facts, no lifecycle metadata

| Entity | Fields |
|---|---|
| `SessionRun` | `templateId?`, `templateNameSnapshot`, `startedAtUtc`, `endedAtUtc`, `practiceLocalDate` (indexed), `timezoneOffsetMinutes`, `plannedDuration`, `activeDuration`, `pausedDuration`, `completionStatus` |
| `SectionRun` | `sessionRunId`, `sectionTemplateId?`, `sectionNameSnapshot`, `position`, `plannedDuration`, `activeDuration`, `pausedDuration`, `status` |
| `ExerciseAttempt` | `sessionRunId`, `sectionRunId`, `exerciseId?`, `exerciseSlotId?`, `exerciseNameSnapshot`, `targetDuration?`, `activeDuration`, `pausedDuration`, `bpmUsed?`, `targetBpm?`, `startedAtUtc`, `endedAtUtc` |

`SessionRun` carries **no** `sessionNote` — user-authored text lives in §3.3.
`ExerciseAttempt` carries **no** outcome or rating — user judgement lives in §3.3.

`exerciseSlotId?` records the progression *context* the attempt happened in, so
"Alternate Picking in my speed-training slot" and "Alternate Picking in my
warm-up slot" are separately trackable while `exerciseId` still aggregates them.

`overrun = max(0, activeDuration − targetDuration)` — derived, null when no
target. `attemptNumber` is **derived** by ordering on `startedAtUtc` within the
run, never stored. `sectionRunId` is non-null: an attempt cannot exist outside a
section.

### 3.3 User-authored tier — mutable · editable · soft-delete · revisioned

Carries `createdAtUtc`, `updatedAtUtc`, `deletedAtUtc?`, `revision`.

| Entity | Fields | Meaning |
|---|---|---|
| `SessionNote` | `sessionRunId`, `text` | free note about the whole session |
| `PracticeDetail` | `exerciseAttemptId`, `text` | **"What exactly did I practise?"** — *"Minor legato over 4 strings"* |
| `AttemptAssessment` | `exerciseAttemptId`, `outcome` | **"How did it go?"** — `clean` · `shaky` · `failed` |
| `Observation` | `sessionRunId`, `exerciseId?`, `exerciseAttemptId?`, `exerciseNameSnapshot`, `text`, `bpmAtTime?`, `practiceLocalDate` | **"What did I notice?"** — *"Third finger loses strength around 125 BPM"* |

`PracticeDetail` and `AttemptAssessment` are each **0..1 per attempt**, enforced
by a unique index over non-deleted rows. Editing or deleting any of these never
touches the machine fact beneath it.

```dart
enum AttemptOutcome { unrated, clean, shaky, failed }
```

**The absence of an active `AttemptAssessment` is exactly equivalent to
`unrated`.** Setting an attempt back to unrated soft-deletes its assessment.
Rating never blocks anything: an attempt auto-finished by pressing Next stays
unrated until the user chooses to assess it, in post-session review or never.

### 3.4 Relationships

```
═══ CONTENT ══════════════════ mutable · revisioned ═══════════════════════

  SessionTemplate ─1:N─▶ SectionTemplate ─1:N─▶ ExerciseSlot ─N:1─▶ Exercise
                                                                       ▲
═══ HISTORY ═══════════ append-only · never rewritten ══════════════════╪══
                                                                       │
  SessionRun ─1:N─▶ SectionRun ─1:N─▶ ExerciseAttempt ···············▶ ┤
       │                                     │  │  │                   │
       │                        ┌────────────┘  │  └───────┐           │
       │                      1:0..1          1:0..1     1:0..1        │
       │                        ▼               ▼          ▼           │
       │               PracticeDetail   AttemptAssessment  │           │
       │                  (mutable)         (mutable)      │           │
       │                                                   │           │
       ├─1:N─▶ Observation ─0..1───────────────────────────┘ ········▶ ┘
       │                   (mutable)
       └─1:0..1─▶ SessionNote  ── mutable

  ──▶  owning relationship (cascade within tier)
  ····▶ soft reference: nullable id retained for cross-time queries,
        name snapshot retained for display. Never cascades.
```

`ExerciseAttempt` also soft-references `ExerciseSlot` via `exerciseSlotId?`,
carrying the progression context forward into history.

Every historical row carries **both** the original id (nullable, for cross-time
queries such as BPM progression) and a name snapshot (non-null, for display).
Renaming or soft-deleting content leaves history intact and readable.

### 3.5 Tempo progression

An explicit policy, not a rules engine. There is no rule DSL, no condition
builder, and no generic progression framework in the MVP.

```dart
class TempoProgressionPolicy {
  final int startBpm;
  final int targetBpm;
  final int incrementBpm;
  final int cleanAttemptsRequired;
}
```

The policy is **whole-or-nothing**: a policy with a start tempo but no increment
describes nothing, so the four fields are required *within* a policy and the
policy itself is nullable. An exercise or slot without one is fully valid and
uses static BPM instead.

**Progression is contextual.** Configuration lives primarily on `ExerciseSlot`,
with optional defaults inherited whole from `Exercise`. The same shared
`Exercise` therefore supports different goals in different templates —
`Alternate Picking` progressing 80→100 in a warm-up slot and 120→160 in a
speed-training slot — **without duplicating the exercise**.

**There is no current-BPM field on `Exercise`.** Current tempo is derived from
attempt history, never stored as mutable global state. Two routines practising
the same exercise cannot corrupt each other's progress.

#### Evaluation — pure Dart, in `practice_core`

```dart
class ProgressionState {
  final int currentBpm;
  final int consecutiveClean;
  final int cleanAttemptsRequired;
  final int recommendedNextBpm;
  final bool readyToAdvance;   // consecutiveClean >= cleanAttemptsRequired
  final bool atTarget;         // currentBpm >= policy.targetBpm
}

ProgressionState? evaluateProgression({
  required TempoProgressionPolicy? policy,
  required List<AttemptRecord> historyOldestFirst,  // (bpmUsed, outcome)
});
```

Returns `null` when no policy resolves — the exercise simply has no progression.

**Outcome rules**

| Outcome | Effect on the clean streak |
|---|---|
| `clean` | increments |
| `shaky` | resets |
| `failed` | resets |
| `unrated` | **halts the walk** — neither qualifies nor resets |

**Streak calculation.** `currentBpm` is the most recent attempt's `bpmUsed`, or
`policy.startBpm` when there is no history. Walk backwards from the most recent
attempt, counting while `outcome == clean && bpmUsed == currentBpm`. Stop at the
first attempt failing either condition. A tempo change therefore starts a fresh
streak, which is the intended behaviour.

**Recommended next BPM**

```
readyToAdvance ? min(currentBpm + incrementBpm, targetBpm) : currentBpm
```

Never exceeds `targetBpm`. Once `currentBpm` reaches it, `atTarget` is true and
the recommendation holds steady.

**The streak is derived, never stored.** Rating an attempt during post-session
review therefore updates progression retroactively and immediately, with no
recalculation job and no migration.

**Scope of the walk.** Attempts are filtered to the progression context —
matching `exerciseSlotId` when the policy came from a slot, matching `exerciseId`
when it came from an exercise default.

#### Application rules

- **Never during an active attempt.** Progression never changes BPM mid-attempt,
  for any reason.
- **Never forced.** Reaching the threshold produces a *recommendation*, not a
  mutation.
- **Preselected, then editable.** On selecting an exercise, `recommendedNextBpm`
  is staged into `FocusState.bpm` as an editable value. The user may change it
  freely before pressing Start Focus. Selection remains inert — staging a number
  is not an audio side effect and does not touch the metronome.
- **Applied only at `startFocus`,** together with every other audio side effect.

---

## 4. Section timing state machine — authoritative

**States** `idle · running · paused · awaitingAdvance · finished`
**Events** `start · pause · resume · advance · previous · end · tick`
**Effects** `PracticeCue.sectionTargetReached · schedulePracticeDeadline · cancelPracticeDeadline`

```
   idle
     │ start
     ▼
  running ◀──────── resume ────────── paused
     │  ▲                               ▲
     │  └───── advance / previous ──┐   │ pause
     │                              │   │
     │ tick: sectionActive ≥ planned│   │
     │   ⟹ PracticeCue.sectionTargetReached (once)
     ▼                              │   │
awaitingAdvance ──── advance ───────┘   │
     │  │                               │
     │  └────────── pause ──────────────┘
     │ advance on last section
     ▼
  finished        ◀── end, from any non-idle state
```

```dart
class SectionProgress {
  Duration accumulatedActive;       // folded from completed visits only
  Duration? currentVisitStartedAt;  // monotonic; null unless this is the active section
  Duration currentVisitPaused;      // paused time accrued within the current visit
  Duration? pauseStartedAt;         // monotonic; non-null only while paused
  bool targetCueEmitted;            // once per section, for the run's lifetime
}
```

**Derivations (read-only, never mutate):**

```
running:       currentVisitActive = now − currentVisitStartedAt − currentVisitPaused
paused:        currentVisitActive = pauseStartedAt − currentVisitStartedAt − currentVisitPaused
not current:   currentVisitActive = 0

sectionActive  = accumulatedActive + currentVisitActive
sectionOverrun = max(0, sectionActive − plannedDuration)
```

**Folding happens only on `advance` / `previous` / `end` — never on `tick`:**

```
accumulatedActive    += currentVisitActive
currentVisitStartedAt = null
currentVisitPaused    = Duration.zero
pauseStartedAt        = null
```

`pause` sets `pauseStartedAt = now`. `resume` does
`currentVisitPaused += now − pauseStartedAt; pauseStartedAt = null`.

**Invariants**

- Sections **accumulate active duration across revisits**.
- `targetCueEmitted` is never reset — a revisited section that already cued stays
  silent.
- `tick` is idempotent: identical `monotonicNow` yields identical state and no
  repeated effects.
- `resume` derives its target state rather than storing one:
  `sectionActive ≥ plannedDuration ? awaitingAdvance : running`.
- Overrun accrued in `awaitingAdvance` counts as active practice duration. Paused
  time never does.

**`SectionCompletionMode`** lives in `SessionState`, so the reducer stays pure:

| Mode | On crossing `plannedDuration` |
|---|---|
| `manual` *(default)* | emit cue, enter `awaitingAdvance`, count overrun, wait for Next |
| `autoAdvance` | emit cue, then advance — **unless a focus attempt is active** (see §6) |

Auto-advance applies to **sections only**. It never switches exercises.

---

## 5. Exercise focus state machine — contained

A **separate reducer** in its own file, scoped to the active section. It never
sees `SessionState`.

```dart
class FocusState {
  FocusStatus status;              // idle · selected · running · paused
  String? selectedSlotId;
  String? practiceDetailDraft;     // optional, never required
  int? stagedBpm;                  // preselected from progression, user-editable
  int? targetBpm;                  // resolved: policy → slot → exercise → null
  ProgressionState? progression;   // null when no policy resolves
  Duration? targetDuration;        // resolved: slot → exercise → null
  Duration? startedAtMonotonic;
  Duration pausedTotal;
  Duration? pauseStartedAt;
  bool targetCueEmitted;
}
```

**States** `idle · selected · running · paused`
**Events** `selectExercise · clearSelection · setDetailDraft · setStagedBpm · startFocus · pauseFocus · resumeFocus · finishFocus · tick`
**Effects** `PracticeCue.exerciseTargetReached · recordAttempt · schedulePracticeDeadline · cancelPracticeDeadline`

```
   idle ──selectExercise──▶ selected ──startFocus──▶ running ⇄ paused
     ▲                        │  ▲                      │
     └──── clearSelection ────┘  └──── finishFocus ─────┘
                                        ⟹ recordAttempt

   while running:
     tick: attemptActive ≥ targetDuration
       ⟹ PracticeCue.exerciseTargetReached (once)
          status UNCHANGED — timer continues into overrun
```

**Selection is inert.** `selectExercise` resolves and displays the staged BPM
(preselected from `ProgressionState.recommendedNextBpm` when a policy exists,
otherwise the static resolved BPM), the target duration, the progression status,
and the optional practice-detail field. `setStagedBpm` lets the user override the
staged value freely. Neither event does **any** of the following:

- start the focus timer
- start, stop, or reconfigure the metronome
- change the currently playing BPM
- change any audio setting
- create or record an `ExerciseAttempt`

Browsing the exercise list is audibly silent.

**`startFocus` is the only trigger for audio side effects.** It:

1. creates and starts a new `ExerciseAttempt`, recording `exerciseSlotId`
2. starts the focus timer from `00:00`
3. applies `stagedBpm` if one exists
4. configures the metronome for that exercise

**`finishFocus` returns to `selected`, not `idle`.** The exercise stays selected,
so pressing Start Focus again immediately creates the next attempt from `00:00`.

**No accumulation, ever.** `startFocus` always begins a fresh attempt.
Returning to Legato after Alternate Picking produces Attempt #2, never a resumed
Attempt #1. History keeps both as distinct facts; statistics may aggregate them
later.

```
attemptActive  = now − startedAtMonotonic − pausedTotal
attemptOverrun = max(0, attemptActive − targetDuration)   // null if no target
```

Reaching the target changes **nothing** about control flow: no stop, no exercise
switch, no section advance. One cue, then overrun, then the user decides.

---

## 6. Interaction between the two timers

Composition, not a merged reducer:

```dart
// practice_core/lib/src/session/session_reducer.dart
SessionTransition reduce(SessionState state, SessionEvent event, Duration now) {
  //  session-level events → sectionReduce(...)
  //  focus-level events   → focusReduce(state.focus, ...)
  //  tick                 → BOTH, effects concatenated
}
```

`SessionState` holds `FocusState? focus` for the current section only. Each file
stays small enough to hold in context at once.

| Situation | Rule |
|---|---|
| Section timer | Runs continuously throughout, unaffected by any focus activity |
| Session `pause` | Pauses **both** clocks; `resume` resumes both |
| `autoAdvance`, target reached, attempt running | Emit `sectionTargetReached`, set `autoAdvancePending`, continue **both** clocks into overrun. The attempt is never interrupted. On `finishFocus`: record the attempt, then perform the deferred advance. |
| Manual `advance` / `previous` / `end`, attempt running | Auto-finish the attempt at the current monotonic instant, preserving target duration, BPM, and snapshots; record it; then perform the transition. Never blocked — the navigation press is sufficient intent. |
| Section revisit | Starts with `FocusState.idle` — no selection carried over |
| Concurrency | Exactly one attempt at a time; `startFocus` is rejected while one runs |

**The two concepts never merge:**

| | Section | Exercise attempt |
|---|---|---|
| Across revisits | cumulative | new attempt every `startFocus` |
| Target cue | once per section per run | once per attempt |
| On target | cue, overrun, wait | cue, overrun, wait |
| Ends by | `advance` / `previous` / `end` | `finishFocus`, or explicit section/session navigation |

---

## 7. Semantic audio cue boundary

```
practice_core          PracticeCue.sectionTargetReached
  (pure Dart)          PracticeCue.exerciseTargetReached
       │                    ← no frequency, sample, or envelope, ever
       ▼
app runtime            cueMap:  PracticeCue → AudioCueId
       │               soundFor: AudioCueId → SoundSource (from active theme)
       ▼
practice_audio_api     PracticeCuePlayer.play(AudioCueId, SoundSource)
                       MetronomeController.start(MetronomeSpec)
       ▼
practice_audio_android Kotlin AudioTrack · foreground service
```

```dart
// practice_audio_api
enum AudioCueId { sectionTarget, exerciseTarget }

sealed class SoundSource {}
class AssetSound extends SoundSource { final String assetPath; }
class SynthSound extends SoundSource { /* envelope + partials, theme-supplied */ }

class MetronomeSpec {
  final int bpm;
  final int beatsPerBar;          // 1 = no accent
  final SoundSource regularBeat;
  final SoundSource accentedBeat;
}

abstract interface class MetronomeController {
  Future<void> start(MetronomeSpec spec);
  Future<void> stop();
  Future<void> setBpm(int bpm);
  Stream<MetronomeStatus> get status;
}

abstract interface class PracticeCuePlayer {
  Future<void> play(AudioCueId cue, SoundSource sound);
}
```

**Nothing in the architecture names a pitch.** No Hz value, timbre, sample, or
envelope appears in domain or application logic. A theme supplies the
`SoundSource` for regular beats, accented beats, and both cues. Themes may later
vary pitch, timbre, samples, synthesis, and envelope while preserving the
semantic identities.

**Distinguishability is a theme obligation and a spike acceptance criterion:**
section and exercise cues must be clearly distinguishable from the metronome
while a guitar is being played, and from each other.

---

## 8. Practice deadline boundary

Exercise focus targets carry the same background obligation as section targets,
so the abstraction is not section-specific.

```dart
enum PracticeDeadlineType { sectionTarget, exerciseTarget }

class PracticeDeadline {
  final String id;                 // identity, for de-duplication
  final PracticeDeadlineType type;
  final Duration atMonotonic;
}

// app-layer boundary
abstract interface class PracticeDeadlineScheduler {
  Future<void> schedule(PracticeDeadline deadline);
  Future<void> cancel(String deadlineId);
  Future<void> cancelAll();
}
```

Both reducers emit `schedulePracticeDeadline` / `cancelPracticeDeadline`. The
section reducer schedules section targets; the focus reducer schedules focus
targets.

```
   practice_core reducers
     emit: schedulePracticeDeadline(PracticeDeadline) · cancelPracticeDeadline(id)
              │
              ▼
   app · PracticeDeadlineScheduler (interface)
              │
              ▼
   Android implementation — decided at implementation stage
     · may be serviced by the audio foreground service *if it happens to be active*
     · must NOT require the metronome to be playing
     · candidate: AlarmManager with ELAPSED_REALTIME_WAKEUP, which consumes
       exactly the elapsedRealtime value the reducers already produce
```

**A focus target must cue at 10:00 with the phone locked whether or not the
metronome is playing.** Section timing and focus timing must both work in
silence.

**Native may produce sound; only Dart may change state.** On resume the reducers
re-derive from `elapsedRealtimeNanos()` and reach the correct state unaided. The
deadline `id` lets the app-layer adapter suppress a duplicate cue for a deadline
native already fired.

**The state machines stay in Dart.** No part of them is ported to Kotlin.

---

## 9. Theme architecture

```dart
class PracticeTheme {
  final String id;                       // stored in settings; the only persisted value
  final String name;
  final VisualProfile visual;
  final BrandingProfile branding;
  final AudioProfile audio;
}
```

```
PracticeTheme
├── VisualProfile     colours · fonts · typography · spacing · cards · buttons ·
│                     timer appearance · progress appearance
├── BrandingProfile   logo · icon identity · theme artwork
└── AudioProfile      regular metronome click · accented metronome click ·
                      exercise target cue · section target cue
```

- Lives entirely in the app package. **No Flutter theme object ever enters
  `practice_core`.**
- `VisualProfile` reaches widgets through a single `ThemeExtension`. Widgets read
  tokens; no widget declares a colour, font, or spacing value.
- `AudioProfile` maps `AudioCueId` and metronome beats to `SoundSource` values —
  the theme decides how practice *sounds*, and `practice_audio_api` receives
  plain data.
- `ThemeRegistry` maps `themeId → PracticeTheme`. **Adding a theme is a data file
  plus assets — no screen changes, no practice-logic changes.**
- Fonts and theme assets are declared centrally and referenced only through the
  profiles. Never scattered through feature widgets.
- One complete theme is built first; a second minimal theme proves the registry
  works.

---

## 10. Persistence

Nothing has shipped, so this is **schema v1** — no migration burden, no legacy
tables.

| Table | Notes |
|---|---|
| `session_templates`, `section_templates`, `exercise_slots`, `exercises` | content tier, lifecycle columns |
| `session_runs`, `section_runs`, `exercise_attempts` | append-only, **no** lifecycle columns |
| `session_notes`, `practice_details`, `attempt_assessments`, `observations` | user-authored, lifecycle columns |
| `settings` | `section_completion_mode`, `theme_id`, `keep_screen_on` |

- `exercise_slots` carries `focus_target_duration`, `bpm_override`,
  `target_bpm_override`, `tuning_override`, and four nullable progression columns:
  `progression_start_bpm`, `progression_target_bpm`, `progression_increment_bpm`,
  `progression_clean_attempts_required`.
- `exercises` carries `default_focus_duration`, `default_bpm`, `target_bpm`,
  `default_tuning_label`, and the same four progression columns as defaults.
- **Progression columns are all-or-none.** The repository rejects a partially
  populated policy; a policy is written and read as a whole object.
- `exercise_attempts` carries a nullable `exercise_slot_id`.
- `practice_details` and `attempt_assessments` each have a **unique index on
  `exercise_attempt_id` over non-deleted rows**.
- `observations` has a nullable `exercise_attempt_id`.

**Indexes:** `session_runs(practice_local_date)`,
`exercise_attempts(exercise_id, started_at_utc)` for aggregate BPM history,
`exercise_attempts(exercise_slot_id, started_at_utc)` for contextual progression
walks, `observations(exercise_id)`.

Storage is `drift`. The migration test harness and schema snapshots ship in the
persistence stage, proving v1→v2 works before any user has data worth
protecting. **Schema changes are never resolved by deleting a user's database.**

---

## 11. Android platform configuration

**Audio foreground service**

- `FOREGROUND_SERVICE` — declared.
- `FOREGROUND_SERVICE_MEDIA_PLAYBACK` — declared. Service type `mediaPlayback`,
  per current Android and Google Play guidance for user-initiated background
  audio.
- `POST_NOTIFICATIONS` — requested for visibility only. It does **not** gate
  starting the foreground service, and the app must never gate metronome start
  on it. The service still supplies its required notification; when drawer
  permission is denied the notification is not shown there, but Android may
  still surface the running service through system UI such as the active-apps
  indicator and the foreground-services task manager.
- `WAKE_LOCK` — **not declared** unless implementation proves a concrete need.

**Audio spike acceptance criteria (Samsung Galaxy S20 FE)**

| Criterion | Measure |
|---|---|
| Timing stability | Cumulative drift vs. external reference, 10 min @ 120 BPM |
| Underruns | `AudioTrack.getUnderrunCount()` across a sustained run |
| BPM changes | Applied with no audible glitch or dropped beat |
| Accented beats | Accent pattern audibly correct and stable |
| Cue over metronome | Both cues play over a running metronome without glitch |
| Cue distinguishability | Both cues distinguishable from the metronome, and from each other, while playing guitar |
| Screen lock | Uninterrupted playback |
| Backgrounding | Uninterrupted playback; task-swipe behaviour defined |
| Start / stop | Latency measured; clean termination, no tail artefacts |
| Elapsed accuracy | Session active duration correct across device suspend |

Failure of any criterion changes only the implementation behind
`practice_audio_api`.

---

## 11a. Reference device and deployment policy

### Reference hardware

| | |
|---|---|
| Device | Samsung Galaxy S20 FE 5G |
| Model | `SM-G781B` |
| SoC variant | **Snapdragon** |
| OS | Android 13 / API 33 |
| ABI | arm64 |

All Android acceptance measurements are validated against this exact device
first. Exynos variants and other Android hardware may behave differently; that
is future compatibility work, not an MVP blocker.

### Deployment policy

**The reference device is a reference, not a build target.** Development builds
are never pushed to it automatically.

**Prohibited without explicit per-stage approval:**

- `flutter run` against the physical device
- `flutter install` against the physical device
- `adb install`
- any automatic APK deployment
- any automatic application launch on the device

**Normal per-stage verification** uses unit tests, widget tests, integration
tests that do not require the handset, `dart analyze`, `flutter analyze`,
`tools/arch_check`, and — where a stage needs Android build verification —
`flutter build apk` with inspection of the resulting artifact.

```
develop → test → build APK → verify artifact → continue
```

**Real-device testing happens at release-candidate points chosen by the project
owner**, not per stage:

```
build APK → hand over the APK → owner installs it manually
          → real-device testing → fix device-specific issues → next APK
```

Read-only device queries such as `adb devices` and `adb shell getprop`, used to
verify the toolchain, are acceptable. Anything that writes to, installs on, or
launches on the device requires explicit approval first.

## 12. Testing strategy

| Layer | Approach |
|---|---|
| `practice_core` | Pure synchronous unit tests with plain `Duration` values — section transitions, revisit accumulation, attempt non-accumulation, cue-once guarantees, overrun, pause arithmetic, deferred auto-advance, auto-finish on navigation |
| `practice_data` | In-memory SQLite; drift schema snapshot and migration tests |
| `practice_audio_api` | Contract tests against the fakes |
| App | View-model tests; golden tests on practice and overview screens |
| Manual, S20 FE | The full spike criteria table above |

No test sleeps. A complete 75-minute session lifecycle runs in milliseconds.

---

## 13. Manual-control defaults

The application assists practice; it does not dictate it.

- Exercises are optional — a section is fully practisable with none.
- Exercise selection is manual and inert.
- Start Focus is manual.
- Finish Focus is manual.
- Exercise targets only cue; they never stop, switch, or advance anything.
- Section targets only cue by default.
- Next is manual by default.
- Optional automatic section advancement is available in Settings, applies to
  sections only, and never interrupts a running attempt.
- Tempo progression is optional. An exercise with a static BPM, or no BPM at
  all, remains fully valid.
- Attempt rating is optional and never blocks navigation. Unrated is a normal,
  permanent state.

**This must remain valid and easy:**

```
Technique — 20 min
```

with no exercises, no BPM, no progression, and no ratings. Advanced tracking must
never make the simple path harder to use.

### Protected behaviours

These are not to be simplified for implementation convenience:

- Exercise target reached → cue once, continue into overrun, **never** force
  Finish Focus.
- Section target reached, `manual` → cue once, continue into overrun, wait.
- Section target reached, `autoAdvance`, attempt active → cue once, set
  `autoAdvancePending`, **never** interrupt the running attempt.

---

## 14. Stage roadmap

Stages run **sequentially**. Each stage: clean start → implement only that
scope → run tests → analyse/run the app where applicable → present results →
await approval → commit.

| Stage | Goal |
|---|---|
| **S0** | Toolchain & repository skeleton |
| **S1** | `practice_core` — domain, section reducer, focus reducer, timer interaction, `PracticeCue` effects, **`TempoProgressionPolicy`, whole-object progression resolution, `AttemptOutcome`, progression evaluator, clean-streak and recommended-next-BPM calculation, with tests for all of it** |
| **S2** | Android audio spike — metronome, accent, exercise cue, section cue, screen lock/background, cue over metronome, timing and underrun measurements |
| **S3** | `practice_data` — schema v1, repositories, attempts, `PracticeDetail`, **`AttemptAssessment`**, `Observation`, `SessionNote`, **progression configuration persistence, progression query indexes**, migration harness |
| **S4** | Theme foundation — `PracticeTheme`, three profiles, `ThemeRegistry`, first theme, second stub theme proving replacement |
| **S5** | `practice_audio` — API, Android implementation, fakes, theme audio wiring |
| **S6** | Content/session editing — **including optional progression settings: start BPM, target BPM, increment, clean attempts required** |
| **S7** | Practice mode — simple section-only mode, optional exercises, selection, Start Focus, Finish Focus, both timers, **progression-aware BPM display with the recommendation preselected and editable** |
| **S8** | Review/history — attempts, practice details, **attempt rating (clean · shaky · failed · unrated)**, observations, session notes, **BPM + outcome history, progression information** |
| **S9** | Settings and ergonomics — completion mode, theme picker, keep-screen-on, large touch targets, guitar-in-hands usability |
| **S10** | Background `PracticeDeadlineScheduler` — section and exercise target cues, working with the metronome silent, Dart authoritative |
| **S11** | Open-source readiness |

Detailed task-by-task plans are written immediately before each stage begins, so
they reflect what earlier stages taught us. Later stages are never executed
early.

---

## 15. Future capabilities — recorded, not scoped

Accepted as worth building eventually. **Neither is in the MVP, in Stage 1, or in
any stage plan.** Recorded here so the ideas are not lost and so the domain is
not accidentally designed in a way that blocks them.

### 15.1 Exercise variation and key sequencing

Drive an exercise through a sequence of keys rather than repeating it in one:

- chromatic
- circle of fifths
- random keys
- further strategies as they emerge

Naturally belongs at `ExerciseSlot` level, alongside the other per-context
configuration, so it can be added later without disturbing the shared `Exercise`.
Studied from `optilude/guitar-practice` and independently designed if built. See
`docs/research/reference-apps.md`.

**Not implemented. No field, no enum, no persistence.**

### 15.2 Goals above practice templates

An organising layer above `SessionTemplate`, grouping templates by intent
("get fluent with CAGED") rather than by schedule. Adds a hierarchy level, so it
is post-MVP at the earliest.

**Not implemented. No entity, no table.**
