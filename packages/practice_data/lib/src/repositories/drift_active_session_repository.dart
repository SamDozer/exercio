import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:practice_core/practice_core.dart';

import '../database/practice_database.dart';
import '../mapping.dart';

class DriftActiveSessionRepository implements ActiveSessionRepository {
  DriftActiveSessionRepository(this._db);

  /// The table holds one session, so there is one id.
  static const int _rowId = 1;

  final PracticeDatabase _db;

  @override
  Future<ActiveSession?> load() async {
    final row = await _db.select(_db.activeSessions).getSingleOrNull();
    if (row == null) return null;
    if (row.formatVersion != ActiveSession.formatVersion) {
      throw FormatException('Unknown session format ${row.formatVersion}');
    }
    final json = jsonDecode(row.payload);
    if (json is! Map<String, Object?>) {
      throw const FormatException('Not a session');
    }
    return ActiveSession.fromJson(json);
  }

  @override
  Future<void> save(ActiveSession session) =>
      _db.into(_db.activeSessions).insertOnConflictUpdate(
            ActiveSessionsCompanion.insert(
              id: const Value(_rowId),
              savedAtUtc: toStoredTime(session.savedAtUtc),
              formatVersion: ActiveSession.formatVersion,
              payload: jsonEncode(session.toJson()),
            ),
          );

  @override
  Future<void> clear() => _db.delete(_db.activeSessions).go();
}
