# Stage 3 — `practice_data` Persistence — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans. Steps use checkbox (`- [ ]`) syntax.

**Goal:** Persist the Stage 1 domain in a versioned SQLite schema with safe migrations, behind repository interfaces that keep the database invisible to everything above.

**Architecture:** `practice_core` gains repository *interfaces* (pure Dart, no drift). `practice_data` implements them with drift. The app supplies the platform `QueryExecutor`, so `practice_data` stays Flutter-free and its tests run in-process against in-memory SQLite.

**Tech Stack:** `drift ^2.34.3` (pure Dart), `drift_dev` + `build_runner` for codegen, `sqlite3 ^3.5.0` as a dev dependency for tests, `uuid ^4.6.0` for id generation.

**Reference:** Method v6 §3 (domain), §10 (persistence), §1 (dependency rules).

---

## De-risked before planning

`sqlite3 3.53.3` loads natively on Windows through the `sqlite3` package's build
hooks, and `drift`'s `NativeDatabase.memory()` works in a plain `dart test`.
Verified with a throwaway probe. **Pure-Dart persistence tests are viable**, so
`practice_data` does not need Flutter.

`sqlite3_flutter_libs` is **end-of-life**. The app will use `drift_flutter`
instead when it wires the executor in a later stage.

---

## Scope

**In:** repository interfaces in `practice_core`; drift schema v1 covering all
ten tables; DAOs; repository implementations; id generation; the migration
harness with a schema snapshot; progression query support.

**Out:** the app's platform executor (later stage — `practice_data` must not
depend on Flutter); seed content packs (S6); any UI.

## Table plan — schema v1

| Table | Tier | Lifecycle columns |
|---|---|---|
| `session_templates` | content | yes |
| `section_templates` | content | yes |
| `exercises` | content | yes |
| `exercise_slots` | content | yes |
| `session_runs` | history | **no** |
| `section_runs` | history | **no** |
| `exercise_attempts` | history | **no** |
| `session_notes` | user-authored | yes |
| `practice_details` | user-authored | yes |
| `attempt_assessments` | user-authored | yes |
| `observations` | user-authored | yes |
| `settings` | singleton | n/a |

**Progression columns** (`start_bpm`, `target_bpm`, `increment_bpm`,
`clean_attempts_required`) appear nullable on both `exercises` and
`exercise_slots`, and are **all-or-none**: the repository rejects a partially
populated policy rather than storing a meaningless one.

**Indexes**
- `session_runs(practice_local_date)`
- `exercise_attempts(exercise_id, started_at_utc)` — aggregate BPM history
- `exercise_attempts(exercise_slot_id, started_at_utc)` — contextual progression
- `observations(exercise_id)`
- unique on `practice_details(exercise_attempt_id)` where not deleted
- unique on `attempt_assessments(exercise_attempt_id)` where not deleted

---

## Tasks

### Task 1: Repository interfaces in `practice_core`

Pure Dart, no drift, no async database types beyond `Future`.

- [ ] `ContentRepository` — CRUD for templates, sections, slots, exercises
- [ ] `HistoryRepository` — append runs and attempts; read history
- [ ] `NotesRepository` — session notes, practice details, assessments, observations
- [ ] `SettingsRepository` — completion mode, theme id, keep-screen-on
- [ ] `ProgressionQuery` — attempt records for one progression context, oldest first
- [ ] Tests: an in-memory fake per interface, proving the contracts are usable
- [ ] Verify `arch_check` still passes — interfaces add no dependency

### Task 2: Dependencies and codegen wiring

- [ ] Add `drift`, `uuid` to `practice_data`; `drift_dev`, `build_runner`, `sqlite3`, `test` as dev dependencies
- [ ] Confirm `arch_check` allows them (no external allowlist on `practice_data`)
- [ ] Generated `.g.dart` files are **committed**, so CI needs no codegen step

### Task 3: Schema v1 — content tables

- [ ] Table definitions with lifecycle columns and all-or-none progression columns
- [ ] Round-trip tests against `NativeDatabase.memory()`

### Task 4: Schema v1 — history tables

- [ ] Append-only tables, no lifecycle columns
- [ ] Soft references nullable; name snapshots non-null
- [ ] Tests proving a deleted exercise leaves its attempts readable

### Task 5: Schema v1 — user-authored tables and settings

- [ ] Four mutable tables plus the settings singleton
- [ ] Partial unique indexes on `practice_details` and `attempt_assessments`
- [ ] Tests proving one active row per attempt, and that soft-deleting frees the slot

### Task 6: Repository implementations

- [ ] Map rows to domain models and back; ids generated with UUID v4
- [ ] All-or-none progression enforcement, with a test for the rejection
- [ ] Soft delete never removes rows

### Task 7: Progression query

- [ ] Returns `AttemptRecord`s oldest-first for a slot or exercise context
- [ ] Joins assessments so unrated attempts surface as `AttemptOutcome.unrated`
- [ ] Test: rating an attempt changes the evaluator's answer end to end

### Task 8: Migration harness

- [ ] Schema snapshot for v1
- [ ] A v1→v2 migration exercised in a test, proving the mechanism before any user has data
- [ ] Test asserting existing rows survive the migration

### Task 9: Verification

- [ ] `dart analyze`, `arch_check`, all suites
- [ ] `practice_data` free of Flutter
- [ ] CI updated if a codegen check is added

---

## Decisions taken without interruption

| Decision | Choice |
|---|---|
| Id generation | UUID v4 in the repository layer, never in `practice_core` |
| Booleans / durations | Durations stored as microseconds (integer); no string durations |
| Timestamps | UTC ISO-8601 strings? **No** — integers (microseconds since epoch) for sortability and indexing |
| `practiceLocalDate` | Stored as an integer day key (`yyyymmdd`) for cheap indexed date queries |
| Soft delete | `deleted_at_utc` non-null means deleted; queries filter by default |
| Generated code | Committed to the repository |
