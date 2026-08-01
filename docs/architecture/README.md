# Architecture

Design documents, kept because they explain *why* the code looks the way it
does. They are historical: where a document and the code disagree, the code is
right.

## Specifications

- [Guitar practice design](specs/2026-07-27-guitar-practice-design.md) — the
  founding document. Domain model, layering, the derived-never-stored rule, and
  the principle everything else follows from: practice content is data,
  application capabilities are features.
- [Audio contract](specs/2026-07-29-stage-4-1-audio-contract.md) — the boundary
  between Dart intent and Kotlin timing.

## Plans

`plans/` holds the staged implementation plans, Stage 0 through Stage 3. They
stop there because later stages were specified directly in the working session
rather than written up first. They are kept as a record of how the foundations
were laid, not as instructions to follow.

## The shape, briefly

    apps/guitar_practice_app         Flutter. Screens, controllers, themes.
    packages/practice_core           Pure Dart. Models and pure reducers.
    packages/practice_data           Pure Dart. drift schema and repositories.
    packages/practice_audio_api      Pure Dart. Audio contracts.
    packages/practice_audio_android  Kotlin. The audio engine.

Dependencies point one way only, and `tools/arch_check` fails the build if they
stop doing so.

Three rules do most of the work:

**`practice_core` depends on nothing.** No Flutter, no database, no platform,
no theme. Session logic is pure functions of `(state, event, monotonicNow)`, so
it is testable without a device and without a clock.

**Derive rather than store.** Session totals, streaks, current tempo and the
progress graph are computed from history every time. That is the only way
correcting an old rating can correct the graph — and it must.

**Monotonic time for elapsed, wall time for dates.** A practice timer that
believes the wall clock breaks when a timezone changes or a user edits the
date.
