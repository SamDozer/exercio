import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../app/app_dependencies.dart';
import '../../theme/theme_adapter.dart';
import '../practice/practice_launcher.dart';
import '../settings/settings_controller.dart';
import 'routine_editor_screen.dart';
import 'routine_list_view_model.dart';
import 'routine_repository_bundle.dart';
import 'routine_validation.dart';
import 'widgets/routine_widgets.dart';

/// The app's starting screen: the user's practice routines.
///
/// UI language is "Routine", "Section", "Exercise" — never the persistence
/// names behind them.
class RoutineListScreen extends StatefulWidget {
  const RoutineListScreen({
    required this.repositories,
    this.dependencies,
    this.settings,
    super.key,
  });

  final RoutineRepositories repositories;

  /// Supplied by the running app so a routine can be practised. Absent in
  /// tests that only exercise editing, where Practice is simply not offered.
  final AppDependencies? dependencies;

  /// Supplies the section completion mode a session starts under. Absent in
  /// isolated tests, where the manual default applies.
  final SettingsController? settings;

  @override
  State<RoutineListScreen> createState() => _RoutineListScreenState();
}

class _RoutineListScreenState extends State<RoutineListScreen> {
  late final RoutineListViewModel _model =
      RoutineListViewModel(widget.repositories);

  @override
  void initState() {
    super.initState();
    _model.load();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  DateTime get _now => DateTime.now().toUtc();

  Future<void> _createRoutine() async {
    final name = await promptForText(
      context,
      title: 'New routine',
      label: 'Routine name',
      validator: RoutineValidation.routineName,
      confirmLabel: 'Create',
    );
    if (name == null || !mounted) return;

    final id = await _model.createRoutine(name, _now);
    if (id != null && mounted) await _openRoutine(id);
  }

  Future<void> _openRoutine(String id) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RoutineEditorScreen(
          repositories: widget.repositories,
          routineId: id,
        ),
      ),
    );
    // Durations and section counts may have changed while editing.
    await _model.load();
  }

  Future<void> _practise(String routineId) async {
    final dependencies = widget.dependencies;
    if (dependencies == null) return;

    await startPractice(
      context: context,
      dependencies: dependencies,
      routineId: routineId,
      settings: widget.settings?.settings ?? const AppSettings(),
      onMetronomeBpmChanged: widget.settings?.setMetronomeBpm,
    );
    if (!mounted) return;
    await _model.load();
  }

  Future<void> _renameRoutine(RoutineSummary routine) async {
    final name = await promptForText(
      context,
      title: 'Rename routine',
      label: 'Routine name',
      initialValue: routine.name,
      validator: RoutineValidation.routineName,
    );
    if (name == null) return;
    await _model.renameRoutine(routine.id, name, _now);
  }

  Future<void> _deleteRoutine(RoutineSummary routine) async {
    final confirmed = await confirmDestructive(
      context,
      title: 'Delete routine?',
      message: '"${routine.name}" will be removed from your routines.',
    );
    if (!confirmed) return;
    await _model.deleteRoutine(routine.id, _now);
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text('Routines', style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _model,
          builder: (context, _) {
            if (_model.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (_model.error != null) {
              return EmptyState(
                title: 'Something went wrong',
                message: _model.error!,
                action: PrimaryActionButton(
                  label: 'Try again',
                  onPressed: _model.load,
                ),
              );
            }
            if (_model.isEmpty) {
              return EmptyState(
                key: const Key('routines.empty'),
                title: 'No routines yet',
                message: 'Create a routine to plan how your practice time is '
                    'divided.',
                action: PrimaryActionButton(
                  label: 'New routine',
                  icon: Icons.add,
                  onPressed: _createRoutine,
                ),
              );
            }

            return ListView.separated(
              key: const Key('routines.list'),
              padding: EdgeInsets.all(v.spacing.md),
              itemCount: _model.routines.length,
              separatorBuilder: (_, __) => SizedBox(height: v.spacing.sm),
              itemBuilder: (context, index) {
                final routine = _model.routines[index];
                return _RoutineCard(
                  routine: routine,
                  onOpen: () => _openRoutine(routine.id),
                  onRename: () => _renameRoutine(routine),
                  onDelete: () => _deleteRoutine(routine),
                  onPractise: widget.dependencies == null
                      ? null
                      : () => _practise(routine.id),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('routines.add'),
        onPressed: _createRoutine,
        backgroundColor: v.colors.primary,
        foregroundColor: v.colors.onPrimary,
        icon: const Icon(Icons.add),
        label: Text('Routine', style: v.typography.labelLarge.copyWith(
          color: v.colors.onPrimary,
        )),
      ),
    );
  }
}

class _RoutineCard extends StatelessWidget {
  const _RoutineCard({
    required this.routine,
    required this.onOpen,
    required this.onRename,
    required this.onDelete,
    required this.onPractise,
  });

  final RoutineSummary routine;
  final VoidCallback onOpen;
  final VoidCallback onRename;
  final VoidCallback onDelete;
  final VoidCallback? onPractise;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final sections = routine.sectionCount;

    return ThemedCard(
      key: Key('routine.${routine.id}'),
      onTap: onOpen,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(routine.name, style: v.typography.headingSmall),
                SizedBox(height: v.spacing.xs),
                Text(
                  sections == 0
                      ? 'No sections yet'
                      : '$sections section${sections == 1 ? '' : 's'} · '
                          '${formatDuration(routine.plannedDuration)}',
                  style: v.typography.bodySmall,
                ),
              ],
            ),
          ),
          if (onPractise != null && routine.sectionCount > 0)
            IconButton(
              key: Key('routine.practise.${routine.id}'),
              onPressed: onPractise,
              iconSize: 28,
              icon: Icon(Icons.play_circle_fill, color: v.colors.accent),
              tooltip: 'Start practice',
            ),
          PopupMenuButton<String>(
            key: Key('routine.menu.${routine.id}'),
            iconColor: v.colors.textSecondary,
            onSelected: (value) {
              if (value == 'rename') onRename();
              if (value == 'delete') onDelete();
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'rename', child: Text('Rename')),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}
