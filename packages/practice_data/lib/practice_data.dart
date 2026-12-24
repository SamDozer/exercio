/// Local persistence for practice content and history.
///
/// Pure Dart. The [QueryExecutor] is injected by the caller, so this package
/// never depends on Flutter or on a platform SQLite loader. Must never depend
/// on the audio packages or the app.
library;

export 'src/database/practice_database.dart';
export 'src/database/tables.dart';
export 'src/mapping.dart'
    show PartialProgressionPolicyException, fromDayKey, toDayKey;
export 'src/repositories/drift_active_session_repository.dart';
export 'src/repositories/drift_catalog_repository.dart';
export 'src/repositories/drift_content_repository.dart';
export 'src/repositories/drift_data_backup.dart';
export 'src/repositories/drift_dna_repository.dart';
export 'src/repositories/drift_progress_query.dart';
export 'src/repositories/drift_recent_exercise_query.dart';
export 'src/repositories/drift_history_repository.dart';
export 'src/repositories/drift_notes_repository.dart';
export 'src/repositories/drift_progression_query.dart';
export 'src/repositories/drift_settings_repository.dart';

/// Identifies this package.
const String practiceDataPackageName = 'practice_data';
