import 'package:flutter/foundation.dart';
import 'package:practice_core/practice_core.dart';

import '../../runtime/plain_error.dart';
import 'routine_repository_bundle.dart';

/// One routine as the list needs it: the template plus its derived total.
@immutable
class RoutineSummary {
  const RoutineSummary({
    required this.template,
    required this.sectionCount,
    required this.plannedDuration,
  });

  final SessionTemplate template;
  final int sectionCount;

  /// Derived by summing sections. Never stored — Method §3.1.
  final Duration plannedDuration;

  String get id => template.id;
  String get name => template.name;
}

/// Drives the routine list.
///
/// Talks only to repository contracts. Widgets talk only to this.
class RoutineListViewModel extends ChangeNotifier {
  RoutineListViewModel(this._repositories);

  final RoutineRepositories _repositories;

  ContentRepository get _content => _repositories.content;

  List<RoutineSummary> _routines = const [];
  bool _isLoading = false;
  String? _error;

  List<RoutineSummary> get routines => _routines;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isEmpty => !_isLoading && _routines.isEmpty;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final templates = await _content.listSessionTemplates();
      final summaries = <RoutineSummary>[];

      for (final template in templates) {
        final sections = await _content.listSections(template.id);
        summaries.add(
          RoutineSummary(
            template: template,
            sectionCount: sections.length,
            plannedDuration: sections.fold(
              Duration.zero,
              (total, section) => total + section.plannedDuration,
            ),
          ),
        );
      }

      _routines = summaries;
    } on Object catch (error, stack) {
      _error = plainError('Could not load routines.', error, stack);
      _routines = const [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Creates an empty routine and returns its id, or null on failure.
  Future<String?> createRoutine(String name, DateTime nowUtc) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return null;

    try {
      final saved = await _content.saveSessionTemplate(
        SessionTemplate(
          id: '',
          name: trimmed,
          lifecycle: Lifecycle.initial(nowUtc),
        ),
      );
      await load();
      return saved.id;
    } on Object catch (error, stack) {
      _error = plainError('Could not create routine.', error, stack);
      notifyListeners();
      return null;
    }
  }

  Future<void> renameRoutine(
    String id,
    String name,
    DateTime nowUtc,
  ) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    final existing = await _content.findSessionTemplate(id);
    // Silently ignore a routine that vanished — deleted on another screen, or
    // gone since the list was loaded. Refreshing is the right recovery.
    if (existing == null) {
      await load();
      return;
    }

    await _content.saveSessionTemplate(
      SessionTemplate(
        id: existing.id,
        name: trimmed,
        description: existing.description,
        lifecycle: existing.lifecycle.touched(nowUtc),
      ),
    );
    await load();
  }

  /// Soft delete: the row stays so history referencing it remains readable.
  Future<void> deleteRoutine(String id, DateTime nowUtc) async {
    await _content.softDeleteSessionTemplate(id, nowUtc);
    await load();
  }
}
