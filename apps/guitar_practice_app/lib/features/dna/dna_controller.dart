import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

import '../../runtime/plain_error.dart';

/// Owns the saved Guitar DNA profile.
///
/// Deliberately small. It holds ONE optional profile and knows how to compute
/// from it — every screen that shows DNA reads this, and every screen that
/// does not is unaffected by whether a profile exists.
class DnaController extends ChangeNotifier {
  DnaController({required DnaRepository repository, DateTime Function()? now})
      : _repository = repository,
        _now = now ?? (() => DateTime.now().toUtc());

  final DnaRepository _repository;
  final DateTime Function() _now;

  GuitarDNAProfile? _profile;
  bool _isLoading = false;
  String? _error;

  /// Set the moment this is thrown away.
  ///
  /// An in-flight load can outlive the screen that asked for it — the user
  /// leaves Settings while the database is still answering — and notifying a
  /// disposed ChangeNotifier throws.
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  GuitarDNAProfile? get profile => _profile;
  bool get hasProfile => _profile != null;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// The computed shape of the saved answers, or null when there are none.
  ///
  /// Recomputed rather than read from the stored snapshot: the answers are the
  /// truth, and retuning the presets should change what the app recommends.
  DnaResult? get result {
    final profile = _profile;
    return profile == null ? null : DnaEngine.compute(profile);
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    _notify();
    try {
      _profile = await _repository.load();
    } on Object catch (error, stack) {
      _error = plainError('Could not load your Guitar DNA.', error, stack);
      _profile = null;
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  /// Saves the answers. Returns the stored profile, or null on failure.
  Future<GuitarDNAProfile?> save(GuitarDNAProfile profile) async {
    try {
      await _repository.save(profile);
      _profile = profile;
      _error = null;
      _notify();
      return profile;
    } on Object catch (error, stack) {
      _error = plainError('Could not save your Guitar DNA.', error, stack);
      _notify();
      return null;
    }
  }

  /// Builds a profile from a completed questionnaire and saves it.
  Future<GuitarDNAProfile?> saveAnswers(
    GuitarDNAProfile Function(String id, DateTime nowUtc, DateTime? createdAt)
        build,
  ) async {
    final existing = _profile;
    return save(
      build(
        existing?.id ?? 'dna-profile',
        _now(),
        existing?.createdAtUtc,
      ),
    );
  }

  /// Forgets the answers. Routines and history are never touched: a reset
  /// undoes a questionnaire, not the player's practice.
  Future<void> reset() async {
    try {
      await _repository.clear();
      _profile = null;
      _error = null;
    } on Object catch (error, stack) {
      _error = plainError('Could not reset your Guitar DNA.', error, stack);
    }
    _notify();
  }
}
