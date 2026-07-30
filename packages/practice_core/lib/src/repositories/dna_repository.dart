import '../dna/guitar_dna.dart';

/// Stores the player's Guitar DNA answers.
///
/// The answers are the truth; the computed weights are a snapshot kept for
/// reproducibility. There is at most one profile — this is the player's own
/// path, not a collection.
abstract interface class DnaRepository {
  /// The saved profile, or null if onboarding was never completed.
  ///
  /// Null is entirely normal and must never block anything: existing users
  /// have no profile and keep working exactly as before.
  Future<GuitarDNAProfile?> load();

  Future<void> save(GuitarDNAProfile profile);

  /// Clears the answers only.
  ///
  /// Routines and history are the player's work and are never touched by this.
  Future<void> clear();
}
