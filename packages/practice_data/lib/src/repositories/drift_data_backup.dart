import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/practice_database.dart';

/// Why a file could not be imported, in words the user can act on.
class BackupException implements Exception {
  const BackupException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Exports, replaces and erases everything the user has recorded.
///
/// Works on whole tables rather than domain objects: a backup must carry every
/// row, including soft-deleted content that history still refers to, and must
/// not need updating each time a column is added.
class DriftDataBackup {
  DriftDataBackup(this._db);

  static const String format = 'exercio-backup';
  static const int formatVersion = 1;

  final PracticeDatabase _db;

  /// Parents before children, so foreign keys hold on every insert.
  ///
  /// The session in progress is left out: it is not a record of anything yet.
  late final List<TableInfo<Table, Object?>> _tables = [
    ..._db.allTables
        .where((t) => t != _db.activeSessions && !_linksToExercises(t)),
    ..._db.allTables.where(_linksToExercises),
  ];

  bool _linksToExercises(TableInfo<Table, Object?> table) =>
      table == _db.exerciseTags || table == _db.exerciseTopics;

  Future<String> exportJson({
    required DateTime nowUtc,
    required String appVersion,
  }) {
    // One transaction, so a write halfway through cannot split the snapshot.
    return _db.transaction(() async {
      final tables = <String, List<Map<String, Object?>>>{};
      for (final table in _tables) {
        final rows = await _db
            .customSelect('SELECT * FROM "${table.actualTableName}";')
            .get();
        tables[table.actualTableName] = [for (final row in rows) row.data];
      }
      return jsonEncode({
        'format': format,
        'formatVersion': formatVersion,
        'schemaVersion': _db.schemaVersion,
        'appVersion': appVersion,
        'exportedAtUtc': nowUtc.toIso8601String(),
        'tables': tables,
      });
    });
  }

  /// Replaces everything with the contents of [source].
  ///
  /// All or nothing: the file is checked first, and any failure while writing
  /// rolls back to exactly what was there before.
  Future<void> importJson(String source) async {
    final tables = _parse(source);
    try {
      await _db.transaction(() async {
        await _eraseRows();
        for (final table in _tables) {
          for (final row in tables[table.actualTableName] ??
              const <Map<String, Object?>>[]) {
            // Safe to interpolate: _parse only lets through this table's own
            // column names. Values are always bound, never interpolated.
            final columns = row.keys.map((c) => '"$c"').join(', ');
            final slots = List.filled(row.length, '?').join(', ');
            await _db.customStatement(
              'INSERT INTO "${table.actualTableName}" ($columns) '
              'VALUES ($slots);',
              row.values.toList(),
            );
          }
        }
      });
    } on Object {
      throw _damaged;
    }
  }

  Future<void> deleteEverything() => _db.transaction(_eraseRows);

  Future<void> _eraseRows() async {
    await _db.delete(_db.activeSessions).go();
    for (final table in _tables.reversed) {
      await _db.customStatement('DELETE FROM "${table.actualTableName}";');
    }
  }

  static const _notABackup =
      BackupException("This file isn't an Exercio backup.");
  static const _damaged =
      BackupException('This backup is damaged, so nothing was changed.');

  Map<String, List<Map<String, Object?>>> _parse(String source) {
    final Object? decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException {
      throw _notABackup;
    }
    if (decoded is! Map<String, Object?> || decoded['format'] != format) {
      throw _notABackup;
    }

    final fileVersion = decoded['formatVersion'];
    final schema = decoded['schemaVersion'];
    if (fileVersion is! int || schema is! int) throw _damaged;
    if (fileVersion > formatVersion || schema > _db.schemaVersion) {
      throw const BackupException(
        'This backup comes from a newer version of Exercio. '
        'Update the app, then try again.',
      );
    }

    final tables = decoded['tables'];
    if (tables is! Map<String, Object?>) throw _damaged;

    // A file missing these is not a smaller backup, it is a broken one, and
    // importing it would quietly erase the user's practice.
    for (final required in <TableInfo<Table, Object?>>[
      _db.sessionTemplates,
      _db.exercises,
      _db.sessionRuns,
      _db.exerciseAttempts,
    ]) {
      if (tables[required.actualTableName] is! List) throw _damaged;
    }

    final known = {for (final t in _tables) t.actualTableName: t};
    return {
      for (final entry in tables.entries)
        entry.key: _parseRows(known[entry.key], entry.value),
    };
  }

  List<Map<String, Object?>> _parseRows(
    TableInfo<Table, Object?>? table,
    Object? value,
  ) {
    if (table == null || value is! List) throw _damaged;
    final columns = table.columnsByName;
    final rows = <Map<String, Object?>>[];
    for (final row in value) {
      if (row is! Map<String, Object?> || row.isEmpty) throw _damaged;
      for (final cell in row.entries) {
        final column = columns[cell.key];
        if (column == null) throw _damaged;
        final fits = switch (cell.value) {
          null => column.$nullable,
          int() => column.type == DriftSqlType.int ||
              column.type == DriftSqlType.bool,
          String() => column.type == DriftSqlType.string,
          _ => false,
        };
        if (!fits) throw _damaged;
      }
      rows.add(row);
    }
    return rows;
  }
}
