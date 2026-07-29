# Stage 4.1 — Audio Semantics and Android Readiness (FROZEN)

**Date:** 2026-07-29
**Status:** Frozen. Stage 5 implements against this document.

---

## 1. Semantic meaning of the four audio roles

### `regularBeat`

A normal metronome beat — any beat the accent pattern does not mark.

### `accentedBeat`

A beat the **supplied accent pattern** marks as accented.

**"Every fourth beat" must never be hard-coded into the audio engine.** Accent
placement is a property of the metronome specification, not of the engine. The
engine is handed a pattern and plays it.

```
4/4 :  [accent, regular, regular, regular]
5/8 :  [accent, regular, accent, regular, regular]
```

Both must work without any engine change. An engine that computed
`beatIndex % 4 == 0` would silently make the second pattern impossible.

### `exerciseTargetCue`

> **Correction to the Stage 4.1 brief.** The brief states that "exercises are
> NOT individually timed" and proposes that this cue mean *target BPM reached*.
> That premise does not match the frozen architecture, and the brief itself
> instructs preserving an existing accepted meaning rather than silently
> changing it. The existing meaning is preserved and stated here.

**Exercises DO have an optional focus timer.** Method v6 §3.1 defines
`ExerciseSlot.focusTargetDuration?`, and §5 defines the exercise focus state
machine that runs an attempt against it. Stage 1 implements this: `focusReduce`
emits `PracticeCue.exerciseTargetReached` when `attemptActive >= targetDuration`.

**Frozen meaning:** the optional focus target duration of the current exercise
attempt has been reached.

Behaviour, unchanged from Method v6 §5:

- cue fires **once per attempt**, guarded by `targetCueEmitted`
- the attempt **does not stop**; it continues into overrun
- no exercise is switched, no section is advanced
- the user ends the attempt by pressing Finish Focus

An exercise with no `focusTargetDuration` never fires this cue.

**On the BPM-target idea.** Firing a cue when a progression reaches its target
BPM is a reasonable *additional* trigger, and `ProgressionState.atTarget`
already computes the condition. It is **not** adopted here: nothing in the
domain currently emits a cue for it, adding one is new scope, and overloading a
single cue with two unrelated meanings would make it ambiguous to the listener.
If it is wanted, it should become a fifth semantic role rather than a second
meaning for this one.

### `sectionTargetCue`

The active section has reached its planned duration.

Behaviour, unchanged from Method v6 §4:

- cue fires **once per section for the lifetime of the run**
- the section continues into overrun
- **no auto-advance** under the default `SectionCompletionMode.manual`
- the user advances by pressing Next
- under `autoAdvance`, the advance is deferred while an attempt is running and
  never interrupts it

---

## 2. Cue and metronome overlap policy

**When a cue plays, the metronome does not falter.**

```
sample-scheduled beat stream   ─┐
                                ├─► mixed output
independent semantic cue       ─┘
```

Required Stage 5 behaviour:

- a cue **must not** stop, restart, resynchronise, flush, or phase-shift the
  metronome
- the beat schedule stays defined by the sample clock across the cue
- a cue is mixed into the same output rather than opening a competing stream
- a cue landing on the same buffer as a beat produces both, not one

**The metronome clock is authoritative for beat scheduling. The session timer
and the audio clock remain independent systems**, and neither drives the other.
A section reaching zero is a session-timer event; the metronome neither knows
nor cares.

The Stage 2 spike already demonstrates the mixing approach — cues are additively
mixed into the metronome's own buffer with clipping — but that behaviour is
**unverified on hardware** (see §4).

---

## 3. `SoundSource` wire contract

`SoundSource` carries semantic configuration only. It deliberately contains no
PCM format, sample rate, buffer size, channel count, thread priority,
`AudioAttributes`, or foreground-service concern; those belong to the
implementation layer that consumes it.

### Wire representation

`toWire()` emits only types Flutter's `StandardMessageCodec` transmits
natively — `String`, `int`, `double`, `bool`, `List`, `Map`. The `type` key is
the discriminator the Kotlin side switches on.

```jsonc
// SynthSound
{
  "type": "synth",
  "frequencyHz": 660.0,
  "durationMs": 90,
  "secondFrequencyHz": 990.0,   // null when single-part
  "gapMs": 40,
  "gain": 0.75,
  "decay": 12.0,
  "character": "metallic"       // SynthCharacter.name
}

// AssetSound
{
  "type": "asset",
  "assetPath": "assets/themes/studio_dark/audio/click.wav"
}
```

The whole profile is transmitted as `{ cueId.name: <wire> }`.

`SoundSource.fromWire` returns **null** rather than throwing for anything
unrecognised, malformed, or invalid — a bad payload degrades to the fallback
sound instead of crashing playback. An unknown `character` decodes to
`percussive`.

### Validity

| Source | Invalid when |
|---|---|
| `SynthSound` | frequency ≤ 0 or ≥ 20000; duration ≤ 0; gain ≤ 0; negative gap; a second frequency outside the audible range |
| `AssetSound` | empty or whitespace path |

---

## 4. Audio fallback policy

**A malformed or missing sound must never make the metronome unusable.**

Fallback is applied **per semantic role, independently**, using Studio Dark's
equivalent role:

```
Memento Chrome regularBeat invalid
  → Studio Dark regularBeat
  → Memento Chrome keeps its own accent, exercise cue and section cue
  → the visual theme is untouched
```

Studio Dark is the source because it is the safe default theme: neutral,
functional sounds that suit any context. `AudioResolver.resolveAll` always
returns four valid sounds and never throws.

---

## 5. Android readiness record

### SDK levels

Resolved from the Flutter SDK defaults the project inherits
(`flutter.compileSdkVersion` and friends, Flutter 3.44.8):

| | |
|---|---|
| `minSdk` | **24** (Android 7.0) |
| `targetSdk` | **36** |
| `compileSdk` | **36** |

The reference device runs Android 13 / API 33, comfortably inside that range.

`AudioTrack.underrunCount` requires API 24, which the minimum already satisfies.

### Expected Stage 5 foreground-service contract

Background and screen-lock metronome operation requires a foreground service.
The Stage 2 spike already exercises this shape; Stage 5 productionises it.

**Manifest**

```xml
<uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>
<uses-permission android:name="android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>

<service
    android:name=".MetronomeService"
    android:exported="false"
    android:foregroundServiceType="mediaPlayback"/>
```

**Requirements**

- `FOREGROUND_SERVICE` — always required.
- `FOREGROUND_SERVICE_MEDIA_PLAYBACK` — required from API 34 when declaring the
  `mediaPlayback` type. Declared unconditionally; harmless below 34.
- `foregroundServiceType="mediaPlayback"` — settled in Method §11a for
  user-initiated background audio.
- **`POST_NOTIFICATIONS` does NOT gate the service.** From API 33 the runtime
  permission controls only whether the notification is *visible*. The service
  still starts and audio still plays when it is denied, and the app must never
  block metronome start on it.
- A notification channel is required from API 26. The service must post its
  notification promptly after `startForeground`.
- From API 31, a foreground service cannot generally be started from the
  background; the metronome is always user-initiated, so this is satisfied.
- **`WAKE_LOCK` is not declared.** Active audio playback keeps the audio path
  alive without it. It is added only if the Stage 5 implementation demonstrates
  a concrete need — speculative permissions are not requested.

**No Android configuration was changed in Stage 4.1.** Nothing required it.

---

## 6. AudioTrack verdict

**INCONCLUSIVE.**

The Stage 2 spike is fully implemented and builds, but **no measurement was
ever taken on the reference device**. Every field in
`docs/superpowers/plans/2026-07-27-stage-2-device-checklist.md` remains blank,
and the go/no-go line is unfilled. The APK was deliberately never installed,
per the device policy in Method §11a.

| Criterion | Evidence |
|---|---|
| Timing stability / drift | **None.** Harness computes it live; never read |
| Underruns | **None.** `AudioTrack.underrunCount` surfaced; never read |
| BPM changes | **None measured.** Implemented as next-beat-boundary application |
| Start / stop, audio tail | **None measured.** Implemented as pause→flush→stop |
| Screen lock | **None measured.** Foreground service implemented |
| Backgrounding | **None measured.** Foreground service implemented |
| Accented beats | **None measured.** Implemented, but currently derives the accent from `beatsSinceStart % beatsPerBar` — which §1 forbids for production |
| Cue over metronome | **None measured.** Implemented as additive mixing into the shared buffer |

### Consequence for Stage 5

**Stage 5 must not assume AudioTrack is the production engine.** The
architecture proposed it; nothing has yet validated it. Two paths are open:

1. Install the Stage 2 APK manually, work through the checklist, record the
   results, and convert this verdict to PASS or FAIL.
2. Proceed with Stage 5 on the explicit understanding that the engine may have
   to change — which is survivable, because `practice_audio_api` isolates it,
   but wasteful if it fails.

The first is strongly preferable: the spike exists precisely so a negative
result costs nothing.

### Defect already identified for Stage 5

The spike's accent logic uses `beatsSinceStart % beatsPerBar`. That is fine for
a spike but **violates §1**: production must take an accent *pattern*, so that
`[accent, regular, accent, regular, regular]` works without an engine change.
Stage 5 must implement pattern-driven accents rather than porting this.
