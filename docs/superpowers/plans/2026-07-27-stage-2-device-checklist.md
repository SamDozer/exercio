# Stage 2 — S20 FE Device Test Checklist

**Reference hardware:** Samsung Galaxy S20 FE 5G · `SM-G781B` · **Snapdragon
variant** · Android 13 / API 33 · arm64. This exact device is the project's
reference Android hardware, and these measurements validate against it first.

**Status: NOT YET PERFORMED.** Nothing below may be claimed as passing until it
has been measured on that device.

The APK must be installed **manually by the project owner**. No automatic
deployment has been performed or will be.

---

## Before you start

1. Install the APK manually (path in the Stage 2 report).
2. Grant the notification permission when prompted — or deliberately **deny** it
   once, to confirm the metronome still starts. Denial must not block audio.
3. Set the device volume to a normal practising level.
4. Have the guitar to hand for the distinguishability tests.

The harness shows live diagnostics at the top of the screen: drift, drift per
minute, underruns, beat count, sample rate, and buffer size. Most measurements
are read straight off that panel.

---

## 1. Timing stability — 120 BPM for 10 minutes

- [ ] Set BPM to **120**, beats per bar **4**, press **START**
- [ ] Leave it running for **10 minutes** without touching the device
- [ ] Record **Drift** and **Drift / min** at the end

| Reading | Value |
|---|---|
| Drift after 10 min | ______ ms |
| Drift / min | ______ ms |
| Beat count | ______ (expect ~1200) |

**Interpretation.** Drift measures divergence from the ideal beat grid using
`elapsedRealtimeNanos`. A constant output latency cancels out, so this is a rate
of divergence rather than absolute latency.

- Under ~10 ms total over 10 minutes: excellent, inaudible.
- 10–50 ms: acceptable for practice; note it and move on.
- Over ~100 ms, or growing steadily: **investigate before S5.**

Optionally cross-check against an external reference (a second metronome, or a
stopwatch started on beat 1 and read at beat 1201).

## 2. Underruns

- [ ] Read **Underruns** after the 10-minute run

| Reading | Value |
|---|---|
| Underrun count | ______ |

Zero is the expectation. Any non-zero count means the buffer is too small for
this device and the buffer multiplier needs raising before S5.

- [ ] Repeat briefly with other apps open / device under load, and note whether
      underruns appear

## 3. Accented beats

- [ ] With the metronome running, set beats per bar to **4** — confirm a
      brighter, louder click on beat 1 of every bar
- [ ] Switch to **3** — confirm the accent moves to every third beat
- [ ] Switch to **1** — confirm **no** accent at all
- [ ] Confirm the accent pattern stays correct over a few minutes, not just
      immediately after the change

## 4. BPM changes while playing

Use the preset buttons (60 / 90 / 120 / 160 / 200) and the slider.

- [ ] No audible **gap** at the moment of change
- [ ] No **double-trigger** (two beats close together)
- [ ] No **old tempo continuing** underneath the new one
- [ ] Tempo settles immediately rather than drifting into place
- [ ] Drag the slider rapidly across a wide range — confirm it survives many
      changes in quick succession

## 5. Cues over an active metronome

- [ ] With the metronome running, press **EXERCISE TARGET CUE**
  - [ ] plays without interrupting or glitching the metronome
  - [ ] no dropped beat around it
- [ ] With the metronome running, press **SECTION TARGET CUE**
  - [ ] same checks
- [ ] Trigger both cues in rapid succession — confirm no distortion or clipping

## 6. Distinguishability — **with the guitar actually playing**

This is subjective and the most important test in the list. Play normally at a
realistic volume.

- [ ] Exercise cue is clearly distinguishable from the **regular beat**
- [ ] Exercise cue is clearly distinguishable from the **accented beat**
- [ ] Section cue is clearly distinguishable from **both** beats
- [ ] The two cues are clearly distinguishable **from each other**
- [ ] Each cue is noticeable without being startling

Note anything that gets masked. These are throwaway spike sounds — the point is
to learn what *characteristics* survive a guitar, so the theme audio profile in
S4/S5 can be designed on evidence rather than guesswork.

## 7. Screen lock

- [ ] Start the metronome, lock the screen
- [ ] Audio continues uninterrupted for at least **2 minutes**
- [ ] Unlock — confirm drift and underruns are still sane
- [ ] With the screen locked, confirm the notification appears with a working
      **Stop** action

## 8. Backgrounding

- [ ] Start the metronome, press Home
- [ ] Audio continues uninterrupted for at least **2 minutes**
- [ ] Open another app (browser, camera) — audio still continues
- [ ] Return to the harness — diagnostics still updating

## 9. Task-swipe

- [ ] Start the metronome, open Recents, swipe the app away
- [ ] Record what happens:

| Observation | Result |
|---|---|
| Audio stops | ______ |
| Notification clears | ______ |
| Any crash / ANR | ______ |

The spike deliberately stops audio on task removal. Confirm that is what
actually happens, and decide in S5 whether it is the behaviour we want.

## 10. Start latency

- [ ] Press **START** and note **Start latency** in the panel

| Reading | Value |
|---|---|
| Start latency | ______ ms |

This is polled at 500 ms, so it is an upper bound rather than a precise figure.
It is enough to catch a *bad* result. Also judge subjectively: does START feel
immediate?

## 11. Stop behaviour

- [ ] Press **STOP** — audio ceases immediately
- [ ] **No audio tail** — no trailing click or fragment after the press
- [ ] Notification disappears
- [ ] Press **START** again — restarts cleanly, beat count resets
- [ ] Start/stop rapidly ten times — no crash, no stuck audio, no leaked service

## 12. Notification permission denied

- [ ] Deny the notification permission (Settings → Apps → audio_spike →
      Notifications → off)
- [ ] Press **START**
- [ ] **Audio must still play.** The service must not be gated on the
      notification permission

---

## Verdict

| Criterion | Pass / Fail | Notes |
|---|---|---|
| Timing stability | | |
| Underruns | | |
| Accented beats | | |
| BPM changes | | |
| Cue over metronome | | |
| Cue distinguishability | | |
| Screen lock | | |
| Backgrounding | | |
| Task-swipe defined | | |
| Start latency | | |
| Clean stop, no tail | | |
| Works without notification permission | | |

**Go / no-go on AudioTrack:** ______

If any criterion fails, only the implementation behind `practice_audio_api`
changes. Nothing in `practice_core`, the reducers, or the persistence design is
affected.
