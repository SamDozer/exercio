import '../session/active_session.dart';

/// Keeps the session being practised, so a killed app can offer it back.
///
/// Holds one session at most. Writing a finished session to history removes it
/// in the same step, so a session is either unfinished or recorded, never both.
abstract interface class ActiveSessionRepository {
  /// The unfinished session, or null.
  ///
  /// Throws a [FormatException] when something is stored but can't be read.
  Future<ActiveSession?> load();

  Future<void> save(ActiveSession session);

  Future<void> clear();
}
