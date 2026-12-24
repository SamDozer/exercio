import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../app/app_dependencies.dart';
import '../../theme/theme_adapter.dart';
import '../dna/dna_controller.dart';
import '../dna/dna_flow.dart';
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
    this.dna,
    super.key,
  });

  final RoutineRepositories repositories;

  /// Supplied by the running app so a routine can be practised. Absent in
  /// tests that only exercise editing, where Practice is simply not offered.
  final AppDependencies? dependencies;

  /// Supplies the section completion mode a session starts under. Absent in
  /// isolated tests, where the manual default applies.
  final SettingsController? settings;

  /// The player's Guitar DNA, when the app supplies one. Absent means the
  /// generator is simply not offered — never that the screen breaks.
  final DnaController? dna;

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

  bool get _canGenerate => widget.dna != null;

  /// The two ways to start a routine, offered together.
  ///
  /// Never a popup on launch: an existing player opens the app to practise,
  /// and a questionnaire in the way of that is an insult to their time.
  Future<void> _startNewRoutine() async {
    if (!_canGenerate) {
      await _createRoutine();
      return;
    }

    final choice = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        final v = sheetContext.practiceTheme.visual;
        return SafeArea(
          child: SingleChildScrollView(
              child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(v.spacing.md),
                child: Text(context.l10n.newRoutine,
                    style: v.typography.headingSmall),
              ),
              ListTile(
                key: const Key('routines.new.generate'),
                leading: const Icon(Icons.auto_awesome),
                title: Text(context.l10n.buildRoutine),
                subtitle: Text(
                  context.l10n.buildRoutineDetail,
                ),
                onTap: () => Navigator.of(sheetContext).pop('generate'),
              ),
              ListTile(
                key: const Key('routines.new.manual'),
                leading: const Icon(Icons.edit_outlined),
                title: Text(context.l10n.createManually),
                subtitle: Text(context.l10n.createManuallyDetail),
                onTap: () => Navigator.of(sheetContext).pop('manual'),
              ),
              SizedBox(height: v.spacing.sm),
            ],
          )),
        );
      },
    );
    if (!mounted || choice == null) return;

    choice == 'generate' ? await _generateRoutine() : await _createRoutine();
  }

  /// Runs the questionnaire, or goes straight to a draft when the answers are
  /// already on file — nobody should retake a quiz to get a second routine.
  Future<void> _generateRoutine() async {
    final dna = widget.dna;
    if (dna == null) return;

    final existing = dna.profile;
    final id = existing == null
        ? await runGuitarDnaFlow(
            context: context,
            dna: dna,
            repositories: widget.repositories,
          )
        : await buildRoutineFrom(
            context: context,
            repositories: widget.repositories,
            profile: existing,
          );

    if (!mounted) return;
    await _model.load();
    if (id != null && mounted) await _openRoutine(id);
  }

  Future<void> _createRoutine() async {
    final name = await promptForText(
      context,
      title: context.l10n.newRoutine,
      label: context.l10n.routineName,
      validator: RoutineValidation.routineName,
      confirmLabel: context.l10n.create,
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
      title: context.l10n.renameRoutine,
      label: context.l10n.routineName,
      initialValue: routine.name,
      validator: RoutineValidation.routineName,
    );
    if (name == null) return;
    await _model.renameRoutine(routine.id, name, _now);
  }

  Future<void> _deleteRoutine(RoutineSummary routine) async {
    final confirmed = await confirmDestructive(
      context,
      title: context.l10n.deleteRoutineTitle,
      message: context.l10n.deleteRoutineMessage(routine.name),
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
        title: Text(context.l10n.routines, style: v.typography.headingMedium),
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
                title: context.l10n.somethingWrong,
                message: context.l10n.term(_model.error!),
                action: PrimaryActionButton(
                  label: context.l10n.failRetry,
                  onPressed: _model.load,
                ),
              );
            }
            if (_model.isEmpty) {
              return EmptyState(
                key: const Key('routines.empty'),
                title: context.l10n.noRoutines,
                message: context.l10n.noRoutinesDetail,
                action: PrimaryActionButton(
                  label: _canGenerate
                      ? context.l10n.buildRoutine
                      : context.l10n.newRoutine,
                  icon: _canGenerate ? Icons.auto_awesome : Icons.add,
                  onPressed: _canGenerate ? _generateRoutine : _createRoutine,
                ),
                secondaryAction: _canGenerate
                    ? TextButton(
                        key: const Key('routines.empty.manual'),
                        onPressed: _createRoutine,
                        child: Text(context.l10n.createManually),
                      )
                    : null,
              );
            }

            // A quiet offer, below nothing and blocking nothing. Only for a
            // player who has routines but has never answered the questions.
            final showPrompt = _canGenerate && !widget.dna!.hasProfile;

            return ListView.separated(
              key: const Key('routines.list'),
              padding: EdgeInsets.all(v.spacing.md),
              itemCount: _model.routines.length + (showPrompt ? 1 : 0),
              separatorBuilder: (_, __) => SizedBox(height: v.spacing.sm),
              itemBuilder: (context, index) {
                if (showPrompt && index == _model.routines.length) {
                  return _GeneratorPrompt(onTap: _generateRoutine);
                }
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
        onPressed: _startNewRoutine,
        backgroundColor: v.colors.primary,
        foregroundColor: v.colors.onPrimary,
        icon: const Icon(Icons.add),
        label: Text(context.l10n.addRoutine,
            style: v.typography.labelLarge.copyWith(
              color: v.colors.onPrimary,
            )),
      ),
    );
  }
}

/// "Need help building a routine?", at the end of the list.
///
/// At the END on purpose: the player's own routines come first, always.
class _GeneratorPrompt extends StatelessWidget {
  const _GeneratorPrompt({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ThemedCard(
      key: const Key('routines.dna-prompt'),
      onTap: onTap,
      child: Row(
        children: [
          Icon(Icons.auto_awesome, color: v.colors.accent),
          SizedBox(width: v.spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.needHelp,
                  style: v.typography.labelLarge,
                ),
                SizedBox(height: v.spacing.xs),
                Text(
                  context.l10n.needHelpDetail,
                  style: v.typography.bodySmall
                      .copyWith(color: v.colors.textSecondary),
                ),
              ],
            ),
          ),
        ],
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
                      ? context.l10n.noSections
                      : '${context.l10n.sectionCount(sections)} · '
                          '${context.l10n.duration(routine.plannedDuration)}',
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
              tooltip: context.l10n.startPractice,
            ),
          PopupMenuButton<String>(
            key: Key('routine.menu.${routine.id}'),
            iconColor: v.colors.textSecondary,
            onSelected: (value) {
              if (value == 'rename') onRename();
              if (value == 'delete') onDelete();
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'rename', child: Text(context.l10n.rename)),
              PopupMenuItem(value: 'delete', child: Text(context.l10n.delete)),
            ],
          ),
        ],
      ),
    );
  }
}
