# Stage 1 — `practice_core` Domain and Reducers — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the complete pure-Dart domain of the application — models, tempo progression, the section timing state machine, the exercise focus state machine, and their composition — with exhaustive tests and zero dependencies on Flutter, persistence, platform, or audio.

**Architecture:** Everything lands in `packages/practice_core`. The reducers are pure synchronous functions `(state, event, monotonicNow) → (state, effects)`. They never call a clock, never touch audio, never generate an id, and never perform I/O. Wall-clock instants enter through event payloads. Time arithmetic uses a `Duration` supplied by the caller. Effects are semantic values the app layer interprets later.

**Tech Stack:** Dart 3.12.2, `meta` for `@immutable`, `test` for the suite. No code generation, no `freezed`, no `build_runner` — hand-written immutable classes keep the stage fast and the allowlist clean.

**Reference:** `docs/superpowers/specs/2026-07-27-guitar-practice-design.md` (Method v6, FROZEN) — especially §3 (domain), §4 (section machine), §5 (focus machine), §6 (interaction), §7 (cues), §8 (deadlines).

---

## Scope

**In scope:** content-tier models, history-tier models, user-authored models, `TempoProgressionPolicy` with whole-object resolution, `AttemptOutcome`, the progression evaluator, `PracticeCue` and `PracticeDeadline`, the section reducer, the focus reducer, their composition, and clock contracts with fakes.

**Explicitly out of scope, deferred with reasons:**

- **Repository interfaces → S3.** Method §14 does not list them in S1, and an interface written before its first implementation is speculative. They are defined in S3 where a real drift implementation shapes them.
- **Persistence, drift, schema → S3.**
- **Audio contracts → S5.** `practice_core` never depends on `practice_audio_api`; it emits semantic cues only.
- **The Android `elapsedRealtimeNanos` implementation → the app package.** S1 defines only the `MonotonicClock` contract and a fake.
- **Key sequencing and a goals layer.** Recorded in Method §15 as future capabilities. Not built.

## Two interpretations of the frozen Method, flagged before coding

1. **`pauseFocus` / `resumeFocus` are not public events.** Method §5 lists them among focus events and includes a `paused` focus status, while §6 states that session pause pauses *both* clocks. Exposing a separate user-facing focus pause would contradict §6. They are therefore implemented as internal transitions that the composition drives from session pause/resume. `FocusStatus.paused` exists exactly as specified.
2. **Session `activeDuration` and `pausedDuration` are derived by summing sections**, not tracked as separate session-level counters. Two sources for one number will eventually disagree; the sections already hold the truth.

## File structure

```
packages/practice_core/
├── lib/
│   ├── practice_core.dart                        barrel; the only public entry point
│   ├── testing.dart                              fakes for consumers' tests
│   └── src/
│       ├── common/
│       │   ├── lifecycle.dart                    createdAt/updatedAt/deletedAt/revision
│       │   └── clocks.dart                       MonotonicClock, WallClock contracts
│       ├── content/
│       │   ├── tempo_progression_policy.dart
│       │   ├── exercise.dart
│       │   ├── exercise_slot.dart
│       │   ├── section_template.dart
│       │   ├── session_template.dart
│       │   └── effective_config.dart             slot → exercise → null resolution
│       ├── progression/
│       │   ├── attempt_outcome.dart
│       │   ├── progression_state.dart
│       │   └── progression_evaluator.dart
│       ├── history/
│       │   ├── session_run.dart
│       │   ├── section_run.dart
│       │   └── exercise_attempt.dart
│       ├── notes/
│       │   ├── session_note.dart
│       │   ├── practice_detail.dart
│       │   ├── attempt_assessment.dart
│       │   └── observation.dart
│       └── session/
│           ├── practice_cue.dart
│           ├── practice_deadline.dart
│           ├── completed_attempt.dart
│           ├── session_effect.dart
│           ├── session_event.dart
│           ├── section_progress.dart
│           ├── section_reducer.dart
│           ├── focus_state.dart
│           ├── focus_reducer.dart
│           ├── session_state.dart
│           └── session_reducer.dart
└── test/
    ├── support/fixtures.dart
    ├── common/clocks_test.dart
    ├── content/effective_config_test.dart
    ├── progression/progression_evaluator_test.dart
    └── session/
        ├── section_reducer_test.dart
        ├── focus_reducer_test.dart
        ├── session_reducer_test.dart
        └── session_lifecycle_test.dart
```

Every file has one responsibility and stays small enough to hold in context at once.

---

## Task 1: Package layout and the barrel file

**Files:**
- Modify: `packages/practice_core/lib/practice_core.dart`
- Delete: `packages/practice_core/test/practice_core_test.dart`

- [ ] **Step 1: Remove the Stage 0 placeholder test**

```bash
cd /c/Users/Hossam/guitar_practice && rm packages/practice_core/test/practice_core_test.dart
```

The `practiceCorePackageName` smoke test existed only to prove the package resolved. Real tests replace it now.

- [ ] **Step 2: Reduce the barrel to an empty, documented entry point**

Replace `packages/practice_core/lib/practice_core.dart` entirely:

```dart
/// Pure Dart domain models and session reducers for structured guitar practice.
///
/// This library must never depend on Flutter, persistence, platform, audio, or
/// UI packages. Enforced by `tools/arch_check` in CI.
///
/// See `docs/superpowers/specs/2026-07-27-guitar-practice-design.md`.
library;

// Exports are added by each task in this stage.
```

- [ ] **Step 3: Verify the package still analyzes**

```bash
cd /c/Users/Hossam/guitar_practice && dart analyze packages/practice_core
```

Expected: `No issues found!`

- [ ] **Step 4: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "chore(core): clear Stage 0 placeholder ahead of the domain"
```

---

## Task 2: Lifecycle metadata and the content tier

**Files:**
- Create: `packages/practice_core/lib/src/common/lifecycle.dart`
- Create: `packages/practice_core/lib/src/content/tempo_progression_policy.dart`
- Create: `packages/practice_core/lib/src/content/exercise.dart`
- Create: `packages/practice_core/lib/src/content/exercise_slot.dart`
- Create: `packages/practice_core/lib/src/content/section_template.dart`
- Create: `packages/practice_core/lib/src/content/session_template.dart`
- Create: `packages/practice_core/test/support/fixtures.dart`
- Test: `packages/practice_core/test/content/content_models_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/content/content_models_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

void main() {
  group('TempoProgressionPolicy', () {
    test('is whole-or-nothing: all four fields are required together', () {
      const policy = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );

      expect(policy.startBpm, 90);
      expect(policy.targetBpm, 140);
      expect(policy.incrementBpm, 5);
      expect(policy.cleanAttemptsRequired, 3);
    });

    test('compares by value, so resolution can swap policies safely', () {
      const a = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );
      const b = TempoProgressionPolicy(
        startBpm: 90,
        targetBpm: 140,
        incrementBpm: 5,
        cleanAttemptsRequired: 3,
      );

      expect(a, equals(b));
    });
  });

  group('Exercise', () {
    test('needs only an id and a name; every practice property is optional', () {
      final exercise = Exercise(
        id: 'ex-1',
        name: 'Find melodies by ear',
        lifecycle: Lifecycle.initial(DateTime.utc(2026, 7, 27)),
      );

      expect(exercise.name, 'Find melodies by ear');
      expect(exercise.defaultBpm, isNull);
      expect(exercise.targetBpm, isNull);
      expect(exercise.defaultFocusDuration, isNull);
      expect(exercise.defaultProgression, isNull);
      expect(exercise.defaultTuningLabel, isNull);
    });

    test('carries an opaque tuning label the domain never interprets', () {
      final exercise = Exercise(
        id: 'ex-2',
        name: 'Open tuning riff',
        defaultTuningLabel: 'D A D G A D',
        lifecycle: Lifecycle.initial(DateTime.utc(2026, 7, 27)),
      );

      expect(exercise.defaultTuningLabel, 'D A D G A D');
    });
  });

  group('SectionTemplate', () {
    test('planned duration is a typed Duration, never a string', () {
      final section = sectionTemplateFixture(
        name: 'Technique',
        plannedDuration: const Duration(minutes: 30),
      );

      expect(section.plannedDuration, const Duration(minutes: 30));
      expect(section.name, 'Technique');
    });

    test('accepts any free-text name, because section kinds are not an enum', () {
      final section = sectionTemplateFixture(name: 'Sight Reading');
      expect(section.name, 'Sight Reading');
    });
  });

  group('Lifecycle', () {
    test('initial() starts at revision 1 and is not deleted', () {
      final lifecycle = Lifecycle.initial(DateTime.utc(2026, 7, 27));

      expect(lifecycle.revision, 1);
      expect(lifecycle.deletedAtUtc, isNull);
      expect(lifecycle.createdAtUtc, lifecycle.updatedAtUtc);
    });

    test('isDeleted reflects the tombstone', () {
      final live = Lifecycle.initial(DateTime.utc(2026, 7, 27));
      final dead = live.deleted(DateTime.utc(2026, 8, 1));

      expect(live.isDeleted, isFalse);
      expect(dead.isDeleted, isTrue);
      expect(dead.revision, 2);
    });
  });
}
```

- [ ] **Step 2: Write the test fixtures**

Create `packages/practice_core/test/support/fixtures.dart`. Fixtures keep lifecycle noise out of every test and give sensible defaults:

```dart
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
```

- [ ] **Step 3: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/content/content_models_test.dart
```

Expected: FAIL — `Undefined name 'TempoProgressionPolicy'` and similar.

- [ ] **Step 4: Write `lifecycle.dart`**

```dart
import 'package:meta/meta.dart';

/// Mutation metadata carried by editable content and user-authored text.
///
/// Machine-recorded history does NOT carry this — see Method §3.2.
@immutable
class Lifecycle {
  const Lifecycle({
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.revision,
    this.deletedAtUtc,
  });

  /// A freshly created entity: revision 1, never touched, not deleted.
  factory Lifecycle.initial(DateTime nowUtc) => Lifecycle(
        createdAtUtc: nowUtc,
        updatedAtUtc: nowUtc,
        revision: 1,
      );

  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  final DateTime? deletedAtUtc;
  final int revision;

  bool get isDeleted => deletedAtUtc != null;

  /// Records an edit: bumps the revision and the update time.
  Lifecycle touched(DateTime nowUtc) => Lifecycle(
        createdAtUtc: createdAtUtc,
        updatedAtUtc: nowUtc,
        deletedAtUtc: deletedAtUtc,
        revision: revision + 1,
      );

  /// Soft-deletes: history referencing this entity stays readable.
  Lifecycle deleted(DateTime nowUtc) => Lifecycle(
        createdAtUtc: createdAtUtc,
        updatedAtUtc: nowUtc,
        deletedAtUtc: nowUtc,
        revision: revision + 1,
      );

  @override
  bool operator ==(Object other) =>
      other is Lifecycle &&
      other.createdAtUtc == createdAtUtc &&
      other.updatedAtUtc == updatedAtUtc &&
      other.deletedAtUtc == deletedAtUtc &&
      other.revision == revision;

  @override
  int get hashCode =>
      Object.hash(createdAtUtc, updatedAtUtc, deletedAtUtc, revision);
}
```

- [ ] **Step 5: Write `tempo_progression_policy.dart`**

```dart
import 'package:meta/meta.dart';

/// An explicit tempo progression policy. Not a rules engine.
///
/// Whole-or-nothing: a policy with a start tempo but no increment describes
/// nothing, so all four fields are required. The policy itself is nullable
/// wherever it appears — an exercise without one is fully valid.
@immutable
class TempoProgressionPolicy {
  const TempoProgressionPolicy({
    required this.startBpm,
    required this.targetBpm,
    required this.incrementBpm,
    required this.cleanAttemptsRequired,
  });

  final int startBpm;
  final int targetBpm;
  final int incrementBpm;

  /// Consecutive clean attempts at the current tempo before the next tempo is
  /// recommended.
  final int cleanAttemptsRequired;

  @override
  bool operator ==(Object other) =>
      other is TempoProgressionPolicy &&
      other.startBpm == startBpm &&
      other.targetBpm == targetBpm &&
      other.incrementBpm == incrementBpm &&
      other.cleanAttemptsRequired == cleanAttemptsRequired;

  @override
  int get hashCode =>
      Object.hash(startBpm, targetBpm, incrementBpm, cleanAttemptsRequired);
}
```

- [ ] **Step 6: Write `exercise.dart`**

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import 'tempo_progression_policy.dart';

/// A reusable practice exercise, shared across every session template.
///
/// There is deliberately NO current-BPM field: current tempo is derived from
/// attempt history so two routines cannot corrupt each other's progress.
@immutable
class Exercise {
  const Exercise({
    required this.id,
    required this.name,
    required this.lifecycle,
    this.description,
    this.instructions,
    this.defaultBpm,
    this.targetBpm,
    this.defaultFocusDuration,
    this.defaultProgression,
    this.defaultTuningLabel,
  });

  final String id;
  final String name;
  final String? description;
  final String? instructions;
  final int? defaultBpm;
  final int? targetBpm;
  final Duration? defaultFocusDuration;
  final TempoProgressionPolicy? defaultProgression;

  /// Free-text tuning label, e.g. 'Standard', 'Drop D', 'D A D G A D'.
  ///
  /// Descriptive only. The application never parses, validates, normalises, or
  /// detects tuning — see Method §3.1.
  final String? defaultTuningLabel;

  final Lifecycle lifecycle;
}
```

- [ ] **Step 7: Write `exercise_slot.dart`**

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import 'tempo_progression_policy.dart';

/// Placement of a shared [Exercise] inside one section template.
///
/// Per-context configuration lives here, so the same exercise can carry
/// different tempo goals in different templates without being duplicated.
@immutable
class ExerciseSlot {
  const ExerciseSlot({
    required this.id,
    required this.sectionTemplateId,
    required this.exerciseId,
    required this.position,
    required this.lifecycle,
    this.bpmOverride,
    this.targetBpmOverride,
    this.focusTargetDuration,
    this.progressionOverride,
    this.tuningOverride,
  });

  final String id;
  final String sectionTemplateId;
  final String exerciseId;
  final int position;

  final int? bpmOverride;
  final int? targetBpmOverride;

  /// Optional focus target for one attempt. Never drives the section timer.
  final Duration? focusTargetDuration;

  /// Replaces the exercise default entirely when present — never merged.
  final TempoProgressionPolicy? progressionOverride;

  final String? tuningOverride;

  final Lifecycle lifecycle;
}
```

- [ ] **Step 8: Write `section_template.dart`**

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// A section of a practice session template.
///
/// [name] is free text. Section kinds are deliberately NOT an enum: a user
/// wanting 'Sight Reading' must not need a developer or a migration.
@immutable
class SectionTemplate {
  const SectionTemplate({
    required this.id,
    required this.sessionTemplateId,
    required this.name,
    required this.plannedDuration,
    required this.position,
    required this.lifecycle,
    this.description,
    this.notes,
  });

  final String id;
  final String sessionTemplateId;
  final String name;

  /// The only input to the section timer.
  final Duration plannedDuration;

  final int position;
  final String? description;
  final String? notes;
  final Lifecycle lifecycle;
}
```

- [ ] **Step 9: Write `session_template.dart`**

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// A reusable practice session. Total duration is derived from its sections and
/// is never stored.
@immutable
class SessionTemplate {
  const SessionTemplate({
    required this.id,
    required this.name,
    required this.lifecycle,
    this.description,
  });

  final String id;
  final String name;
  final String? description;
  final Lifecycle lifecycle;
}
```

- [ ] **Step 10: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/common/lifecycle.dart';
export 'src/content/exercise.dart';
export 'src/content/exercise_slot.dart';
export 'src/content/section_template.dart';
export 'src/content/session_template.dart';
export 'src/content/tempo_progression_policy.dart';
```

- [ ] **Step 11: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/content/content_models_test.dart
```

Expected: `All tests passed!` (8 tests)

- [ ] **Step 12: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add lifecycle metadata and the content tier"
```

---

## Task 3: Effective configuration resolution

**Files:**
- Create: `packages/practice_core/lib/src/content/effective_config.dart`
- Test: `packages/practice_core/test/content/effective_config_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/content/effective_config_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

import '../support/fixtures.dart';

const _slotPolicy = TempoProgressionPolicy(
  startBpm: 120,
  targetBpm: 160,
  incrementBpm: 5,
  cleanAttemptsRequired: 3,
);

const _exercisePolicy = TempoProgressionPolicy(
  startBpm: 80,
  targetBpm: 100,
  incrementBpm: 4,
  cleanAttemptsRequired: 2,
);

void main() {
  group('static tempo path', () {
    test('slot override wins over the exercise default', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 90),
        slot: exerciseSlotFixture(bpmOverride: 120),
      );

      expect(config.bpm, 120);
    });

    test('falls back to the exercise default when the slot is silent', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 90),
        slot: exerciseSlotFixture(),
      );

      expect(config.bpm, 90);
    });

    test('resolves to null when neither defines a value', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(),
        slot: exerciseSlotFixture(),
      );

      expect(config.bpm, isNull);
      expect(config.targetBpm, isNull);
      expect(config.focusTargetDuration, isNull);
      expect(config.tuningLabel, isNull);
      expect(config.progression, isNull);
    });
  });

  group('focus target duration', () {
    test('slot override wins over the exercise default', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(
          defaultFocusDuration: const Duration(minutes: 5),
        ),
        slot: exerciseSlotFixture(
          focusTargetDuration: const Duration(minutes: 10),
        ),
      );

      expect(config.focusTargetDuration, const Duration(minutes: 10));
    });
  });

  group('tuning label', () {
    test('slot override wins over the exercise default', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultTuningLabel: 'Standard'),
        slot: exerciseSlotFixture(tuningOverride: 'Drop D'),
      );

      expect(config.tuningLabel, 'Drop D');
    });

    test('is passed through opaquely, never parsed or normalised', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(),
        slot: exerciseSlotFixture(tuningOverride: 'D A D G A D'),
      );

      expect(config.tuningLabel, 'D A D G A D');
    });
  });

  group('progression resolution', () {
    test('resolves as a whole object, never merged field by field', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultProgression: _exercisePolicy),
        slot: exerciseSlotFixture(progressionOverride: _slotPolicy),
      );

      expect(config.progression, _slotPolicy);
      expect(config.progression!.cleanAttemptsRequired, 3);
      expect(config.progression!.incrementBpm, 5);
    });

    test('inherits the exercise default when the slot has none', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultProgression: _exercisePolicy),
        slot: exerciseSlotFixture(),
      );

      expect(config.progression, _exercisePolicy);
    });

    test('a resolved policy is authoritative for tempo, overriding static bpm', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 60, targetBpm: 70),
        slot: exerciseSlotFixture(
          bpmOverride: 65,
          targetBpmOverride: 75,
          progressionOverride: _slotPolicy,
        ),
      );

      expect(config.bpm, 120, reason: 'policy startBpm, not the slot override');
      expect(config.targetBpm, 160, reason: 'policy targetBpm');
    });

    test('static overrides apply only when no policy resolves', () {
      final config = resolveExerciseConfig(
        exercise: exerciseFixture(defaultBpm: 60, targetBpm: 70),
        slot: exerciseSlotFixture(bpmOverride: 65, targetBpmOverride: 75),
      );

      expect(config.bpm, 65);
      expect(config.targetBpm, 75);
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/content/effective_config_test.dart
```

Expected: FAIL — `Undefined name 'resolveExerciseConfig'`.

- [ ] **Step 3: Write `effective_config.dart`**

```dart
import 'package:meta/meta.dart';

import 'exercise.dart';
import 'exercise_slot.dart';
import 'tempo_progression_policy.dart';

/// The values that apply to one exercise in one slot, after resolution.
@immutable
class EffectiveExerciseConfig {
  const EffectiveExerciseConfig({
    this.bpm,
    this.targetBpm,
    this.focusTargetDuration,
    this.tuningLabel,
    this.progression,
  });

  /// Starting tempo. When [progression] is non-null this is its `startBpm`;
  /// the tempo actually staged for the next attempt also considers history —
  /// see `evaluateProgression`.
  final int? bpm;

  final int? targetBpm;
  final Duration? focusTargetDuration;
  final String? tuningLabel;
  final TempoProgressionPolicy? progression;
}

/// Resolves slot override -> exercise default -> null.
///
/// Progression resolves as a WHOLE OBJECT: a slot policy replaces the exercise
/// policy entirely. Merging two partial policies would produce combinations
/// neither author intended.
///
/// When a policy resolves it is authoritative for tempo, and the static
/// `bpmOverride` / `targetBpmOverride` values are ignored. A slot never uses
/// both paths at once.
EffectiveExerciseConfig resolveExerciseConfig({
  required Exercise exercise,
  required ExerciseSlot slot,
}) {
  final progression = slot.progressionOverride ?? exercise.defaultProgression;

  if (progression != null) {
    return EffectiveExerciseConfig(
      bpm: progression.startBpm,
      targetBpm: progression.targetBpm,
      focusTargetDuration:
          slot.focusTargetDuration ?? exercise.defaultFocusDuration,
      tuningLabel: slot.tuningOverride ?? exercise.defaultTuningLabel,
      progression: progression,
    );
  }

  return EffectiveExerciseConfig(
    bpm: slot.bpmOverride ?? exercise.defaultBpm,
    targetBpm: slot.targetBpmOverride ?? exercise.targetBpm,
    focusTargetDuration:
        slot.focusTargetDuration ?? exercise.defaultFocusDuration,
    tuningLabel: slot.tuningOverride ?? exercise.defaultTuningLabel,
  );
}
```

- [ ] **Step 4: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/content/effective_config.dart';
```

- [ ] **Step 5: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/content/effective_config_test.dart
```

Expected: `All tests passed!` (9 tests)

- [ ] **Step 6: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): resolve effective exercise configuration"
```

---

## Task 4: Attempt outcomes and the progression evaluator

**Files:**
- Create: `packages/practice_core/lib/src/progression/attempt_outcome.dart`
- Create: `packages/practice_core/lib/src/progression/progression_state.dart`
- Create: `packages/practice_core/lib/src/progression/progression_evaluator.dart`
- Test: `packages/practice_core/test/progression/progression_evaluator_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

This is the most rule-dense task in the stage. Every rule from Method §3.5 gets a test.

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/progression/progression_evaluator_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

const _policy = TempoProgressionPolicy(
  startBpm: 90,
  targetBpm: 140,
  incrementBpm: 5,
  cleanAttemptsRequired: 3,
);

AttemptRecord _at(int bpm, AttemptOutcome outcome) =>
    AttemptRecord(bpmUsed: bpm, outcome: outcome);

void main() {
  test('returns null when no policy resolves', () {
    final state = evaluateProgression(policy: null, historyOldestFirst: []);
    expect(state, isNull);
  });

  group('with no history', () {
    test('starts at the policy start tempo with an empty streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: const [],
      )!;

      expect(state.currentBpm, 90);
      expect(state.consecutiveClean, 0);
      expect(state.readyToAdvance, isFalse);
      expect(state.recommendedNextBpm, 90);
      expect(state.atTarget, isFalse);
    });
  });

  group('clean streak', () {
    test('clean attempts increment the streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
        ],
      )!;

      expect(state.consecutiveClean, 2);
      expect(state.readyToAdvance, isFalse);
      expect(state.recommendedNextBpm, 90);
    });

    test('reaching the threshold recommends the next tempo', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
        ],
      )!;

      expect(state.consecutiveClean, 3);
      expect(state.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 95);
    });

    test('shaky resets the streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.shaky),
        ],
      )!;

      expect(state.consecutiveClean, 0);
      expect(state.recommendedNextBpm, 90);
    });

    test('failed resets the streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.failed),
        ],
      )!;

      expect(state.consecutiveClean, 0);
    });

    test('unrated halts the walk without qualifying or resetting', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.unrated),
        ],
      )!;

      expect(
        state.consecutiveClean,
        0,
        reason: 'the walk stops at the unrated attempt, so nothing qualifies',
      );
      expect(state.readyToAdvance, isFalse);
    });

    test('rating a previously unrated attempt restores the streak', () {
      final rated = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
        ],
      )!;

      expect(
        rated.readyToAdvance,
        isTrue,
        reason: 'the streak is derived, so retroactive rating just works',
      );
    });
  });

  group('tempo changes', () {
    test('a tempo change starts a fresh streak', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(90, AttemptOutcome.clean),
          _at(95, AttemptOutcome.clean),
        ],
      )!;

      expect(state.currentBpm, 95);
      expect(state.consecutiveClean, 1);
      expect(state.readyToAdvance, isFalse);
    });

    test('current tempo comes from the most recent attempt', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(90, AttemptOutcome.clean),
          _at(110, AttemptOutcome.shaky),
        ],
      )!;

      expect(state.currentBpm, 110);
    });

    test('ignores attempts with no recorded tempo when finding current', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: const [
          AttemptRecord(bpmUsed: 100, outcome: AttemptOutcome.clean),
          AttemptRecord(bpmUsed: null, outcome: AttemptOutcome.clean),
        ],
      )!;

      expect(state.currentBpm, 100);
    });
  });

  group('target ceiling', () {
    test('never recommends beyond the target tempo', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [
          _at(138, AttemptOutcome.clean),
          _at(138, AttemptOutcome.clean),
          _at(138, AttemptOutcome.clean),
        ],
      )!;

      expect(state.readyToAdvance, isTrue);
      expect(state.recommendedNextBpm, 140, reason: 'clamped, not 143');
    });

    test('reports atTarget once the target is reached', () {
      final state = evaluateProgression(
        policy: _policy,
        historyOldestFirst: [_at(140, AttemptOutcome.clean)],
      )!;

      expect(state.atTarget, isTrue);
      expect(state.recommendedNextBpm, 140);
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/progression/progression_evaluator_test.dart
```

Expected: FAIL — `Undefined name 'evaluateProgression'`.

- [ ] **Step 3: Write `attempt_outcome.dart`**

```dart
import 'package:meta/meta.dart';

/// How an attempt went, as judged by the user.
///
/// [unrated] is a normal, permanent state. Rating never blocks navigation, and
/// the absence of an assessment is exactly equivalent to [unrated].
enum AttemptOutcome { unrated, clean, shaky, failed }

/// The minimum an attempt contributes to progression: a tempo and a judgement.
@immutable
class AttemptRecord {
  const AttemptRecord({required this.outcome, this.bpmUsed});

  final int? bpmUsed;
  final AttemptOutcome outcome;
}
```

- [ ] **Step 4: Write `progression_state.dart`**

```dart
import 'package:meta/meta.dart';

/// Derived progression status for one exercise in one context.
///
/// Never stored. Recomputed from attempt history, so rating an attempt during
/// post-session review updates progression retroactively with no migration and
/// no recalculation job.
@immutable
class ProgressionState {
  const ProgressionState({
    required this.currentBpm,
    required this.consecutiveClean,
    required this.cleanAttemptsRequired,
    required this.recommendedNextBpm,
    required this.readyToAdvance,
    required this.atTarget,
  });

  final int currentBpm;
  final int consecutiveClean;
  final int cleanAttemptsRequired;

  /// Preselected for the next attempt. A recommendation, never a mutation, and
  /// always editable by the user before Start Focus.
  final int recommendedNextBpm;

  final bool readyToAdvance;
  final bool atTarget;
}
```

- [ ] **Step 5: Write `progression_evaluator.dart`**

```dart
import 'dart:math' as math;

import '../content/tempo_progression_policy.dart';
import 'attempt_outcome.dart';
import 'progression_state.dart';

/// Evaluates tempo progression from attempt history.
///
/// Returns null when no policy resolves — the exercise simply has no
/// progression, which is a fully valid configuration.
///
/// The streak walks backwards from the most recent attempt, counting while the
/// outcome is clean AND the tempo matches the current tempo. Shaky and failed
/// break the walk. Unrated also breaks it, without resetting anything stored:
/// progression advances on evidence, and an unrated attempt is not evidence.
ProgressionState? evaluateProgression({
  required TempoProgressionPolicy? policy,
  required List<AttemptRecord> historyOldestFirst,
}) {
  if (policy == null) return null;

  final currentBpm = _currentBpm(policy, historyOldestFirst);

  var consecutiveClean = 0;
  for (var i = historyOldestFirst.length - 1; i >= 0; i--) {
    final record = historyOldestFirst[i];
    if (record.outcome != AttemptOutcome.clean) break;
    if (record.bpmUsed != currentBpm) break;
    consecutiveClean++;
  }

  final readyToAdvance = consecutiveClean >= policy.cleanAttemptsRequired;
  final recommendedNextBpm = readyToAdvance
      ? math.min(currentBpm + policy.incrementBpm, policy.targetBpm)
      : currentBpm;

  return ProgressionState(
    currentBpm: currentBpm,
    consecutiveClean: consecutiveClean,
    cleanAttemptsRequired: policy.cleanAttemptsRequired,
    recommendedNextBpm: recommendedNextBpm,
    readyToAdvance: readyToAdvance,
    atTarget: currentBpm >= policy.targetBpm,
  );
}

/// The most recent recorded tempo, or the policy start tempo when the history
/// contains none.
int _currentBpm(
  TempoProgressionPolicy policy,
  List<AttemptRecord> historyOldestFirst,
) {
  for (var i = historyOldestFirst.length - 1; i >= 0; i--) {
    final bpm = historyOldestFirst[i].bpmUsed;
    if (bpm != null) return bpm;
  }
  return policy.startBpm;
}
```

- [ ] **Step 6: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/progression/attempt_outcome.dart';
export 'src/progression/progression_evaluator.dart';
export 'src/progression/progression_state.dart';
```

- [ ] **Step 7: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/progression/progression_evaluator_test.dart
```

Expected: `All tests passed!` (14 tests)

- [ ] **Step 8: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add attempt outcomes and the tempo progression evaluator"
```

---

## Task 5: History tier and user-authored tier

**Files:**
- Create: `packages/practice_core/lib/src/history/session_run.dart`
- Create: `packages/practice_core/lib/src/history/section_run.dart`
- Create: `packages/practice_core/lib/src/history/exercise_attempt.dart`
- Create: `packages/practice_core/lib/src/notes/session_note.dart`
- Create: `packages/practice_core/lib/src/notes/practice_detail.dart`
- Create: `packages/practice_core/lib/src/notes/attempt_assessment.dart`
- Create: `packages/practice_core/lib/src/notes/observation.dart`
- Test: `packages/practice_core/test/history/history_models_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/history/history_models_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

import '../support/fixtures.dart';

void main() {
  group('ExerciseAttempt', () {
    test('derives overrun from the target duration', () {
      final attempt = ExerciseAttempt(
        id: 'att-1',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseId: 'ex-1',
        exerciseSlotId: 'slot-1',
        exerciseNameSnapshot: 'Alternate Picking',
        targetDuration: const Duration(minutes: 10),
        activeDuration: const Duration(minutes: 12),
        pausedDuration: Duration.zero,
        bpmUsed: 120,
        targetBpm: 160,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 12)),
      );

      expect(attempt.overrun, const Duration(minutes: 2));
    });

    test('has no overrun when it has no target', () {
      final attempt = ExerciseAttempt(
        id: 'att-2',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseNameSnapshot: 'Free improvisation',
        activeDuration: const Duration(minutes: 7),
        pausedDuration: Duration.zero,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 7)),
      );

      expect(attempt.overrun, isNull);
    });

    test('reports zero overrun when finished under target', () {
      final attempt = ExerciseAttempt(
        id: 'att-3',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseNameSnapshot: 'Legato',
        targetDuration: const Duration(minutes: 10),
        activeDuration: const Duration(minutes: 4),
        pausedDuration: Duration.zero,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 4)),
      );

      expect(attempt.overrun, Duration.zero);
    });

    test('keeps a name snapshot so deleted content stays readable', () {
      final attempt = ExerciseAttempt(
        id: 'att-4',
        sessionRunId: 'run-1',
        sectionRunId: 'sec-run-1',
        exerciseId: null,
        exerciseNameSnapshot: 'Deleted Exercise',
        activeDuration: const Duration(minutes: 3),
        pausedDuration: Duration.zero,
        startedAtUtc: fixedNow,
        endedAtUtc: fixedNow.add(const Duration(minutes: 3)),
      );

      expect(attempt.exerciseId, isNull);
      expect(attempt.exerciseNameSnapshot, 'Deleted Exercise');
    });
  });

  group('SectionRun', () {
    test('derives overrun from the planned duration', () {
      final run = SectionRun(
        id: 'sec-run-1',
        sessionRunId: 'run-1',
        sectionNameSnapshot: 'Technique',
        position: 0,
        plannedDuration: const Duration(minutes: 30),
        activeDuration: const Duration(minutes: 34),
        pausedDuration: const Duration(minutes: 2),
        status: SectionRunStatus.completed,
      );

      expect(run.overrun, const Duration(minutes: 4));
    });
  });

  group('SessionRun', () {
    test('carries the local practice date and offset separately from UTC', () {
      final run = SessionRun(
        id: 'run-1',
        templateId: 'tpl-1',
        templateNameSnapshot: 'Normal Practice',
        startedAtUtc: DateTime.utc(2026, 7, 27, 21, 30),
        endedAtUtc: DateTime.utc(2026, 7, 27, 22, 45),
        practiceLocalDate: DateTime.utc(2026, 7, 28),
        timezoneOffsetMinutes: 180,
        plannedDuration: const Duration(minutes: 75),
        activeDuration: const Duration(minutes: 70),
        pausedDuration: const Duration(minutes: 5),
        completionStatus: SessionCompletionStatus.completed,
      );

      expect(run.practiceLocalDate, DateTime.utc(2026, 7, 28));
      expect(run.timezoneOffsetMinutes, 180);
      expect(run.wallDuration, const Duration(minutes: 75));
    });
  });

  group('user-authored entities', () {
    test('carry lifecycle metadata so they can be edited and deleted', () {
      final detail = PracticeDetail(
        id: 'pd-1',
        exerciseAttemptId: 'att-1',
        text: 'Minor legato over 4 strings',
        lifecycle: lifecycleFixture(),
      );

      expect(detail.lifecycle.revision, 1);
      expect(detail.lifecycle.isDeleted, isFalse);
    });

    test('an assessment records a judgement separate from the machine fact', () {
      final assessment = AttemptAssessment(
        id: 'aa-1',
        exerciseAttemptId: 'att-1',
        outcome: AttemptOutcome.shaky,
        lifecycle: lifecycleFixture(),
      );

      expect(assessment.outcome, AttemptOutcome.shaky);
    });

    test('an observation may point at a specific attempt', () {
      final observation = Observation(
        id: 'obs-1',
        sessionRunId: 'run-1',
        exerciseAttemptId: 'att-1',
        exerciseId: 'ex-1',
        exerciseNameSnapshot: 'Alternate Picking',
        text: 'Third finger loses strength around 125 BPM.',
        bpmAtTime: 125,
        practiceLocalDate: DateTime.utc(2026, 7, 27),
        lifecycle: lifecycleFixture(),
      );

      expect(observation.bpmAtTime, 125);
      expect(observation.exerciseAttemptId, 'att-1');
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/history/history_models_test.dart
```

Expected: FAIL — `Undefined name 'ExerciseAttempt'`.

- [ ] **Step 3: Write `exercise_attempt.dart`**

```dart
import 'package:meta/meta.dart';

/// One Start Focus -> Finish Focus cycle. An immutable machine-recorded fact.
///
/// Carries NO outcome, rating, or note: user judgement lives in
/// [AttemptAssessment] and [PracticeDetail], which can be edited without
/// touching this record.
///
/// Deliberately has no lifecycle metadata — it is append-only.
@immutable
class ExerciseAttempt {
  const ExerciseAttempt({
    required this.id,
    required this.sessionRunId,
    required this.sectionRunId,
    required this.exerciseNameSnapshot,
    required this.activeDuration,
    required this.pausedDuration,
    required this.startedAtUtc,
    required this.endedAtUtc,
    this.exerciseId,
    this.exerciseSlotId,
    this.targetDuration,
    this.bpmUsed,
    this.targetBpm,
  });

  final String id;
  final String sessionRunId;
  final String sectionRunId;

  /// Nullable soft reference: kept for cross-time queries such as BPM history.
  final String? exerciseId;

  /// The progression context this attempt happened in.
  final String? exerciseSlotId;

  /// Non-null, so history stays readable after content is renamed or deleted.
  final String exerciseNameSnapshot;

  final Duration? targetDuration;
  final Duration activeDuration;
  final Duration pausedDuration;
  final int? bpmUsed;
  final int? targetBpm;
  final DateTime startedAtUtc;
  final DateTime endedAtUtc;

  /// Derived, never stored. Null when the attempt had no target.
  Duration? get overrun {
    final target = targetDuration;
    if (target == null) return null;
    final over = activeDuration - target;
    return over.isNegative ? Duration.zero : over;
  }
}
```

- [ ] **Step 4: Write `section_run.dart`**

```dart
import 'package:meta/meta.dart';

enum SectionRunStatus { completed, skipped, partial }

/// One section as actually practised. Immutable, append-only.
@immutable
class SectionRun {
  const SectionRun({
    required this.id,
    required this.sessionRunId,
    required this.sectionNameSnapshot,
    required this.position,
    required this.plannedDuration,
    required this.activeDuration,
    required this.pausedDuration,
    required this.status,
    this.sectionTemplateId,
  });

  final String id;
  final String sessionRunId;
  final String? sectionTemplateId;
  final String sectionNameSnapshot;
  final int position;
  final Duration plannedDuration;

  /// Accumulated across every visit to this section. Excludes paused time,
  /// includes overrun.
  final Duration activeDuration;

  final Duration pausedDuration;
  final SectionRunStatus status;

  /// Derived, never stored.
  Duration get overrun {
    final over = activeDuration - plannedDuration;
    return over.isNegative ? Duration.zero : over;
  }
}
```

- [ ] **Step 5: Write `session_run.dart`**

```dart
import 'package:meta/meta.dart';

enum SessionCompletionStatus { completed, partial, abandoned }

/// One practice session as actually performed. Immutable, append-only.
///
/// Carries NO note: user-authored text lives in [SessionNote].
@immutable
class SessionRun {
  const SessionRun({
    required this.id,
    required this.templateNameSnapshot,
    required this.startedAtUtc,
    required this.endedAtUtc,
    required this.practiceLocalDate,
    required this.timezoneOffsetMinutes,
    required this.plannedDuration,
    required this.activeDuration,
    required this.pausedDuration,
    required this.completionStatus,
    this.templateId,
  });

  final String id;
  final String? templateId;
  final String templateNameSnapshot;

  final DateTime startedAtUtc;
  final DateTime endedAtUtc;

  /// The calendar day the practice belongs to, in the user's local terms.
  /// Indexed: 'which days did I practise' is a query, not a scan.
  final DateTime practiceLocalDate;

  final int timezoneOffsetMinutes;

  final Duration plannedDuration;

  /// Authoritative, from the monotonic clock. Excludes paused time.
  final Duration activeDuration;

  final Duration pausedDuration;
  final SessionCompletionStatus completionStatus;

  /// Calendar span. Informational only — never reconciled with [activeDuration],
  /// so a clock change or DST shift cannot corrupt practice totals.
  Duration get wallDuration => endedAtUtc.difference(startedAtUtc);
}
```

- [ ] **Step 6: Write the four user-authored entities**

`packages/practice_core/lib/src/notes/session_note.dart`:

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// A free note about a whole session. User-authored, editable, soft-deletable.
@immutable
class SessionNote {
  const SessionNote({
    required this.id,
    required this.sessionRunId,
    required this.text,
    required this.lifecycle,
  });

  final String id;
  final String sessionRunId;
  final String text;
  final Lifecycle lifecycle;
}
```

`packages/practice_core/lib/src/notes/practice_detail.dart`:

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// 'What exactly did I practise?' — e.g. 'Minor legato over 4 strings'.
///
/// Free text specific to one attempt, NOT a reusable sub-exercise hierarchy.
/// At most one per attempt.
@immutable
class PracticeDetail {
  const PracticeDetail({
    required this.id,
    required this.exerciseAttemptId,
    required this.text,
    required this.lifecycle,
  });

  final String id;
  final String exerciseAttemptId;
  final String text;
  final Lifecycle lifecycle;
}
```

`packages/practice_core/lib/src/notes/attempt_assessment.dart`:

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';
import '../progression/attempt_outcome.dart';

/// 'How did it go?' — the user's judgement of one attempt.
///
/// At most one active assessment per attempt. Its absence is exactly equivalent
/// to [AttemptOutcome.unrated], so un-rating soft-deletes the assessment.
@immutable
class AttemptAssessment {
  const AttemptAssessment({
    required this.id,
    required this.exerciseAttemptId,
    required this.outcome,
    required this.lifecycle,
  });

  final String id;
  final String exerciseAttemptId;
  final AttemptOutcome outcome;
  final Lifecycle lifecycle;
}
```

`packages/practice_core/lib/src/notes/observation.dart`:

```dart
import 'package:meta/meta.dart';

import '../common/lifecycle.dart';

/// 'What did I notice?' — e.g. 'Third finger loses strength around 125 BPM.'
///
/// Distinct from [PracticeDetail], which records what was practised rather than
/// what was observed.
@immutable
class Observation {
  const Observation({
    required this.id,
    required this.sessionRunId,
    required this.exerciseNameSnapshot,
    required this.text,
    required this.practiceLocalDate,
    required this.lifecycle,
    this.exerciseId,
    this.exerciseAttemptId,
    this.bpmAtTime,
  });

  final String id;
  final String sessionRunId;
  final String? exerciseId;
  final String? exerciseAttemptId;
  final String exerciseNameSnapshot;
  final String text;
  final int? bpmAtTime;
  final DateTime practiceLocalDate;
  final Lifecycle lifecycle;
}
```

- [ ] **Step 7: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/history/exercise_attempt.dart';
export 'src/history/section_run.dart';
export 'src/history/session_run.dart';
export 'src/notes/attempt_assessment.dart';
export 'src/notes/observation.dart';
export 'src/notes/practice_detail.dart';
export 'src/notes/session_note.dart';
```

- [ ] **Step 8: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/history/history_models_test.dart
```

Expected: `All tests passed!` (9 tests)

- [ ] **Step 9: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add history tier and user-authored tier"
```

---

## Task 6: Clock contracts and fakes

**Files:**
- Create: `packages/practice_core/lib/src/common/clocks.dart`
- Create: `packages/practice_core/lib/testing.dart`
- Test: `packages/practice_core/test/common/clocks_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

The reducers never call these. They exist for the runtime layer built in S7, and the fakes exist so that layer is testable without a device.

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/common/clocks_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:practice_core/testing.dart';
import 'package:test/test.dart';

void main() {
  group('FakeMonotonicClock', () {
    test('starts at zero and advances only when told', () async {
      final clock = FakeMonotonicClock();

      expect(await clock.elapsed(), Duration.zero);

      clock.advance(const Duration(minutes: 5));
      expect(await clock.elapsed(), const Duration(minutes: 5));

      clock.advance(const Duration(minutes: 2));
      expect(await clock.elapsed(), const Duration(minutes: 7));
    });

    test('is monotonic: it refuses to go backwards', () {
      final clock = FakeMonotonicClock();
      clock.advance(const Duration(minutes: 5));

      expect(
        () => clock.advance(const Duration(minutes: -1)),
        throwsArgumentError,
      );
    });

    test('satisfies the MonotonicClock contract', () {
      expect(FakeMonotonicClock(), isA<MonotonicClock>());
    });
  });

  group('FakeWallClock', () {
    test('returns the instant it was given', () {
      final clock = FakeWallClock(DateTime.utc(2026, 7, 27, 21, 30));

      expect(clock.nowUtc(), DateTime.utc(2026, 7, 27, 21, 30));
      expect(clock.timezoneOffsetMinutes, 0);
    });

    test('reports a configured timezone offset', () {
      final clock = FakeWallClock(
        DateTime.utc(2026, 7, 27),
        timezoneOffsetMinutes: 180,
      );

      expect(clock.timezoneOffsetMinutes, 180);
    });

    test('satisfies the WallClock contract', () {
      expect(FakeWallClock(DateTime.utc(2026)), isA<WallClock>());
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/common/clocks_test.dart
```

Expected: FAIL — `Undefined name 'FakeMonotonicClock'`.

- [ ] **Step 3: Write `clocks.dart`**

```dart
/// Monotonic, non-decreasing elapsed time. The source of ALL duration
/// arithmetic, and never used for timestamps.
///
/// Asynchronous by nature: the Android implementation reads
/// `SystemClock.elapsedRealtimeNanos()` over a method channel, which includes
/// time the device spent suspended. Dart's `Stopwatch` does NOT, so it is not
/// an acceptable Android implementation.
///
/// The reducers never call this. The runtime layer resolves a value and passes
/// it in, keeping the reducers pure and synchronous.
abstract interface class MonotonicClock {
  Future<Duration> elapsed();
}

/// Calendar time. The source of ALL timestamps and dates, and never used for
/// elapsed arithmetic.
///
/// Wall-clock values reach the reducers through event payloads.
abstract interface class WallClock {
  DateTime nowUtc();
  int get timezoneOffsetMinutes;
}
```

- [ ] **Step 4: Write `testing.dart`**

```dart
/// Test doubles for consumers of `practice_core`.
///
/// Kept out of the main barrel so production code cannot import them by
/// accident.
library;

import 'src/common/clocks.dart';

export 'src/common/clocks.dart';

/// A manually advanced [MonotonicClock]. No test ever sleeps.
class FakeMonotonicClock implements MonotonicClock {
  Duration _elapsed = Duration.zero;

  @override
  Future<Duration> elapsed() async => _elapsed;

  /// Current value without awaiting, for arranging test state.
  Duration get current => _elapsed;

  /// Advances the clock. Rejects negative deltas: a monotonic clock that can go
  /// backwards is not monotonic, and a fake that allows it would let tests pass
  /// against impossible timelines.
  void advance(Duration delta) {
    if (delta.isNegative) {
      throw ArgumentError.value(
        delta,
        'delta',
        'A monotonic clock cannot go backwards',
      );
    }
    _elapsed += delta;
  }
}

/// A [WallClock] fixed at a chosen instant.
class FakeWallClock implements WallClock {
  FakeWallClock(this._now, {int timezoneOffsetMinutes = 0})
      : _offset = timezoneOffsetMinutes;

  DateTime _now;
  final int _offset;

  @override
  DateTime nowUtc() => _now;

  @override
  int get timezoneOffsetMinutes => _offset;

  set now(DateTime value) => _now = value;
}
```

- [ ] **Step 5: Export the contracts from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/common/clocks.dart';
```

- [ ] **Step 6: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/common/clocks_test.dart
```

Expected: `All tests passed!` (6 tests)

- [ ] **Step 7: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add clock contracts and manually advanced fakes"
```

---

## Task 7: Cues, deadlines, effects, and events

**Files:**
- Create: `packages/practice_core/lib/src/session/practice_cue.dart`
- Create: `packages/practice_core/lib/src/session/practice_deadline.dart`
- Create: `packages/practice_core/lib/src/session/completed_attempt.dart`
- Create: `packages/practice_core/lib/src/session/session_effect.dart`
- Create: `packages/practice_core/lib/src/session/session_event.dart`
- Test: `packages/practice_core/test/session/effects_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/session/effects_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

void main() {
  test('cues are semantic identities, carrying no audio detail', () {
    expect(PracticeCue.values, [
      PracticeCue.sectionTargetReached,
      PracticeCue.exerciseTargetReached,
    ]);
  });

  test('deadlines carry an identity so native delivery can be de-duplicated', () {
    const deadline = PracticeDeadline(
      id: 'section:2',
      type: PracticeDeadlineType.sectionTarget,
      atMonotonic: Duration(minutes: 30),
    );

    expect(deadline.id, 'section:2');
    expect(deadline.type, PracticeDeadlineType.sectionTarget);
    expect(deadline.atMonotonic, const Duration(minutes: 30));
  });

  test('effects are exhaustively switchable', () {
    const effects = <SessionEffect>[
      PlayCue(PracticeCue.sectionTargetReached),
      SchedulePracticeDeadline(
        PracticeDeadline(
          id: 'section:0',
          type: PracticeDeadlineType.sectionTarget,
          atMonotonic: Duration(minutes: 20),
        ),
      ),
      CancelPracticeDeadline('section:0'),
    ];

    final labels = effects.map((effect) {
      return switch (effect) {
        PlayCue() => 'cue',
        SchedulePracticeDeadline() => 'schedule',
        CancelPracticeDeadline() => 'cancel',
        RecordAttempt() => 'record',
      };
    }).toList();

    expect(labels, ['cue', 'schedule', 'cancel']);
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/effects_test.dart
```

Expected: FAIL — `Undefined name 'PracticeCue'`.

- [ ] **Step 3: Write `practice_cue.dart`**

```dart
/// What happened, in practice terms. NOT how it sounds.
///
/// No frequency, sample, envelope, or timbre appears anywhere in this package.
/// The app maps these onto audio identities, and the active theme decides what
/// they actually sound like.
enum PracticeCue { sectionTargetReached, exerciseTargetReached }
```

- [ ] **Step 4: Write `practice_deadline.dart`**

```dart
import 'package:meta/meta.dart';

enum PracticeDeadlineType { sectionTarget, exerciseTarget }

/// A moment the app should produce a cue at, expressed in monotonic time.
///
/// The app layer schedules these so a cue still fires while Flutter is
/// suspended. Native may produce sound; only Dart may change state. The [id]
/// lets the adapter suppress a duplicate cue for a deadline native already
/// fired.
///
/// Section timing and focus timing must both work with the metronome silent, so
/// this abstraction is deliberately not tied to audio playback.
@immutable
class PracticeDeadline {
  const PracticeDeadline({
    required this.id,
    required this.type,
    required this.atMonotonic,
  });

  final String id;
  final PracticeDeadlineType type;
  final Duration atMonotonic;

  @override
  bool operator ==(Object other) =>
      other is PracticeDeadline &&
      other.id == id &&
      other.type == type &&
      other.atMonotonic == atMonotonic;

  @override
  int get hashCode => Object.hash(id, type, atMonotonic);
}
```

- [ ] **Step 5: Write `completed_attempt.dart`**

```dart
import 'package:meta/meta.dart';

/// An attempt the reducer has finished, ready for the app to persist.
///
/// Carries no id: the reducer never generates identity. The app assigns ids and
/// links this to a [SessionRun] and [SectionRun] when writing history.
@immutable
class CompletedAttempt {
  const CompletedAttempt({
    required this.exerciseNameSnapshot,
    required this.activeDuration,
    required this.pausedDuration,
    required this.startedAtUtc,
    required this.endedAtUtc,
    this.exerciseId,
    this.exerciseSlotId,
    this.targetDuration,
    this.bpmUsed,
    this.targetBpm,
    this.practiceDetailDraft,
  });

  final String? exerciseId;
  final String? exerciseSlotId;
  final String exerciseNameSnapshot;
  final Duration? targetDuration;
  final Duration activeDuration;
  final Duration pausedDuration;
  final int? bpmUsed;
  final int? targetBpm;
  final DateTime startedAtUtc;
  final DateTime endedAtUtc;

  /// Optional free text captured before the attempt started. Becomes a
  /// [PracticeDetail] if present.
  final String? practiceDetailDraft;

  /// Derived, never stored. Null when the attempt had no target.
  Duration? get overrunAgainstTarget {
    final target = targetDuration;
    if (target == null) return null;
    final over = activeDuration - target;
    return over.isNegative ? Duration.zero : over;
  }
}
```

- [ ] **Step 6: Write `session_effect.dart`**

```dart
import 'package:meta/meta.dart';

import 'completed_attempt.dart';
import 'practice_cue.dart';
import 'practice_deadline.dart';

/// Something the app must do as a result of a state transition.
///
/// The reducer never performs these. It describes them, and the app layer
/// interprets them — which is how `practice_core` stays free of audio,
/// persistence, and platform dependencies.
@immutable
sealed class SessionEffect {
  const SessionEffect();
}

final class PlayCue extends SessionEffect {
  const PlayCue(this.cue);
  final PracticeCue cue;

  @override
  bool operator ==(Object other) => other is PlayCue && other.cue == cue;

  @override
  int get hashCode => cue.hashCode;
}

final class SchedulePracticeDeadline extends SessionEffect {
  const SchedulePracticeDeadline(this.deadline);
  final PracticeDeadline deadline;

  @override
  bool operator ==(Object other) =>
      other is SchedulePracticeDeadline && other.deadline == deadline;

  @override
  int get hashCode => deadline.hashCode;
}

final class CancelPracticeDeadline extends SessionEffect {
  const CancelPracticeDeadline(this.deadlineId);
  final String deadlineId;

  @override
  bool operator ==(Object other) =>
      other is CancelPracticeDeadline && other.deadlineId == deadlineId;

  @override
  int get hashCode => deadlineId.hashCode;
}

final class RecordAttempt extends SessionEffect {
  const RecordAttempt(this.attempt);
  final CompletedAttempt attempt;
}
```

- [ ] **Step 7: Write `session_event.dart`**

```dart
import 'package:meta/meta.dart';

import '../progression/progression_state.dart';

/// Everything that can happen to a practice session.
///
/// Wall-clock instants arrive here as payloads, so no reducer ever calls a
/// clock.
@immutable
sealed class SessionEvent {
  const SessionEvent();
}

// --- session level -------------------------------------------------------

final class StartSession extends SessionEvent {
  const StartSession({required this.startedAtUtc});
  final DateTime startedAtUtc;
}

final class PauseSession extends SessionEvent {
  const PauseSession();
}

final class ResumeSession extends SessionEvent {
  const ResumeSession();
}

final class AdvanceSection extends SessionEvent {
  const AdvanceSection({required this.atUtc});

  /// Used only if a running attempt must be auto-finished. Wall-clock instants
  /// arrive as payloads so no reducer ever calls a clock.
  final DateTime atUtc;
}

final class PreviousSection extends SessionEvent {
  const PreviousSection({required this.atUtc});

  /// Used only if a running attempt must be auto-finished.
  final DateTime atUtc;
}

final class EndSession extends SessionEvent {
  const EndSession({required this.endedAtUtc});
  final DateTime endedAtUtc;
}

/// Recomputes derivations and emits any cue whose moment has arrived.
/// Idempotent: the same monotonic value yields the same state and no repeated
/// effects.
final class Tick extends SessionEvent {
  const Tick();
}

// --- focus level ---------------------------------------------------------

/// Selects an exercise. Deliberately inert: starts no timer, touches no audio,
/// changes no BPM, records nothing.
final class SelectExercise extends SessionEvent {
  const SelectExercise({
    required this.slotId,
    required this.exerciseId,
    required this.exerciseName,
    this.stagedBpm,
    this.targetBpm,
    this.targetDuration,
    this.tuningLabel,
    this.progression,
  });

  final String slotId;
  final String exerciseId;
  final String exerciseName;
  final int? stagedBpm;
  final int? targetBpm;
  final Duration? targetDuration;
  final String? tuningLabel;

  /// Derived progression status, for display. The app computes it and stages
  /// [stagedBpm] from its `recommendedNextBpm`.
  final ProgressionState? progression;
}

final class ClearSelection extends SessionEvent {
  const ClearSelection();
}

final class SetDetailDraft extends SessionEvent {
  const SetDetailDraft(this.text);
  final String? text;
}

/// Overrides the preselected tempo before starting. Still inert.
final class SetStagedBpm extends SessionEvent {
  const SetStagedBpm(this.bpm);
  final int? bpm;
}

/// The ONLY trigger for audio side effects.
final class StartFocus extends SessionEvent {
  const StartFocus({required this.startedAtUtc});
  final DateTime startedAtUtc;
}

/// Records the attempt and returns to `selected`, keeping the exercise chosen
/// so the next Start Focus begins a fresh attempt at 00:00.
final class FinishFocus extends SessionEvent {
  const FinishFocus({required this.endedAtUtc});
  final DateTime endedAtUtc;
}
```

- [ ] **Step 8: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/session/completed_attempt.dart';
export 'src/session/practice_cue.dart';
export 'src/session/practice_deadline.dart';
export 'src/session/session_effect.dart';
export 'src/session/session_event.dart';
```

- [ ] **Step 9: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/effects_test.dart
```

Expected: `All tests passed!` (3 tests)

- [ ] **Step 10: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add semantic cues, deadlines, effects, and events"
```

---

## Task 8: Section progress and the section reducer

**Files:**
- Create: `packages/practice_core/lib/src/session/section_progress.dart`
- Test: `packages/practice_core/test/session/section_progress_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

The visit model is the subtle part. `sectionActive = accumulatedActive + currentVisitActive`, folded only on transitions, never on tick.

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/session/section_progress_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

SectionProgress _fresh() => SectionProgress.notStarted(
      sectionTemplateId: 'sec-1',
      name: 'Technique',
      plannedDuration: const Duration(minutes: 30),
      position: 0,
    );

void main() {
  group('before the section is entered', () {
    test('reports no active time', () {
      final progress = _fresh();
      expect(progress.activeAt(const Duration(minutes: 5)), Duration.zero);
    });
  });

  group('while running', () {
    test('active time is derived from the monotonic value, not accumulated', () {
      final progress = _fresh().entered(const Duration(minutes: 2));

      expect(progress.activeAt(const Duration(minutes: 7)),
          const Duration(minutes: 5));
      expect(progress.activeAt(const Duration(minutes: 12)),
          const Duration(minutes: 10));
    });

    test('reading the same instant twice yields the same answer', () {
      final progress = _fresh().entered(const Duration(minutes: 2));
      final now = const Duration(minutes: 9);

      expect(progress.activeAt(now), progress.activeAt(now));
    });
  });

  group('pausing', () {
    test('freezes active time at the moment of the pause', () {
      final paused = _fresh()
          .entered(const Duration(minutes: 0))
          .paused(const Duration(minutes: 4));

      expect(paused.activeAt(const Duration(minutes: 4)),
          const Duration(minutes: 4));
      expect(
        paused.activeAt(const Duration(minutes: 30)),
        const Duration(minutes: 4),
        reason: 'time spent paused never counts',
      );
    });

    test('resuming excludes the paused span from active time', () {
      final resumed = _fresh()
          .entered(Duration.zero)
          .paused(const Duration(minutes: 4))
          .resumed(const Duration(minutes: 10));

      expect(resumed.activeAt(const Duration(minutes: 12)),
          const Duration(minutes: 6));
    });
  });

  group('revisits', () {
    test('accumulate active time across visits', () {
      final firstVisit =
          _fresh().entered(Duration.zero).folded(const Duration(minutes: 8));

      expect(firstVisit.accumulatedActive, const Duration(minutes: 8));
      expect(firstVisit.currentVisitStartedAt, isNull);

      final secondVisit = firstVisit.entered(const Duration(minutes: 20));

      expect(
        secondVisit.activeAt(const Duration(minutes: 25)),
        const Duration(minutes: 13),
        reason: '8 accumulated + 5 in the current visit',
      );
    });

    test('folding clears the visit so a tick cannot double-count it', () {
      final folded =
          _fresh().entered(Duration.zero).folded(const Duration(minutes: 8));

      expect(folded.activeAt(const Duration(minutes: 50)),
          const Duration(minutes: 8));
      expect(folded.currentVisitPaused, Duration.zero);
      expect(folded.pauseStartedAt, isNull);
    });
  });

  group('overrun', () {
    test('is zero before the planned duration is reached', () {
      final progress = _fresh().entered(Duration.zero);
      expect(progress.overrunAt(const Duration(minutes: 10)), Duration.zero);
    });

    test('grows past the planned duration', () {
      final progress = _fresh().entered(Duration.zero);
      expect(progress.overrunAt(const Duration(minutes: 34)),
          const Duration(minutes: 4));
    });

    test('reports when the target has been reached', () {
      final progress = _fresh().entered(Duration.zero);

      expect(progress.hasReachedTargetAt(const Duration(minutes: 29)), isFalse);
      expect(progress.hasReachedTargetAt(const Duration(minutes: 30)), isTrue);
    });
  });

  group('the target cue', () {
    test('is remembered for the lifetime of the run, surviving revisits', () {
      final cued = _fresh().entered(Duration.zero).withTargetCueEmitted();
      final revisited = cued.folded(const Duration(minutes: 31)).entered(
            const Duration(minutes: 40),
          );

      expect(
        revisited.targetCueEmitted,
        isTrue,
        reason: 'a revisited section that already cued must stay silent',
      );
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/section_progress_test.dart
```

Expected: FAIL — `Undefined name 'SectionProgress'`.

- [ ] **Step 3: Write `section_progress.dart`**

```dart
import 'package:meta/meta.dart';

/// Timing state for one section of a running session.
///
/// Sections ACCUMULATE across revisits: leaving and returning continues the
/// total rather than restarting it. Exercise attempts behave differently — see
/// `FocusState`.
///
/// Active time is always DERIVED from a supplied monotonic value, never
/// accumulated tick by tick, so a dropped frame or a suspended isolate costs
/// nothing.
@immutable
class SectionProgress {
  const SectionProgress({
    required this.sectionTemplateId,
    required this.name,
    required this.plannedDuration,
    required this.position,
    required this.accumulatedActive,
    required this.currentVisitPaused,
    required this.targetCueEmitted,
    this.currentVisitStartedAt,
    this.pauseStartedAt,
  });

  factory SectionProgress.notStarted({
    required String sectionTemplateId,
    required String name,
    required Duration plannedDuration,
    required int position,
  }) {
    return SectionProgress(
      sectionTemplateId: sectionTemplateId,
      name: name,
      plannedDuration: plannedDuration,
      position: position,
      accumulatedActive: Duration.zero,
      currentVisitPaused: Duration.zero,
      targetCueEmitted: false,
    );
  }

  final String sectionTemplateId;
  final String name;
  final Duration plannedDuration;
  final int position;

  /// Folded from completed visits only.
  final Duration accumulatedActive;

  /// Monotonic instant this visit began. Null unless this is the active section.
  final Duration? currentVisitStartedAt;

  /// Paused time accrued within the current visit.
  final Duration currentVisitPaused;

  /// Monotonic instant the current pause began. Non-null only while paused.
  final Duration? pauseStartedAt;

  /// Once per section for the lifetime of the run. Never reset.
  final bool targetCueEmitted;

  bool get isCurrentVisit => currentVisitStartedAt != null;
  bool get isPaused => pauseStartedAt != null;

  Duration currentVisitActive(Duration now) {
    final started = currentVisitStartedAt;
    if (started == null) return Duration.zero;
    // While paused, the clock effectively stopped when the pause began.
    final effectiveNow = pauseStartedAt ?? now;
    final active = effectiveNow - started - currentVisitPaused;
    return active.isNegative ? Duration.zero : active;
  }

  Duration activeAt(Duration now) => accumulatedActive + currentVisitActive(now);

  Duration overrunAt(Duration now) {
    final over = activeAt(now) - plannedDuration;
    return over.isNegative ? Duration.zero : over;
  }

  bool hasReachedTargetAt(Duration now) => activeAt(now) >= plannedDuration;

  /// Total paused time recorded so far in the current visit.
  Duration pausedAt(Duration now) {
    final pauseStart = pauseStartedAt;
    if (pauseStart == null) return currentVisitPaused;
    final open = now - pauseStart;
    return currentVisitPaused + (open.isNegative ? Duration.zero : open);
  }

  /// Begins a visit at [now].
  SectionProgress entered(Duration now) => _copy(
        currentVisitStartedAt: now,
        currentVisitPaused: Duration.zero,
        clearPauseStartedAt: true,
      );

  SectionProgress paused(Duration now) => _copy(pauseStartedAt: now);

  SectionProgress resumed(Duration now) {
    final pauseStart = pauseStartedAt;
    if (pauseStart == null) return this;
    final span = now - pauseStart;
    return _copy(
      currentVisitPaused:
          currentVisitPaused + (span.isNegative ? Duration.zero : span),
      clearPauseStartedAt: true,
    );
  }

  /// Ends the current visit, folding its active time into the total.
  ///
  /// Called ONLY on advance, previous, and end — never on tick.
  SectionProgress folded(Duration now) => _copy(
        accumulatedActive: accumulatedActive + currentVisitActive(now),
        currentVisitPaused: Duration.zero,
        clearCurrentVisitStartedAt: true,
        clearPauseStartedAt: true,
      );

  SectionProgress withTargetCueEmitted() => _copy(targetCueEmitted: true);

  SectionProgress _copy({
    Duration? accumulatedActive,
    Duration? currentVisitStartedAt,
    Duration? currentVisitPaused,
    Duration? pauseStartedAt,
    bool? targetCueEmitted,
    bool clearCurrentVisitStartedAt = false,
    bool clearPauseStartedAt = false,
  }) {
    return SectionProgress(
      sectionTemplateId: sectionTemplateId,
      name: name,
      plannedDuration: plannedDuration,
      position: position,
      accumulatedActive: accumulatedActive ?? this.accumulatedActive,
      currentVisitStartedAt: clearCurrentVisitStartedAt
          ? null
          : (currentVisitStartedAt ?? this.currentVisitStartedAt),
      currentVisitPaused: currentVisitPaused ?? this.currentVisitPaused,
      pauseStartedAt:
          clearPauseStartedAt ? null : (pauseStartedAt ?? this.pauseStartedAt),
      targetCueEmitted: targetCueEmitted ?? this.targetCueEmitted,
    );
  }
}
```

- [ ] **Step 4: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/session/section_progress.dart';
```

- [ ] **Step 5: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/section_progress_test.dart
```

Expected: `All tests passed!` (11 tests)

- [ ] **Step 6: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add section visit-accumulation timing model"
```

---

## Task 9: Focus state and the focus reducer

**Files:**
- Create: `packages/practice_core/lib/src/session/focus_state.dart`
- Create: `packages/practice_core/lib/src/session/focus_reducer.dart`
- Test: `packages/practice_core/test/session/focus_reducer_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/session/focus_reducer_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

const _select = SelectExercise(
  slotId: 'slot-1',
  exerciseId: 'ex-1',
  exerciseName: 'Alternate Picking',
  stagedBpm: 120,
  targetBpm: 160,
  targetDuration: Duration(minutes: 10),
);

FocusState _selected() =>
    focusReduce(const FocusState.idle(), _select, Duration.zero).next;

FocusState _running(Duration at) => focusReduce(
      _selected(),
      StartFocus(startedAtUtc: DateTime.utc(2026, 7, 27, 10)),
      at,
    ).next;

void main() {
  group('selection is inert', () {
    test('moves to selected and stages the configuration', () {
      final transition =
          focusReduce(const FocusState.idle(), _select, Duration.zero);

      expect(transition.next.status, FocusStatus.selected);
      expect(transition.next.selectedSlotId, 'slot-1');
      expect(transition.next.stagedBpm, 120);
      expect(transition.next.targetDuration, const Duration(minutes: 10));
    });

    test('emits no effects at all, so browsing never touches audio', () {
      final transition =
          focusReduce(const FocusState.idle(), _select, Duration.zero);

      expect(transition.effects, isEmpty);
    });

    test('starts no timer', () {
      expect(_selected().startedAtMonotonic, isNull);
    });

    test('the staged tempo can be overridden before starting', () {
      final transition =
          focusReduce(_selected(), const SetStagedBpm(96), Duration.zero);

      expect(transition.next.stagedBpm, 96);
      expect(transition.effects, isEmpty);
    });

    test('clearing returns to idle', () {
      final transition =
          focusReduce(_selected(), const ClearSelection(), Duration.zero);

      expect(transition.next.status, FocusStatus.idle);
      expect(transition.next.selectedSlotId, isNull);
    });

    test('a practice detail draft can be captured without starting', () {
      final transition = focusReduce(
        _selected(),
        const SetDetailDraft('Minor legato over 4 strings'),
        Duration.zero,
      );

      expect(transition.next.practiceDetailDraft, 'Minor legato over 4 strings');
      expect(transition.next.status, FocusStatus.selected);
    });
  });

  group('starting focus', () {
    test('begins at 00:00 and schedules the target deadline', () {
      final transition = focusReduce(
        _selected(),
        StartFocus(startedAtUtc: DateTime.utc(2026, 7, 27, 10)),
        const Duration(minutes: 3),
      );

      expect(transition.next.status, FocusStatus.running);
      expect(transition.next.activeAt(const Duration(minutes: 3)),
          Duration.zero);
      expect(
        transition.effects,
        contains(const SchedulePracticeDeadline(PracticeDeadline(
          id: 'focus:slot-1',
          type: PracticeDeadlineType.exerciseTarget,
          atMonotonic: Duration(minutes: 13),
        ))),
      );
    });

    test('is rejected while an attempt is already running', () {
      final running = _running(Duration.zero);
      final transition = focusReduce(
        running,
        StartFocus(startedAtUtc: DateTime.utc(2026, 7, 27, 10)),
        const Duration(minutes: 2),
      );

      expect(transition.next, same(running));
      expect(transition.effects, isEmpty);
    });

    test('schedules nothing when the exercise has no target', () {
      final noTarget = focusReduce(
        const FocusState.idle(),
        const SelectExercise(
          slotId: 'slot-2',
          exerciseId: 'ex-2',
          exerciseName: 'Free improvisation',
        ),
        Duration.zero,
      ).next;

      final transition = focusReduce(
        noTarget,
        StartFocus(startedAtUtc: DateTime.utc(2026, 7, 27, 10)),
        Duration.zero,
      );

      expect(transition.effects, isEmpty);
    });
  });

  group('reaching the target', () {
    test('cues once and keeps running into overrun', () {
      final running = _running(Duration.zero);
      final transition =
          focusReduce(running, const Tick(), const Duration(minutes: 10));

      expect(transition.effects,
          contains(const PlayCue(PracticeCue.exerciseTargetReached)));
      expect(transition.next.status, FocusStatus.running,
          reason: 'the target never stops the attempt');
      expect(transition.next.activeAt(const Duration(minutes: 12)),
          const Duration(minutes: 12));
    });

    test('does not cue twice', () {
      final running = _running(Duration.zero);
      final afterCue =
          focusReduce(running, const Tick(), const Duration(minutes: 10)).next;
      final again =
          focusReduce(afterCue, const Tick(), const Duration(minutes: 11));

      expect(again.effects, isEmpty);
    });

    test('tick is idempotent for the same instant', () {
      final running = _running(Duration.zero);
      final once =
          focusReduce(running, const Tick(), const Duration(minutes: 4));
      final twice =
          focusReduce(once.next, const Tick(), const Duration(minutes: 4));

      expect(twice.effects, isEmpty);
      expect(twice.next.activeAt(const Duration(minutes: 4)),
          once.next.activeAt(const Duration(minutes: 4)));
    });
  });

  group('finishing focus', () {
    test('records the attempt and returns to selected, not idle', () {
      final running = _running(Duration.zero);
      final transition = focusReduce(
        running,
        FinishFocus(endedAtUtc: DateTime.utc(2026, 7, 27, 10, 7)),
        const Duration(minutes: 7),
      );

      expect(transition.next.status, FocusStatus.selected);
      expect(transition.next.selectedSlotId, 'slot-1');

      final recorded =
          transition.effects.whereType<RecordAttempt>().single.attempt;
      expect(recorded.activeDuration, const Duration(minutes: 7));
      expect(recorded.bpmUsed, 120);
      expect(recorded.targetDuration, const Duration(minutes: 10));
      expect(recorded.exerciseNameSnapshot, 'Alternate Picking');
    });

    test('cancels the pending deadline', () {
      final running = _running(Duration.zero);
      final transition = focusReduce(
        running,
        FinishFocus(endedAtUtc: DateTime.utc(2026, 7, 27, 10, 7)),
        const Duration(minutes: 7),
      );

      expect(transition.effects,
          contains(const CancelPracticeDeadline('focus:slot-1')));
    });

    test('the next start is a fresh attempt from 00:00, never a resume', () {
      final finished = focusReduce(
        _running(Duration.zero),
        FinishFocus(endedAtUtc: DateTime.utc(2026, 7, 27, 10, 7)),
        const Duration(minutes: 7),
      ).next;

      final restarted = focusReduce(
        finished,
        StartFocus(startedAtUtc: DateTime.utc(2026, 7, 27, 10, 20)),
        const Duration(minutes: 20),
      ).next;

      expect(restarted.activeAt(const Duration(minutes: 20)), Duration.zero);
      expect(restarted.targetCueEmitted, isFalse,
          reason: 'a new attempt gets its own cue');
    });
  });

  group('pausing', () {
    test('excludes paused time from the attempt', () {
      final running = _running(Duration.zero);
      final paused =
          focusReduce(running, const PauseSession(), const Duration(minutes: 3))
              .next;
      final resumed = focusReduce(
        paused,
        const ResumeSession(),
        const Duration(minutes: 9),
      ).next;

      expect(resumed.activeAt(const Duration(minutes: 10)),
          const Duration(minutes: 4));
    });

    test('freezes the attempt clock while paused', () {
      final paused = focusReduce(
        _running(Duration.zero),
        const PauseSession(),
        const Duration(minutes: 3),
      ).next;

      expect(paused.status, FocusStatus.paused);
      expect(paused.activeAt(const Duration(minutes: 30)),
          const Duration(minutes: 3));
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/focus_reducer_test.dart
```

Expected: FAIL — `Undefined name 'FocusState'`.

- [ ] **Step 3: Write `focus_state.dart`**

```dart
import 'package:meta/meta.dart';

enum FocusStatus { idle, selected, running, paused }

/// Exercise focus within the active section.
///
/// Unlike sections, attempts NEVER accumulate: every Start Focus begins a fresh
/// attempt at 00:00. Returning to an exercise later produces a new attempt, and
/// history keeps both as distinct facts.
@immutable
class FocusState {
  const FocusState({
    required this.status,
    required this.pausedTotal,
    required this.targetCueEmitted,
    this.selectedSlotId,
    this.selectedExerciseId,
    this.selectedExerciseName,
    this.practiceDetailDraft,
    this.stagedBpm,
    this.targetBpm,
    this.targetDuration,
    this.tuningLabel,
    this.startedAtMonotonic,
    this.startedAtUtc,
    this.pauseStartedAt,
  });

  const FocusState.idle()
      : status = FocusStatus.idle,
        pausedTotal = Duration.zero,
        targetCueEmitted = false,
        selectedSlotId = null,
        selectedExerciseId = null,
        selectedExerciseName = null,
        practiceDetailDraft = null,
        stagedBpm = null,
        targetBpm = null,
        targetDuration = null,
        tuningLabel = null,
        startedAtMonotonic = null,
        startedAtUtc = null,
        pauseStartedAt = null;

  final FocusStatus status;
  final String? selectedSlotId;
  final String? selectedExerciseId;
  final String? selectedExerciseName;

  /// Optional free text, captured before starting. Never required.
  final String? practiceDetailDraft;

  /// Preselected from progression, freely editable before Start Focus.
  final int? stagedBpm;

  final int? targetBpm;
  final Duration? targetDuration;
  final String? tuningLabel;

  final Duration? startedAtMonotonic;
  final DateTime? startedAtUtc;
  final Duration pausedTotal;
  final Duration? pauseStartedAt;

  /// Once per attempt. Reset by each new Start Focus.
  final bool targetCueEmitted;

  bool get isActive =>
      status == FocusStatus.running || status == FocusStatus.paused;

  /// The deadline identity for this selection, stable across the attempt.
  String? get deadlineId =>
      selectedSlotId == null ? null : 'focus:$selectedSlotId';

  Duration activeAt(Duration now) {
    final started = startedAtMonotonic;
    if (started == null) return Duration.zero;
    final effectiveNow = pauseStartedAt ?? now;
    final active = effectiveNow - started - pausedTotal;
    return active.isNegative ? Duration.zero : active;
  }

  Duration pausedAt(Duration now) {
    final pauseStart = pauseStartedAt;
    if (pauseStart == null) return pausedTotal;
    final open = now - pauseStart;
    return pausedTotal + (open.isNegative ? Duration.zero : open);
  }

  bool hasReachedTargetAt(Duration now) {
    final target = targetDuration;
    if (target == null) return false;
    return activeAt(now) >= target;
  }

  FocusState copyWith({
    FocusStatus? status,
    String? selectedSlotId,
    String? selectedExerciseId,
    String? selectedExerciseName,
    String? practiceDetailDraft,
    int? stagedBpm,
    int? targetBpm,
    Duration? targetDuration,
    String? tuningLabel,
    Duration? startedAtMonotonic,
    DateTime? startedAtUtc,
    Duration? pausedTotal,
    Duration? pauseStartedAt,
    bool? targetCueEmitted,
    bool clearStartedAt = false,
    bool clearPauseStartedAt = false,
    bool clearDetailDraft = false,
    bool clearStagedBpm = false,
  }) {
    return FocusState(
      status: status ?? this.status,
      selectedSlotId: selectedSlotId ?? this.selectedSlotId,
      selectedExerciseId: selectedExerciseId ?? this.selectedExerciseId,
      selectedExerciseName: selectedExerciseName ?? this.selectedExerciseName,
      practiceDetailDraft: clearDetailDraft
          ? null
          : (practiceDetailDraft ?? this.practiceDetailDraft),
      stagedBpm: clearStagedBpm ? null : (stagedBpm ?? this.stagedBpm),
      targetBpm: targetBpm ?? this.targetBpm,
      targetDuration: targetDuration ?? this.targetDuration,
      tuningLabel: tuningLabel ?? this.tuningLabel,
      startedAtMonotonic: clearStartedAt
          ? null
          : (startedAtMonotonic ?? this.startedAtMonotonic),
      startedAtUtc:
          clearStartedAt ? null : (startedAtUtc ?? this.startedAtUtc),
      pausedTotal: pausedTotal ?? this.pausedTotal,
      pauseStartedAt:
          clearPauseStartedAt ? null : (pauseStartedAt ?? this.pauseStartedAt),
      targetCueEmitted: targetCueEmitted ?? this.targetCueEmitted,
    );
  }
}
```

- [ ] **Step 4: Write `focus_reducer.dart`**

```dart
import 'package:meta/meta.dart';

import 'completed_attempt.dart';
import 'focus_state.dart';
import 'practice_cue.dart';
import 'practice_deadline.dart';
import 'session_effect.dart';
import 'session_event.dart';

@immutable
class FocusTransition {
  const FocusTransition(this.next, [this.effects = const []]);
  final FocusState next;
  final List<SessionEffect> effects;
}

/// Reduces exercise focus within the active section.
///
/// Scoped deliberately: this never sees `SessionState`. The composition in
/// `session_reducer.dart` wires the two together.
FocusTransition focusReduce(
  FocusState state,
  SessionEvent event,
  Duration monotonicNow,
) {
  return switch (event) {
    SelectExercise() => _select(state, event),
    ClearSelection() => const FocusTransition(FocusState.idle()),
    SetDetailDraft() => FocusTransition(
        state.copyWith(
          practiceDetailDraft: event.text,
          clearDetailDraft: event.text == null,
        ),
      ),
    SetStagedBpm() => FocusTransition(
        state.copyWith(stagedBpm: event.bpm, clearStagedBpm: event.bpm == null),
      ),
    StartFocus() => _start(state, event, monotonicNow),
    FinishFocus() => _finish(state, event, monotonicNow),
    PauseSession() => _pause(state, monotonicNow),
    ResumeSession() => _resume(state, monotonicNow),
    Tick() => _tick(state, monotonicNow),
    _ => FocusTransition(state),
  };
}

/// Selection is inert: no timer, no audio, no BPM change, no record.
FocusTransition _select(FocusState state, SelectExercise event) {
  if (state.isActive) return FocusTransition(state);

  return FocusTransition(
    FocusState(
      status: FocusStatus.selected,
      selectedSlotId: event.slotId,
      selectedExerciseId: event.exerciseId,
      selectedExerciseName: event.exerciseName,
      stagedBpm: event.stagedBpm,
      targetBpm: event.targetBpm,
      targetDuration: event.targetDuration,
      tuningLabel: event.tuningLabel,
      pausedTotal: Duration.zero,
      targetCueEmitted: false,
    ),
  );
}

FocusTransition _start(
  FocusState state,
  StartFocus event,
  Duration monotonicNow,
) {
  // One attempt at a time.
  if (state.status != FocusStatus.selected) return FocusTransition(state);

  final next = state.copyWith(
    status: FocusStatus.running,
    startedAtMonotonic: monotonicNow,
    startedAtUtc: event.startedAtUtc,
    pausedTotal: Duration.zero,
    targetCueEmitted: false,
    clearPauseStartedAt: true,
  );

  final target = state.targetDuration;
  final deadlineId = state.deadlineId;
  if (target == null || deadlineId == null) return FocusTransition(next);

  return FocusTransition(next, [
    SchedulePracticeDeadline(
      PracticeDeadline(
        id: deadlineId,
        type: PracticeDeadlineType.exerciseTarget,
        atMonotonic: monotonicNow + target,
      ),
    ),
  ]);
}

FocusTransition _finish(
  FocusState state,
  FinishFocus event,
  Duration monotonicNow,
) {
  if (!state.isActive) return FocusTransition(state);
  return FocusTransition(
    _toSelected(state),
    _finishEffects(state, event.endedAtUtc, monotonicNow),
  );
}

/// Shared by explicit Finish Focus and by the auto-finish the composition
/// performs on section navigation.
List<SessionEffect> _finishEffects(
  FocusState state,
  DateTime endedAtUtc,
  Duration monotonicNow,
) {
  final effects = <SessionEffect>[
    RecordAttempt(
      CompletedAttempt(
        exerciseId: state.selectedExerciseId,
        exerciseSlotId: state.selectedSlotId,
        exerciseNameSnapshot: state.selectedExerciseName ?? 'Unknown exercise',
        targetDuration: state.targetDuration,
        activeDuration: state.activeAt(monotonicNow),
        pausedDuration: state.pausedAt(monotonicNow),
        bpmUsed: state.stagedBpm,
        targetBpm: state.targetBpm,
        startedAtUtc: state.startedAtUtc ?? endedAtUtc,
        endedAtUtc: endedAtUtc,
        practiceDetailDraft: state.practiceDetailDraft,
      ),
    ),
  ];

  final deadlineId = state.deadlineId;
  if (deadlineId != null && state.targetDuration != null) {
    effects.add(CancelPracticeDeadline(deadlineId));
  }
  return effects;
}

/// Returns to `selected`, keeping the exercise chosen so the next Start Focus
/// creates a fresh attempt.
FocusState _toSelected(FocusState state) => FocusState(
      status: FocusStatus.selected,
      selectedSlotId: state.selectedSlotId,
      selectedExerciseId: state.selectedExerciseId,
      selectedExerciseName: state.selectedExerciseName,
      stagedBpm: state.stagedBpm,
      targetBpm: state.targetBpm,
      targetDuration: state.targetDuration,
      tuningLabel: state.tuningLabel,
      pausedTotal: Duration.zero,
      targetCueEmitted: false,
    );

FocusTransition _pause(FocusState state, Duration monotonicNow) {
  if (state.status != FocusStatus.running) return FocusTransition(state);
  return FocusTransition(
    state.copyWith(status: FocusStatus.paused, pauseStartedAt: monotonicNow),
  );
}

FocusTransition _resume(FocusState state, Duration monotonicNow) {
  if (state.status != FocusStatus.paused) return FocusTransition(state);
  final pauseStart = state.pauseStartedAt;
  if (pauseStart == null) return FocusTransition(state);

  final span = monotonicNow - pauseStart;
  return FocusTransition(
    state.copyWith(
      status: FocusStatus.running,
      pausedTotal: state.pausedTotal + (span.isNegative ? Duration.zero : span),
      clearPauseStartedAt: true,
    ),
  );
}

/// Reaching the target cues once and changes nothing else: no stop, no exercise
/// switch, no section advance.
FocusTransition _tick(FocusState state, Duration monotonicNow) {
  if (state.status != FocusStatus.running) return FocusTransition(state);
  if (state.targetCueEmitted) return FocusTransition(state);
  if (!state.hasReachedTargetAt(monotonicNow)) return FocusTransition(state);

  return FocusTransition(
    state.copyWith(targetCueEmitted: true),
    const [PlayCue(PracticeCue.exerciseTargetReached)],
  );
}

/// Exposed for the composition, which auto-finishes an attempt when the user
/// navigates away.
List<SessionEffect> focusAutoFinishEffects(
  FocusState state,
  DateTime endedAtUtc,
  Duration monotonicNow,
) =>
    _finishEffects(state, endedAtUtc, monotonicNow);

/// Exposed for the composition: the state an auto-finished attempt leaves
/// behind.
FocusState focusAfterFinish(FocusState state) => _toSelected(state);
```

- [ ] **Step 5: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/session/focus_reducer.dart';
export 'src/session/focus_state.dart';
```

- [ ] **Step 6: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/focus_reducer_test.dart
```

Expected: `All tests passed!` (17 tests)

- [ ] **Step 7: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): add exercise focus state machine"
```

---

## Task 10: Session state and the composed reducer

**Files:**
- Create: `packages/practice_core/lib/src/session/session_state.dart`
- Create: `packages/practice_core/lib/src/session/session_reducer.dart`
- Test: `packages/practice_core/test/session/session_reducer_test.dart`
- Modify: `packages/practice_core/lib/practice_core.dart`

- [ ] **Step 1: Write the failing test**

Create `packages/practice_core/test/session/session_reducer_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _utc = DateTime.utc(2026, 7, 27, 20);

SessionState _idle({
  SectionCompletionMode mode = SectionCompletionMode.manual,
}) {
  return SessionState.notStarted(
    templateId: 'tpl-1',
    templateName: 'Normal Practice',
    completionMode: mode,
    sections: [
      SectionProgress.notStarted(
        sectionTemplateId: 'sec-1',
        name: 'Warm-up',
        plannedDuration: const Duration(minutes: 10),
        position: 0,
      ),
      SectionProgress.notStarted(
        sectionTemplateId: 'sec-2',
        name: 'Technique',
        plannedDuration: const Duration(minutes: 30),
        position: 1,
      ),
    ],
  );
}

SessionState _running({
  SectionCompletionMode mode = SectionCompletionMode.manual,
}) =>
    reduce(_idle(mode: mode), StartSession(startedAtUtc: _utc), Duration.zero)
        .next;

const _selectLegato = SelectExercise(
  slotId: 'slot-1',
  exerciseId: 'ex-1',
  exerciseName: 'Legato',
  stagedBpm: 110,
  targetDuration: Duration(minutes: 10),
);

void main() {
  group('starting', () {
    test('enters the first section and schedules its deadline', () {
      final transition = reduce(
        _idle(),
        StartSession(startedAtUtc: _utc),
        Duration.zero,
      );

      expect(transition.next.status, SessionStatus.running);
      expect(transition.next.currentIndex, 0);
      expect(
        transition.effects,
        contains(const SchedulePracticeDeadline(PracticeDeadline(
          id: 'section:sec-1',
          type: PracticeDeadlineType.sectionTarget,
          atMonotonic: Duration(minutes: 10),
        ))),
      );
    });
  });

  group('section target', () {
    test('cues once and enters awaitingAdvance under manual mode', () {
      final running = _running();
      final transition =
          reduce(running, const Tick(), const Duration(minutes: 10));

      expect(transition.next.status, SessionStatus.awaitingAdvance);
      expect(transition.effects,
          contains(const PlayCue(PracticeCue.sectionTargetReached)));
    });

    test('keeps counting overrun while awaiting advance', () {
      final awaiting =
          reduce(_running(), const Tick(), const Duration(minutes: 10)).next;
      final later =
          reduce(awaiting, const Tick(), const Duration(minutes: 14)).next;

      expect(later.currentSection.overrunAt(const Duration(minutes: 14)),
          const Duration(minutes: 4));
      expect(later.status, SessionStatus.awaitingAdvance);
    });

    test('does not cue the same section twice', () {
      final awaiting =
          reduce(_running(), const Tick(), const Duration(minutes: 10)).next;
      final again = reduce(awaiting, const Tick(), const Duration(minutes: 11));

      expect(again.effects, isEmpty);
    });
  });

  group('advancing', () {
    test('folds the finished section and enters the next', () {
      final awaiting =
          reduce(_running(), const Tick(), const Duration(minutes: 10)).next;
      final advanced = reduce(
        awaiting,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 12),
      );

      expect(advanced.next.currentIndex, 1);
      expect(advanced.next.sections[0].accumulatedActive,
          const Duration(minutes: 12));
      expect(advanced.effects,
          contains(const CancelPracticeDeadline('section:sec-1')));
    });

    test('advancing past the last section finishes the session', () {
      var state = _running();
      state = reduce(state, AdvanceSection(atUtc: _utc), const Duration(minutes: 10))
          .next;
      final finished = reduce(
        state,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 40),
      );

      expect(finished.next.status, SessionStatus.finished);
    });
  });

  group('revisiting a section', () {
    test('accumulates active time rather than restarting it', () {
      var state = _running();
      state = reduce(state, AdvanceSection(atUtc: _utc), const Duration(minutes: 8))
          .next;
      state = reduce(state, PreviousSection(atUtc: _utc), const Duration(minutes: 20))
          .next;

      expect(state.currentIndex, 0);
      expect(
        state.currentSection.activeAt(const Duration(minutes: 25)),
        const Duration(minutes: 13),
        reason: '8 from the first visit + 5 from the second',
      );
    });

    test('does not re-cue a section that already cued', () {
      var state = _running();
      state = reduce(state, const Tick(), const Duration(minutes: 10)).next;
      state = reduce(state, AdvanceSection(atUtc: _utc), const Duration(minutes: 11))
          .next;
      state = reduce(state, PreviousSection(atUtc: _utc), const Duration(minutes: 12))
          .next;

      final transition =
          reduce(state, const Tick(), const Duration(minutes: 13));

      expect(transition.effects, isEmpty);
    });
  });

  group('pausing', () {
    test('excludes paused time from section active time', () {
      var state = _running();
      state = reduce(state, const PauseSession(), const Duration(minutes: 3))
          .next;
      state = reduce(state, const ResumeSession(), const Duration(minutes: 9))
          .next;

      expect(state.currentSection.activeAt(const Duration(minutes: 10)),
          const Duration(minutes: 4));
    });

    test('resume derives awaitingAdvance when the target already passed', () {
      var state = _running();
      state = reduce(state, const PauseSession(), const Duration(minutes: 3))
          .next;
      state = reduce(state, const ResumeSession(), const Duration(minutes: 5))
          .next;
      state = reduce(state, const Tick(), const Duration(minutes: 20)).next;

      expect(state.status, SessionStatus.awaitingAdvance);
    });

    test('pauses the focus attempt too', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc), Duration.zero).next;
      state = reduce(state, const PauseSession(), const Duration(minutes: 2))
          .next;

      expect(state.focus.status, FocusStatus.paused);
    });
  });

  group('auto-advance', () {
    test('advances immediately when no attempt is running', () {
      final running = _running(mode: SectionCompletionMode.autoAdvance);
      final transition =
          reduce(running, const Tick(), const Duration(minutes: 10));

      expect(transition.next.currentIndex, 1);
      expect(transition.effects,
          contains(const PlayCue(PracticeCue.sectionTargetReached)));
    });

    test('defers while an attempt is running, never interrupting it', () {
      var state = _running(mode: SectionCompletionMode.autoAdvance);
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc), Duration.zero).next;

      final transition =
          reduce(state, const Tick(), const Duration(minutes: 10));

      expect(transition.next.currentIndex, 0, reason: 'the section held');
      expect(transition.next.autoAdvancePending, isTrue);
      expect(transition.next.focus.status, FocusStatus.running);
      expect(transition.effects,
          contains(const PlayCue(PracticeCue.sectionTargetReached)));
    });

    test('performs the deferred advance when the attempt finishes', () {
      var state = _running(mode: SectionCompletionMode.autoAdvance);
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc), Duration.zero).next;
      state = reduce(state, const Tick(), const Duration(minutes: 10)).next;

      final transition = reduce(
        state,
        FinishFocus(endedAtUtc: _utc.add(const Duration(minutes: 12))),
        const Duration(minutes: 12),
      );

      expect(transition.next.currentIndex, 1);
      expect(transition.next.autoAdvancePending, isFalse);
      expect(transition.effects.whereType<RecordAttempt>(), hasLength(1));
    });
  });

  group('navigating while an attempt runs', () {
    test('auto-finishes and records the attempt, then advances', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc), Duration.zero).next;

      final transition = reduce(
        state,
        AdvanceSection(atUtc: _utc),
        const Duration(minutes: 7, seconds: 43),
      );

      final recorded =
          transition.effects.whereType<RecordAttempt>().single.attempt;
      expect(recorded.activeDuration, const Duration(minutes: 7, seconds: 43));
      expect(transition.next.currentIndex, 1);
    });

    test('ending the session auto-finishes the attempt too', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, StartFocus(startedAtUtc: _utc), Duration.zero).next;

      final transition = reduce(
        state,
        EndSession(endedAtUtc: _utc.add(const Duration(minutes: 5))),
        const Duration(minutes: 5),
      );

      expect(transition.next.status, SessionStatus.finished);
      expect(transition.effects.whereType<RecordAttempt>(), hasLength(1));
    });

    test('a section revisit starts with no exercise selected', () {
      var state = _running();
      state = reduce(state, _selectLegato, Duration.zero).next;
      state = reduce(state, AdvanceSection(atUtc: _utc), const Duration(minutes: 5))
          .next;

      expect(state.focus.status, FocusStatus.idle);
    });
  });

  group('simple mode', () {
    test('a section with no exercises runs entirely on its own timer', () {
      var state = _running();
      state = reduce(state, const Tick(), const Duration(minutes: 5)).next;

      expect(state.focus.status, FocusStatus.idle);
      expect(state.currentSection.activeAt(const Duration(minutes: 5)),
          const Duration(minutes: 5));
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/session_reducer_test.dart
```

Expected: FAIL — `Undefined name 'SessionState'`.

- [ ] **Step 3: Write `session_state.dart`**

```dart
import 'package:meta/meta.dart';

import 'focus_state.dart';
import 'section_progress.dart';

enum SessionStatus { idle, running, paused, awaitingAdvance, finished }

/// Applies to SECTIONS only. It never switches exercises, and never interrupts
/// a running attempt.
enum SectionCompletionMode { manual, autoAdvance }

@immutable
class SessionState {
  const SessionState({
    required this.status,
    required this.templateId,
    required this.templateName,
    required this.sections,
    required this.currentIndex,
    required this.completionMode,
    required this.autoAdvancePending,
    required this.focus,
    this.startedAtUtc,
  });

  factory SessionState.notStarted({
    required String templateId,
    required String templateName,
    required List<SectionProgress> sections,
    SectionCompletionMode completionMode = SectionCompletionMode.manual,
  }) {
    return SessionState(
      status: SessionStatus.idle,
      templateId: templateId,
      templateName: templateName,
      sections: List.unmodifiable(sections),
      currentIndex: 0,
      completionMode: completionMode,
      autoAdvancePending: false,
      focus: const FocusState.idle(),
    );
  }

  final SessionStatus status;
  final String templateId;
  final String templateName;
  final List<SectionProgress> sections;
  final int currentIndex;
  final SectionCompletionMode completionMode;

  /// Set when an auto-advance fired while an attempt was running. Performed
  /// when the attempt finishes.
  final bool autoAdvancePending;

  /// Focus is scoped to the current section and resets on every section change.
  final FocusState focus;

  final DateTime? startedAtUtc;

  SectionProgress get currentSection => sections[currentIndex];

  bool get isLastSection => currentIndex == sections.length - 1;

  Duration get plannedDuration => sections.fold(
        Duration.zero,
        (total, section) => total + section.plannedDuration,
      );

  /// Session totals are DERIVED by summing sections. Two sources for one number
  /// would eventually disagree.
  Duration activeAt(Duration now) => sections.fold(
        Duration.zero,
        (total, section) => total + section.activeAt(now),
      );

  Duration pausedAt(Duration now) => sections.fold(
        Duration.zero,
        (total, section) => total + section.pausedAt(now),
      );

  SessionState copyWith({
    SessionStatus? status,
    List<SectionProgress>? sections,
    int? currentIndex,
    SectionCompletionMode? completionMode,
    bool? autoAdvancePending,
    FocusState? focus,
    DateTime? startedAtUtc,
  }) {
    return SessionState(
      status: status ?? this.status,
      templateId: templateId,
      templateName: templateName,
      sections: sections ?? this.sections,
      currentIndex: currentIndex ?? this.currentIndex,
      completionMode: completionMode ?? this.completionMode,
      autoAdvancePending: autoAdvancePending ?? this.autoAdvancePending,
      focus: focus ?? this.focus,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
    );
  }

  SessionState withSection(int index, SectionProgress section) {
    final list = List<SectionProgress>.of(sections);
    list[index] = section;
    return copyWith(sections: List.unmodifiable(list));
  }
}
```

- [ ] **Step 4: Write `session_reducer.dart`**

```dart
import 'package:meta/meta.dart';

import 'focus_reducer.dart';
import 'focus_state.dart';
import 'practice_cue.dart';
import 'practice_deadline.dart';
import 'section_progress.dart';
import 'session_effect.dart';
import 'session_event.dart';
import 'session_state.dart';

@immutable
class SessionTransition {
  const SessionTransition(this.next, [this.effects = const []]);
  final SessionState next;
  final List<SessionEffect> effects;
}

/// The composed session reducer.
///
/// Section-level events drive the section machine; focus-level events drive the
/// focus machine; a tick drives both and concatenates their effects. Pure and
/// synchronous: no clock is called, no id is generated, no I/O happens.
SessionTransition reduce(
  SessionState state,
  SessionEvent event,
  Duration monotonicNow,
) {
  return switch (event) {
    StartSession() => _start(state, event, monotonicNow),
    PauseSession() => _pause(state, monotonicNow),
    ResumeSession() => _resume(state, monotonicNow),
    AdvanceSection() =>
      _navigate(state, monotonicNow, forward: true, atUtc: event.atUtc),
    PreviousSection() =>
      _navigate(state, monotonicNow, forward: false, atUtc: event.atUtc),
    EndSession() => _end(state, event, monotonicNow),
    Tick() => _tick(state, monotonicNow),
    FinishFocus() => _finishFocus(state, event, monotonicNow),
    _ => _delegateToFocus(state, event, monotonicNow),
  };
}

String _sectionDeadlineId(SectionProgress section) =>
    'section:${section.sectionTemplateId}';

SessionEffect _scheduleSection(SectionProgress section, Duration monotonicNow) {
  final remaining = section.plannedDuration - section.activeAt(monotonicNow);
  return SchedulePracticeDeadline(
    PracticeDeadline(
      id: _sectionDeadlineId(section),
      type: PracticeDeadlineType.sectionTarget,
      atMonotonic:
          monotonicNow + (remaining.isNegative ? Duration.zero : remaining),
    ),
  );
}

SessionTransition _start(
  SessionState state,
  StartSession event,
  Duration monotonicNow,
) {
  if (state.status != SessionStatus.idle) return SessionTransition(state);

  final entered = state.currentSection.entered(monotonicNow);
  final next = state
      .withSection(state.currentIndex, entered)
      .copyWith(status: SessionStatus.running, startedAtUtc: event.startedAtUtc);

  return SessionTransition(next, [_scheduleSection(entered, monotonicNow)]);
}

SessionTransition _pause(SessionState state, Duration monotonicNow) {
  if (state.status != SessionStatus.running &&
      state.status != SessionStatus.awaitingAdvance) {
    return SessionTransition(state);
  }

  final focus = focusReduce(state.focus, const PauseSession(), monotonicNow);
  final next = state
      .withSection(state.currentIndex, state.currentSection.paused(monotonicNow))
      .copyWith(status: SessionStatus.paused, focus: focus.next);

  return SessionTransition(next, [
    CancelPracticeDeadline(_sectionDeadlineId(state.currentSection)),
    ...focus.effects,
  ]);
}

SessionTransition _resume(SessionState state, Duration monotonicNow) {
  if (state.status != SessionStatus.paused) return SessionTransition(state);

  final resumed = state.currentSection.resumed(monotonicNow);
  final focus = focusReduce(state.focus, const ResumeSession(), monotonicNow);

  // Derived, not stored: where we return to depends only on the clock.
  final status = resumed.hasReachedTargetAt(monotonicNow)
      ? SessionStatus.awaitingAdvance
      : SessionStatus.running;

  final next = state
      .withSection(state.currentIndex, resumed)
      .copyWith(status: status, focus: focus.next);

  final effects = <SessionEffect>[...focus.effects];
  if (status == SessionStatus.running) {
    effects.add(_scheduleSection(resumed, monotonicNow));
  }
  return SessionTransition(next, effects);
}

/// Advance and previous share everything except the index arithmetic.
SessionTransition _navigate(
  SessionState state,
  Duration monotonicNow, {
  required bool forward,
  required DateTime atUtc,
}) {
  if (state.status == SessionStatus.idle ||
      state.status == SessionStatus.finished) {
    return SessionTransition(state);
  }

  final effects = <SessionEffect>[
    CancelPracticeDeadline(_sectionDeadlineId(state.currentSection)),
  ];

  // Explicit navigation is sufficient intent: never block on Finish Focus.
  if (state.focus.isActive) {
    effects.addAll(
      focusAutoFinishEffects(state.focus, atUtc, monotonicNow),
    );
  }

  final folded = state.currentSection.folded(monotonicNow);
  var next = state.withSection(state.currentIndex, folded);

  if (forward && state.isLastSection) {
    return SessionTransition(
      next.copyWith(
        status: SessionStatus.finished,
        focus: const FocusState.idle(),
        autoAdvancePending: false,
      ),
      effects,
    );
  }

  final targetIndex = forward
      ? state.currentIndex + 1
      : (state.currentIndex == 0 ? 0 : state.currentIndex - 1);

  final entered = next.sections[targetIndex].entered(monotonicNow);
  next = next.withSection(targetIndex, entered).copyWith(
        currentIndex: targetIndex,
        status: SessionStatus.running,
        // Focus is scoped to a section; a revisit starts with no selection.
        focus: const FocusState.idle(),
        autoAdvancePending: false,
      );

  effects.add(_scheduleSection(entered, monotonicNow));
  return SessionTransition(next, effects);
}

SessionTransition _end(
  SessionState state,
  EndSession event,
  Duration monotonicNow,
) {
  if (state.status == SessionStatus.idle ||
      state.status == SessionStatus.finished) {
    return SessionTransition(state);
  }

  final effects = <SessionEffect>[
    CancelPracticeDeadline(_sectionDeadlineId(state.currentSection)),
  ];

  if (state.focus.isActive) {
    effects.addAll(
      focusAutoFinishEffects(state.focus, event.endedAtUtc, monotonicNow),
    );
  }

  final next = state
      .withSection(state.currentIndex, state.currentSection.folded(monotonicNow))
      .copyWith(
        status: SessionStatus.finished,
        focus: const FocusState.idle(),
        autoAdvancePending: false,
      );

  return SessionTransition(next, effects);
}

SessionTransition _tick(SessionState state, Duration monotonicNow) {
  if (state.status != SessionStatus.running &&
      state.status != SessionStatus.awaitingAdvance) {
    return SessionTransition(state);
  }

  final focus = focusReduce(state.focus, const Tick(), monotonicNow);
  var next = state.copyWith(focus: focus.next);
  final effects = <SessionEffect>[...focus.effects];

  final section = state.currentSection;
  final reached = section.hasReachedTargetAt(monotonicNow);

  if (!reached || section.targetCueEmitted) {
    return SessionTransition(next, effects);
  }

  next = next.withSection(state.currentIndex, section.withTargetCueEmitted());
  effects.add(const PlayCue(PracticeCue.sectionTargetReached));

  if (next.completionMode == SectionCompletionMode.manual) {
    return SessionTransition(
      next.copyWith(status: SessionStatus.awaitingAdvance),
      effects,
    );
  }

  // Auto-advance must never interrupt a running attempt.
  if (next.focus.isActive) {
    return SessionTransition(
      next.copyWith(
        status: SessionStatus.awaitingAdvance,
        autoAdvancePending: true,
      ),
      effects,
    );
  }

  // No attempt is running, so nothing needs auto-finishing and the instant is
  // never used.
  final advanced = _navigate(
    next,
    monotonicNow,
    forward: true,
    atUtc: next.startedAtUtc ?? DateTime.utc(1970),
  );
  return SessionTransition(advanced.next, [...effects, ...advanced.effects]);
}

SessionTransition _finishFocus(
  SessionState state,
  FinishFocus event,
  Duration monotonicNow,
) {
  final focus = focusReduce(state.focus, event, monotonicNow);
  var next = state.copyWith(focus: focus.next);
  final effects = <SessionEffect>[...focus.effects];

  if (!state.autoAdvancePending) return SessionTransition(next, effects);

  // The deferred advance happens now that the attempt is complete.
  next = next.copyWith(autoAdvancePending: false);
  final advanced = _navigate(
    next,
    monotonicNow,
    forward: true,
    atUtc: event.endedAtUtc,
  );
  return SessionTransition(advanced.next, [...effects, ...advanced.effects]);
}

SessionTransition _delegateToFocus(
  SessionState state,
  SessionEvent event,
  Duration monotonicNow,
) {
  final focus = focusReduce(state.focus, event, monotonicNow);
  return SessionTransition(state.copyWith(focus: focus.next), focus.effects);
}
```

- [ ] **Step 5: Export from the barrel**

Append to `packages/practice_core/lib/practice_core.dart`:

```dart
export 'src/session/session_reducer.dart';
export 'src/session/session_state.dart';
```

- [ ] **Step 6: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/session_reducer_test.dart
```

Expected: `All tests passed!` (18 tests)

If `_navigate` fails the auto-finish tests because `DateTime.now()` appears in it, that is a genuine purity violation — see Task 11 Step 1, which fixes it.

- [ ] **Step 7: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): compose section and focus machines into the session reducer"
```

---

## Task 11: Full lifecycle test and stage verification

**Files:**
- Test: `packages/practice_core/test/session/session_lifecycle_test.dart`

- [ ] **Step 1: Write the full-lifecycle test**

Create `packages/practice_core/test/session/session_lifecycle_test.dart`:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

final _start = DateTime.utc(2026, 7, 27, 20);

SessionState _seventyFiveMinuteSession() => SessionState.notStarted(
      templateId: 'tpl-1',
      templateName: 'Normal Practice',
      sections: [
        SectionProgress.notStarted(
          sectionTemplateId: 'sec-1',
          name: 'Warm-up',
          plannedDuration: const Duration(minutes: 10),
          position: 0,
        ),
        SectionProgress.notStarted(
          sectionTemplateId: 'sec-2',
          name: 'Technique',
          plannedDuration: const Duration(minutes: 30),
          position: 1,
        ),
        SectionProgress.notStarted(
          sectionTemplateId: 'sec-3',
          name: 'Improvisation',
          plannedDuration: const Duration(minutes: 35),
          position: 2,
        ),
      ],
    );

void main() {
  test('a realistic 75-minute session runs end to end in milliseconds', () {
    var state = _seventyFiveMinuteSession();
    final recorded = <CompletedAttempt>[];
    final cues = <PracticeCue>[];

    void dispatch(SessionEvent event, Duration at) {
      final transition = reduce(state, event, at);
      state = transition.next;
      for (final effect in transition.effects) {
        if (effect is RecordAttempt) recorded.add(effect.attempt);
        if (effect is PlayCue) cues.add(effect.cue);
      }
    }

    expect(state.plannedDuration, const Duration(minutes: 75));

    // Warm-up: simple mode, no exercises at all.
    dispatch(StartSession(startedAtUtc: _start), Duration.zero);
    dispatch(const Tick(), const Duration(minutes: 10));
    expect(state.status, SessionStatus.awaitingAdvance);
    expect(cues, [PracticeCue.sectionTargetReached]);

    dispatch(
      AdvanceSection(atUtc: _start.add(const Duration(minutes: 11))),
      const Duration(minutes: 11),
    );
    expect(state.currentSection.name, 'Technique');

    // Technique: two focused attempts on the same exercise.
    dispatch(
      const SelectExercise(
        slotId: 'slot-1',
        exerciseId: 'ex-1',
        exerciseName: 'Alternate Picking',
        stagedBpm: 120,
        targetDuration: Duration(minutes: 10),
      ),
      const Duration(minutes: 11),
    );
    expect(recorded, isEmpty, reason: 'selection records nothing');

    dispatch(
      StartFocus(startedAtUtc: _start.add(const Duration(minutes: 11))),
      const Duration(minutes: 11),
    );
    dispatch(const Tick(), const Duration(minutes: 21));
    expect(cues, contains(PracticeCue.exerciseTargetReached));
    expect(state.focus.status, FocusStatus.running,
        reason: 'the target cues but never stops the attempt');

    // Overrun by two minutes, then finish deliberately.
    dispatch(
      FinishFocus(endedAtUtc: _start.add(const Duration(minutes: 23))),
      const Duration(minutes: 23),
    );
    expect(recorded, hasLength(1));
    expect(recorded.single.activeDuration, const Duration(minutes: 12));
    expect(recorded.single.overrunAgainstTarget, const Duration(minutes: 2));
    expect(state.focus.status, FocusStatus.selected,
        reason: 'the exercise stays selected');

    // A second attempt on the same exercise starts fresh at 00:00.
    dispatch(
      StartFocus(startedAtUtc: _start.add(const Duration(minutes: 23))),
      const Duration(minutes: 23),
    );
    dispatch(
      FinishFocus(endedAtUtc: _start.add(const Duration(minutes: 28))),
      const Duration(minutes: 28),
    );
    expect(recorded, hasLength(2));
    expect(recorded.last.activeDuration, const Duration(minutes: 5),
        reason: 'a new attempt, not a resumed one');

    // A ten-minute pause in the middle of the section.
    dispatch(const PauseSession(), const Duration(minutes: 28));
    dispatch(const ResumeSession(), const Duration(minutes: 38));

    // Technique entered at 11 with 10 minutes paused, so its 30-minute target
    // is reached at monotonic 51, not 41. Paused time never counts.
    dispatch(const Tick(), const Duration(minutes: 45));
    expect(state.status, SessionStatus.running,
        reason: 'active is 24 minutes here, still short of 30');

    dispatch(const Tick(), const Duration(minutes: 51));
    expect(state.status, SessionStatus.awaitingAdvance);

    dispatch(
      AdvanceSection(atUtc: _start.add(const Duration(minutes: 52))),
      const Duration(minutes: 52),
    );
    expect(state.currentSection.name, 'Improvisation');
    expect(state.focus.status, FocusStatus.idle,
        reason: 'focus is scoped to a section');

    dispatch(
      EndSession(endedAtUtc: _start.add(const Duration(minutes: 80))),
      const Duration(minutes: 80),
    );

    expect(state.status, SessionStatus.finished);
    expect(recorded, hasLength(2));

    // Technique: entered at 11, left at 52, of which 10 were paused.
    final technique = state.sections[1];
    expect(technique.accumulatedActive, const Duration(minutes: 31));
    expect(technique.overrunAt(const Duration(minutes: 52)),
        const Duration(minutes: 1));

    // Improvisation: entered at 52, ended at 80, never reached its 35-minute
    // target, so it never cued.
    expect(state.sections[2].accumulatedActive, const Duration(minutes: 28));
    expect(
      cues.where((c) => c == PracticeCue.sectionTargetReached).length,
      2,
      reason: 'warm-up and technique cued; improvisation did not',
    );
  });
}
```

- [ ] **Step 2: Run the lifecycle test**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test test/session/session_lifecycle_test.dart
```

Expected: `All tests passed!` (1 test). If any assertion about accumulated durations fails, the test's arithmetic is the specification — fix the reducer, not the expectation, unless the expectation is provably wrong.

- [ ] **Step 3: Run the whole stage**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test
```

Expected: all tests pass, total run under two seconds. No test sleeps.

- [ ] **Step 4: Verify the architecture is still clean**

```bash
cd /c/Users/Hossam/guitar_practice && dart analyze && dart run tools/arch_check/bin/arch_check.dart
```

Expected: `No issues found!` and `arch_check: 5 packages checked, no violations.`

- [ ] **Step 5: Confirm the package is still pure**

```bash
cd /c/Users/Hossam/guitar_practice && grep -rn "flutter\|dart:io\|dart:ui" packages/practice_core/lib/ || echo "practice_core is pure"
```

Expected: `practice_core is pure`.

- [ ] **Step 6: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "test(core): add the full session lifecycle test"
```

---

## Stage 1 exit criteria

- [ ] Content, history, and user-authored tiers all modelled, with history carrying no lifecycle metadata and user-authored entities carrying it
- [ ] `resolveExerciseConfig` implements slot → exercise → null, resolves progression as a whole object, and treats a resolved policy as authoritative for tempo
- [ ] `evaluateProgression` implements the clean-streak rules including unrated halting the walk, tempo change resetting the streak, and the target ceiling
- [ ] Sections accumulate across revisits; the section cue fires once per run
- [ ] Attempts never accumulate; every Start Focus begins at 00:00; Finish Focus returns to `selected`
- [ ] Selection emits **zero** effects
- [ ] Auto-advance defers while an attempt runs and never interrupts it
- [ ] Manual navigation auto-finishes a running attempt rather than blocking
- [ ] No `DateTime.now()`, no clock call, and no id generation anywhere in the reducers
- [ ] `dart analyze` clean, `arch_check` clean, `practice_core` free of Flutter and `dart:io`
- [ ] Whole suite runs in under two seconds with no `sleep`
- [ ] Working tree clean, each task committed separately

**Do not begin Stage 2 until these are demonstrated and approved.**

## Deliberately deferred

| Item | Stage | Reason |
|---|---|---|
| Repository interfaces | S3 | Shaped by a real drift implementation rather than written speculatively |
| Android `MonotonicClock` implementation | S7 runtime | Needs a platform channel; the contract and fake are enough for S1 |
| `PracticeDeadlineScheduler` implementation | S10 | The reducers already emit the effects, so nothing waits on it |
| Audio contracts | S5 | `practice_core` must never depend on `practice_audio_api` |
| Key sequencing, goals layer | Future | Method §15 — recorded, not scoped |
