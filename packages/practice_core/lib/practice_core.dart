/// Pure Dart domain models and session reducers for structured guitar practice.
///
/// This library must never depend on Flutter, persistence, platform, audio, or
/// UI packages. Enforced by `tools/arch_check` in CI.
///
/// See `docs/superpowers/specs/2026-07-27-guitar-practice-design.md`.
library;

export 'src/catalog/catalog_search.dart';
export 'src/catalog/practice_catalog.dart';
export 'src/common/clocks.dart';
export 'src/dna/dna_engine.dart';
export 'src/dna/guitar_dna.dart';
export 'src/dna/inspiration_registry.dart';
export 'src/dna/player_answers.dart';
export 'src/dna/practice_way.dart';
export 'src/dna/recommendation_weights.dart';
export 'src/dna/routine_generator.dart';
export 'src/common/lifecycle.dart';
export 'src/content/effective_config.dart';
export 'src/content/exercise.dart';
export 'src/content/practice_tag.dart';
export 'src/content/exercise_slot.dart';
export 'src/content/section_template.dart';
export 'src/content/session_template.dart';
export 'src/content/tempo_progression_policy.dart';
export 'src/history/completed_session.dart';
export 'src/history/exercise_attempt.dart';
export 'src/history/section_run.dart';
export 'src/history/session_run.dart';
export 'src/history/session_run_summary.dart';
export 'src/notes/attempt_assessment.dart';
export 'src/notes/observation.dart';
export 'src/notes/practice_detail.dart';
export 'src/notes/session_note.dart';
export 'src/progression/attempt_outcome.dart';
export 'src/repositories/active_session_repository.dart';
export 'src/repositories/catalog_repository.dart';
export 'src/repositories/content_repository.dart';
export 'src/repositories/dna_repository.dart';
export 'src/repositories/recent_exercise_query.dart';
export 'src/repositories/practice_fields.dart';
export 'src/repositories/history_repository.dart';
export 'src/repositories/notes_repository.dart';
export 'src/repositories/progression_query.dart';
export 'src/repositories/settings_repository.dart';
export 'src/progression/progression_evaluator.dart';
export 'src/progression/progression_state.dart';
export 'src/session/active_session.dart';
export 'src/session/break_reminder.dart';
export 'src/session/completed_attempt.dart';
export 'src/session/focus_reducer.dart';
export 'src/session/focus_state.dart';
export 'src/session/long_run.dart';
export 'src/session/metronome_bpm.dart';
export 'src/session/practice_cue.dart';
export 'src/session/practice_deadline.dart';
export 'src/session/section_progress.dart';
export 'src/session/session_effect.dart';
export 'src/session/session_event.dart';
export 'src/session/session_reducer.dart';
export 'src/session/session_state.dart';
