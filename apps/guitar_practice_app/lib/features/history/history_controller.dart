import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

/// Drives the history list.
///
/// Talks only to repository contracts. Session rows come from a summary query
/// that counts in SQL, so opening History never loads every attempt.
class HistoryController extends ChangeNotifier {
  HistoryController(this._history);

  final HistoryRepository _history;

  List<SessionRunSummary> _sessions = const [];
  PracticeTotals _totals = PracticeTotals.empty;
  bool _isLoading = false;
  String? _error;

  List<SessionRunSummary> get sessions => _sessions;
  PracticeTotals get totals => _totals;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isEmpty => !_isLoading && _sessions.isEmpty;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _sessions = await _history.listSessionSummaries();
      _totals = await _history.totals();
    } on Object catch (error) {
      _error = 'Could not load history: $error';
      _sessions = const [];
      _totals = PracticeTotals.empty;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
