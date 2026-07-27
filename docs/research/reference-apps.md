# Reference Application Analysis

**Date:** 2026-07-27
**Status:** Reviewed and dispositioned. One finding adopted into the domain
model (an optional tuning label, Method §3.1); two recorded as future
capabilities (Method §15). No production code has been written as a result of
this research, and no stage plan has been changed.

Two existing guitar-practice products were studied as products, not as
implementations to copy. Our Flutter architecture, offline-first model,
section/focus reducers, progression model, audio boundary, and package
boundaries remain authoritative. Nothing here changes them unless a specific
finding is reviewed and approved.

Neither project is forked, vendored, or depended upon.

---

## Licence status — verified independently

| Project | Licence | Verified via | Consequence |
|---|---|---|---|
| `slshults/gpra-web` | **MIT** (`spdx_id: "MIT"`) | GitHub API `/repos/slshults/gpra-web` | May inspect; may influence design. Substantial code must not be copied merely because the licence allows it. |
| `optilude/guitar-practice` | **None** (`license: null`) | GitHub API `/repos/optilude/guitar-practice` | No licence means **all rights reserved by default**. Design and workflow inspiration only. |

Both confirm the licence positions stated when this research was commissioned.

> **Additional restriction discovered, not previously noted.**
> `optilude/guitar-practice` sources its lesson library from **Hub Guitar**, a
> third party. That content therefore carries its own separate rights, held by
> someone who is not the repository author. Even if the repository were later
> licensed, the lesson content would remain independently encumbered. No lesson
> content, curriculum text, category taxonomy, or derived dataset may be reused
> from that project under any circumstances.

---

# 1. `slshults/gpra-web` — Guitar Practice Routine Assistant

*Steven Shults · MIT · Flask + React + PostgreSQL · actively maintained*

A hosted web app for beginner and intermediate guitarists covering routine
management, chord charts, and progress tracking.

## 1.1 Useful product concepts

- **Items are a reusable library; routines reference them.** A `routine_items`
  junction table carries `routine_id`, `item_id`, and `order`. This is
  structurally the same decision as our shared `Exercise` library referenced by
  ordered `ExerciseSlot` records — independent corroboration of decision D3.
- **Break reminders are ordinary items.** Rather than a special "break" feature,
  a break is just an item with a duration. This is a clean demonstration of our
  own core principle: because practice content is data, a break needs no code.
- **Per-item customisable durations** driving a practice timer.
- **A `tuning` field on items.** Small, cheap, genuinely useful — "this one is in
  Drop D" is exactly the sort of thing you forget mid-session.
- **An explicit "active routine" concept**, so the app knows what is currently in
  progress rather than inferring it.

## 1.2 UX ideas worth considering

- Drag-and-drop reordering of routine items — matches our R3 "reorder sections"
  requirement and confirms direct manipulation is the expected interaction.
- Visual progress indicators showing completion status across the routine, giving
  an at-a-glance sense of how far through you are.
- Marking items complete *during* practice rather than only afterwards.

## 1.3 Overlap with our roadmap

| Their feature | Our stage |
|---|---|
| Routine CRUD and reordering | S6 |
| Per-item durations | S6 (`focusTargetDuration`) |
| Timed practice session | S7 |
| Completion indicators | S7 |

## 1.4 Explicitly NOT appropriate for our MVP

- **AI auto-generation of chord charts from PDFs, images, or YouTube URLs.**
  Directly excluded by our "Won't Build Yet" list (AI-generated exercises), and
  it requires network access, breaking offline-first.
- **The chord chart editor and the 12,700-pattern chord library.** A large
  content database, explicitly excluded.
- **Client/server architecture with PostgreSQL.** We are offline-first with no
  account and no server.
- **Duration stored as a string.** See below — an anti-pattern, not a feature.

## 1.5 Architectural observations

### Evidence inspected

| Artefact | Inspected |
|---|---|
| `GET /repos/slshults/gpra-web` (licence, language, activity) | ✅ |
| `README.md` via the rendered repository page | ✅ |
| Repository root directory listing | ✅ |
| `schema.sql` at the repository root | ✅ |
| `alembic/`, `migrations/` (migration histories) | ❌ not inspected |
| `app/` (Flask application, SQLAlchemy models) | ❌ not inspected |

### Finding: no session-history model was found

**Scoped to the evidence above, not a categorical claim about the product.**

In the inspected `schema.sql`, item completion is a `completed` boolean column on
`routine_items` — that is, on the *template* join row rather than on any record
of a practice occurrence. No session, run, or history table appears in that file.

Because the migration histories under `alembic/` and `migrations/` and the
SQLAlchemy models under `app/` were **not** inspected, it remains possible that
session history is modelled somewhere not examined here, or has been added since.
The accurate statement is therefore: *no session-history model was found in the
inspected schema*, not that none exists.

Taken at that strength, the observation is still useful. Storing completion on
the template is exactly the coupling our Method §3.2 avoids: if completion lives
on the template, then either practising mutates the template or the completion
must be reset before the next session, and in both cases the schema as inspected
retains no record that the session happened.

That is the failure mode the template/run split is designed to prevent, and
seeing the alternative shape in a real, actively maintained product is reasonable
supporting evidence that the split earns its cost — alongside the stronger
positive evidence from optilude in §2.5.

Two smaller observations:

- `duration` is stored as a **string**, not parsed numerically — which makes
  summing planned time, or charting time-per-section, a parsing problem. We use
  typed `Duration` throughout.
- A single global `active_routine` table implies one session at a time, globally
  — reasonable for a single-user hosted app, but state we hold in the reducer
  rather than the database.

## 1.6 Licence and reuse restrictions

MIT. Inspection and design influence are permitted. Per the standing
instruction, **we will not copy substantial source code merely because the
licence permits it.** Nothing has been copied.

If any actual source is ever reused or adapted, it must: identify the exact
source file and revision, preserve the MIT copyright and licence notice, and be
recorded in `THIRD_PARTY_NOTICES.md`. Silent copying is prohibited.

## 1.7 What we will independently implement

Concepts only, written from scratch in Dart against our own architecture:

- Drag-and-drop reordering (already required by R3).
- Progress visualisation across the session (already required by R6/R7).
- Breaks as ordinary content — **no code required**, which validates the design.
- **Candidate addition:** an optional `tuning` field on `Exercise`. Small,
  optional, consistent with our nullable-field model. Flagged for review, not
  adopted.

---

# 2. `optilude/guitar-practice` — Guitar Study Tool

*optilude · no licence · Next.js + React + Prisma + PostgreSQL*

A broader "guitar study" application: a lesson library, goals and routines,
history with streaks, and an extensive suite of guitar reference tools.

## 2.1 Useful product concepts

- **Goals sit above routines.** A `Goal` owns one or more `Routine`s, so practice
  structure is organised by intent ("get fluent with CAGED") rather than only by
  schedule. We have no equivalent layer.
- **Practice modes for cycling keys.** `SectionTopic.practiceMode` takes values
  such as `chromatic_asc`, `circle_fifths_asc`, and `random`. This turns "practise
  triads" into "practise triads through the circle of fifths", which is a real
  practice technique the app can drive. The most interesting single idea found in
  either project.
- **Streak tracking** over session history.
- **Session notes**, recorded per session.
- **Sessions executed as typed, timed flashcard routines.**

## 2.2 UX ideas worth considering

- Streaks as motivation, computed from history rather than stored — our
  `practiceLocalDate` index (R11b) already makes this a query.
- Session-level notes at completion, which our post-session review (D5) covers.
- Reference material reachable *from* the practice context rather than as a
  separate destination.

## 2.3 Overlap with our roadmap

| Their feature | Our stage |
|---|---|
| Routine → ordered sections with durations | S6 |
| Timed section execution | S7 |
| Session history logging | S8 |
| Session notes | S8 (`SessionNote`) |
| Streaks | Post-MVP (R19), already queryable by design |

## 2.4 Explicitly NOT appropriate for our MVP

- **The lesson/curriculum library.** A large content database, explicitly
  excluded by "Won't Build Yet" — and licence-encumbered twice over (see above).
- **The reference tool suite** — chord finder, scale finder, key finder,
  transposer, progression analyser, fretboard and voicing visualisation. Real
  value, but an entire second product. Nothing in our MVP depends on it.
- **Accounts, authentication, and a server database.** We are offline-first with
  no accounts by requirement R2.
- **Flashcard-based execution.** A different interaction model from our
  section-timed, manually-controlled design (principle 18).

## 2.5 Architectural observations

### Evidence inspected

| Artefact | Inspected |
|---|---|
| `GET /repos/optilude/guitar-practice` (licence, language, activity) | ✅ |
| `README.md` via the rendered repository page | ✅ |
| `prisma/schema.prisma` (complete data model) | ✅ |
| Application source under the Next.js app | ❌ not inspected |

The data-model findings below rest on the complete Prisma schema, so they are
directly evidenced rather than inferred.

**Independent corroboration of our central data decision.**

Their schema separates editable templates from immutable history exactly as ours
does:

| optilude | ours |
|---|---|
| `Routine`, `Section`, `SectionTopic` (editable) | `SessionTemplate`, `SectionTemplate`, `ExerciseSlot` |
| `PracticeSession`, `SnapshotSection`, `SnapshotSectionTopic` (immutable) | `SessionRun`, `SectionRun`, `ExerciseAttempt` |
| Stores `routineTitle` / `goalTitle` on the session | Stores `templateNameSnapshot` |

They denormalise titles into the snapshot for the same reason we do: so editing
or deleting a template cannot corrupt history. Two independent designs reaching
the same structure is meaningful evidence that Method §3.2 is right.

**A concrete counter-example worth naming.**

`Section.type` is a **hard-coded enum**: `warmup`, `technique`, `muscle_memory`,
`theory`, `lessons`, `songs`, `free_practice`. Adding a section kind therefore
requires a schema migration and a code change.

This is exactly what our founding principle forbids — *practice content is data,
application capabilities are features*. A user wanting a "Sight Reading" section
cannot have one without a developer. Our `SectionTemplate.name` is free text, so
that user just types it.

Finding a real product with this constraint is useful: it shows the hard-coding
temptation is natural, not hypothetical, and worth actively resisting during S6.

**Indexing.** `PracticeSession` is indexed by user and date — the same access
pattern our `session_runs(practice_local_date)` index serves.

## 2.6 Licence and reuse restrictions

**No licence.** Under default copyright, all rights are reserved. Public
visibility on GitHub permits viewing, not reuse.

Therefore, from this project we may **not** copy: source code, assets, datasets,
lesson or curriculum content, category taxonomies, icons, artwork, or text.
High-level ideas and workflows may be studied and independently implemented,
which is the entirety of what this document does.

The Hub Guitar content restriction in the header applies in addition to this and
survives any future licensing of the repository.

## 2.7 What we will independently implement

Concepts only, written from scratch:

- Streaks, post-MVP — already a query against `practiceLocalDate`, no new
  structure needed.
- Session notes — already specified as `SessionNote`.
- **Candidate for the Could list:** key-cycling practice modes (chromatic,
  circle of fifths, random) as an optional property of an exercise slot. Genuinely
  valuable and a natural fit for our slot-level configuration, but it is new
  scope. Flagged for review, **not** adopted, and not part of the MVP.

Explicitly not implemented: goals-above-routines, flashcards, the lesson library,
and the reference tool suite.

---

# 3. Consolidated findings

## 3.1 What this research validates

1. **Template/run separation with denormalised snapshots** — directly corroborated
   by optilude's independent design (§2.5, verified against their
   `schema.prisma`). Supported more weakly by gpra-web, where the inspected
   `schema.sql` puts completion on the template join row and contains no
   session-history table (§1.5) — a finding scoped to what was inspected.
2. **A shared item library referenced by ordered slots** — gpra-web's
   `routine_items` junction is structurally our `ExerciseSlot`.
3. **Free-text section names, not an enum** — optilude's hard-coded `Section.type`
   shows the cost of the alternative.
4. **Typed durations** — gpra-web's string durations show the cost of the
   alternative.
5. **Breaks need no feature work** — content-as-data handles them.

## 3.2 Disposition of the three candidates

| Idea | Source | Decision |
|---|---|---|
| Optional tuning label | gpra-web | **ADOPTED** into Method §3.1 as `Exercise.defaultTuningLabel?` and `ExerciseSlot.tuningOverride?`. Descriptive free text only — no detection, no pitch analysis, no rules engine |
| Key/variation sequencing | optilude | **DEFERRED.** Recorded in Method §15.1 as a future capability. No field, no enum, no persistence |
| Goals layer above templates | optilude | **DEFERRED.** Recorded in Method §15.2 as a future capability. No entity, no table |

Both deferred items are explicitly outside the MVP, outside Stage 1, and outside
every stage plan.

## 3.3 What this research does not change

Beyond the single adopted tuning field, Method v6 stands unmodified. No package
boundary, reducer, progression rule, audio contract, persistence structure, or
stage ordering has been altered, and no production code has been written as a
result of this research.

---

# 4. Planned README acknowledgements

To be added to `README.md` during **S11 (open-source readiness)**, not now.
Wording to be finalised before public release.

> ## Acknowledgements
>
> This project is independently implemented. The following existing projects were
> studied as design inspiration during architecture research. Their authors are
> not contributors to this repository, and no code from either project is
> included here.
>
> - **[Guitar Practice Routine Assistant (gpra-web)](https://github.com/slshults/gpra-web)**
>   by Steven Shults — inspiration for routine management, timed practice
>   workflow, item reordering, and progress visualisation.
> - **[Guitar Practice](https://github.com/optilude/guitar-practice)** by optilude
>   — inspiration for practice organisation, progression and history concepts,
>   and guitar reference tooling.

Neither author is described as a contributor. If any MIT-licensed source from
`gpra-web` is ever adapted, it will additionally be recorded in
`THIRD_PARTY_NOTICES.md` with its copyright and licence notice preserved.
