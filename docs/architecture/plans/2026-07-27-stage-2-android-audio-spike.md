# Stage 2 — Android Audio Spike — Plan

**Status:** Executed on branch `spike/s2-android-audio`. Part A (implementation and build) is complete; Part B (device measurement) requires manual installation by the project owner.

**Goal:** Prove or disprove `AudioTrack` sample-scheduling as the engine behind `practice_audio_api`, before any of it is productionised in S5.

**Isolation:** The spike lives in `spikes/audio_spike`, an independent Flutter app. It does not import `practice_core`, does not touch the Stage 1 reducers, and adds no dependency to any production package. `tools/arch_check` scans only `apps/` and `packages/`, so the spike is outside its remit by construction. CI does not run it.

**Throwaway:** the sounds, the UI, and the wiring are all disposable. Only the *findings* carry into S5.

## Reference hardware

| | |
|---|---|
| Device | Samsung Galaxy S20 FE 5G |
| Model | `SM-G781B` |
| SoC variant | **Snapdragon** |
| OS | Android 13 / API 33 |
| ABI | arm64 |

Stated by the project owner. **This exact device is the project's reference
Android hardware**, and Stage 2 acceptance is validated against it first.

The Snapdragon/Exynos question is therefore **settled, not an open risk**: the
reference unit is Snapdragon. Exynos variants and other Android devices may
behave differently, but that is future compatibility work rather than an MVP
blocker.

---

## A. Implementation

| Capability | How |
|---|---|
| Start / stop metronome | MethodChannel → `AudioEngine.start/stop` |
| Set BPM | `AudioEngine.setBpm`, applied at the next buffer boundary |
| Regular beat | Short percussive click |
| Accented beat | Higher, louder click on beat 1 of the bar |
| Exercise cue | Rising two-tone, ~180 ms |
| Section cue | Low double-tone, ~360 ms |
| Cue over metronome | Cues are mixed into the same output buffer, not a second stream |
| Underrun visibility | `AudioTrack.underrunCount`, polled into the UI |
| Timing diagnostics | Per-beat `SystemClock.elapsedRealtimeNanos()`, drift computed against the ideal grid |
| Background / lock | Foreground service, `mediaPlayback` type |

### Timing approach

The writer thread owns a frame counter. Beats are placed at exact sample offsets:

```
framesPerBeat = sampleRate * 60 / bpm
```

Each buffer is filled with silence, then any beat or cue whose frame offset falls inside that buffer is mixed in. Tempo is therefore defined by the sample clock rather than by any Dart or UI timer. This removes scheduling jitter from the path; it does **not** by itself guarantee accuracy, which is what Part B measures.

### Drift measurement without external equipment

At every beat the engine records `elapsedRealtimeNanos()` and the beat index, then reports:

```
drift = (actualElapsedSinceFirstBeat) - (beatIndex * 60_000 / bpm)
```

A constant output latency offsets the first reading but cancels out of the drift figure, since drift is a *rate* of divergence. The UI shows live drift in milliseconds, so the 10-minute test needs only a phone and a stopwatch.

### Spike sound design — temporary, not final

Distinguishability while a guitar is playing comes primarily from **duration and contour**, not pitch alone: a guitar's spectrum masks single mid-range tones easily, but a short percussive tick and a 180 ms rising melodic figure remain separable.

| Sound | Character | Approx. |
|---|---|---|
| Regular beat | Short percussive click | 1000 Hz, 18 ms, fast decay |
| Accented beat | Brighter, louder click | 1600 Hz, 22 ms |
| Exercise cue | Rising two-tone | 660 → 990 Hz, 180 ms |
| Section cue | Low double-tone | 440 Hz ×2, 360 ms |

**These are spike sounds.** The theme `AudioProfile` supplies the real ones in S4/S5.

---

## B. Device validation — NOT YET PERFORMED

Requires manual installation on the Samsung Galaxy S20 FE by the project owner. Nothing in this stage may be claimed as passing until then. The checklist is in the Stage 2 report.

---

## Decisions taken without interruption

| Decision | Choice | Rationale |
|---|---|---|
| Engine ownership | Kotlin `object` singleton, held alive by the foreground service | A spike does not need a bound-service IPC surface |
| Sample rate | Queried from `AudioManager`, fallback 48000 | Matches the device's native rate, avoiding resampling |
| Channels | Mono | A metronome has no stereo content |
| Buffer size | `getMinBufferSize` × 2 | Headroom against underruns without adding audible latency |
| BPM change timing | Applied at the next buffer boundary, preserving the current beat phase | Avoids both a gap and a double-trigger |
| Cue scheduling | Mixed into the next buffer, additively | Proves cue-over-metronome in one output path |
| Service type | `mediaPlayback` | Per Method §11a, already settled |
