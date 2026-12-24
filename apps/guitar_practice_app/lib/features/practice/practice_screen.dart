import 'dart:async';

import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../runtime/screen_wake.dart';
import '../../theme/theme_adapter.dart';
import '../../theme/tokens/component_tokens.dart';
import '../../theme/widgets/themed_progress.dart';
import '../routines/widgets/routine_widgets.dart';
import 'long_run_dialog.dart';
import 'practice_plan.dart';
import 'practice_session_controller.dart';
import 'session_summary_screen.dart';
import 'widgets/exercise_info_panel.dart';
import 'widgets/metronome_panel.dart';

/// The practice screen.
///
/// Renders derived state and dispatches intent. It contains **no timing
/// logic**: every duration comes from `practice_core` via the controller.
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    required this.controller,
    this.screenWake = const NoopScreenWake(),
    this.keepScreenAwake = false,
    super.key,
  });

  final PracticeSessionController controller;

  /// The only screen that ever holds this.
  final ScreenWakeService screenWake;
  final bool keepScreenAwake;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  PracticeSessionController get _controller => widget.controller;

  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _controller.startSession();
    _lifecycle = AppLifecycleListener(
      onHide: () => unawaited(_controller.saveProgress()),
    );
    // Acquired here and released in dispose, so the wake request cannot
    // outlive the screen that needs it — not while editing, not in history,
    // and not after the summary.
    if (widget.keepScreenAwake) widget.screenWake.acquire();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    // Unconditional: releasing something never acquired is a no-op, and that
    // is cheaper than trusting a flag to still be true.
    widget.screenWake.release();
    // This screen is the controller's last owner — the launcher builds it for
    // this route and nothing outlives it. Without this the 1 Hz ticker would
    // keep running after the route is gone.
    _controller.dispose();
    super.dispose();
  }

  Future<void> _end({bool trimToPlan = false}) async {
    await _controller.endSession(trimToPlan: trimToPlan);

    // Best-effort and never blocking the summary: the display returning to
    // normal is not worth trapping the user on a finished session for.
    unawaited(widget.screenWake.release());

    if (!mounted) return;

    // A failure is shown, not swallowed. The controller stays retryable.
    final summary = _controller.summary;
    if (summary == null) return;

    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SessionSummaryScreen(summary: summary),
      ),
    );
  }

  /// Confirms before ending. The one modal in the practice flow, because this
  /// is the one action that cannot be taken back.
  Future<void> _confirmEnd() async {
    // One confirmation at a time, and none while a completion is running. A
    // FAILED completion is different: the user must be able to try again.
    if (_confirmingEnd || _controller.isFinishing) return;
    if (_controller.endFailed) return _retryEnd();
    _confirmingEnd = true;
    try {
      await _runConfirmEnd();
    } finally {
      _confirmingEnd = false;
    }
  }

  bool _confirmingEnd = false;

  /// Retries a failed completion.
  ///
  /// No confirmation: the user already confirmed ending, and this is the
  /// recovery path rather than a fresh decision. Safe because the controller
  /// never writes history twice.
  Future<void> _retryEnd() async {
    if (_confirmingEnd) return;
    _confirmingEnd = true;
    try {
      await _end();
    } finally {
      if (mounted) _confirmingEnd = false;
    }
  }

  Future<void> _runConfirmEnd() async {
    final long = await _controller.longSections();
    if (!mounted) return;
    if (long.isNotEmpty) {
      // One question, not two: choosing a time is also the confirmation.
      final choice = await askAboutLongRun(context, long);
      if (choice == null || !mounted) return;
      return _end(trimToPlan: choice == LongRunChoice.planned);
    }

    final confirmed = await confirmDestructive(
      context,
      title: context.l10n.endSessionTitle,
      message: context.l10n.endSessionDetail,
      confirmLabel: context.l10n.endSession,
    );
    if (!confirmed || !mounted) return;
    await _end();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return PopScope(
      // Back must not silently abandon a running session. It is not ignored
      // either: it asks the same question the End button asks.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmEnd();
      },
      child: Scaffold(
        backgroundColor: v.colors.canvas,
        body: SafeArea(
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) {
              final view = _controller.view;

              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.all(v.spacing.md),
                      children: [
                        _Header(view: view),
                        SizedBox(height: v.spacing.sm),
                        _SectionStrip(controller: _controller, view: view),
                        SizedBox(height: v.spacing.md),
                        _TimerArea(controller: _controller),
                        if (_controller.isBreakDue && !view.isEnding)
                          const _BreakNote(),
                        SizedBox(height: v.spacing.lg),
                        if (view.endFailed)
                          _EndFailedNote(
                            message: switch (_controller.endFailure) {
                              final failure? => context.l10n.term(failure),
                              null => context.l10n.sessionNotSaved,
                            },
                            onRetry: _retryEnd,
                          )
                        else if (view.isFinishing)
                          _FinishingNote()
                        else if (view.isFocusActive)
                          _FocusPanel(
                            view: view,
                            onFinish: _controller.finishFocus,
                          )
                        else ...[
                          if (_controller.awaitingRating != null &&
                              _controller.fields.showsAnyRating)
                            _RatingPrompt(controller: _controller),
                          if (view.hasExercises)
                            _ExercisePanel(controller: _controller, view: view)
                          else
                            _SimpleModeNote(),
                        ],
                        SizedBox(height: v.spacing.lg),
                        MetronomePanel(controller: _controller, view: view),
                      ],
                    ),
                  ),
                  _Transport(
                    view: view,
                    onTogglePause: _controller.togglePause,
                    onPrevious: _controller.previousSection,
                    onNext: _controller.nextSection,
                    onEnd: _confirmEnd,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.view});
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(view.routineName, style: v.typography.labelMedium),
        SizedBox(height: v.spacing.xs),
        Text(
          view.sectionName,
          key: const Key('practice.sectionName'),
          style: v.typography.displayMedium,
        ),
        if (view.isPaused)
          Padding(
            padding: EdgeInsets.only(top: v.spacing.xs),
            child: Text(
              context.l10n.pausedBig,
              key: const Key('practice.paused'),
              style: v.typography.labelLarge.copyWith(color: v.colors.warning),
            ),
          ),
      ],
    );
  }
}

/// One quiet line. The timer keeps running and nothing waits for an answer.
class _BreakNote extends StatelessWidget {
  const _BreakNote();

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(top: v.spacing.md),
      child: Semantics(
        liveRegion: true,
        child: Text(
          context.l10n.breakNote,
          key: const Key('practice.break'),
          textAlign: TextAlign.center,
          style: v.typography.bodyMedium
              .copyWith(color: v.colors.textSecondary),
        ),
      ),
    );
  }
}

/// The sections, in order, with the current one marked.
///
/// Tapping one calls **the same** goToSection the transport calls. There is no
/// second navigation algorithm here.
class _SectionStrip extends StatelessWidget {
  const _SectionStrip({required this.controller, required this.view});

  final PracticeSessionController controller;
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    if (view.sectionNames.length < 2) return const SizedBox.shrink();

    return SizedBox(
      height: v.ergonomics.minTouchTarget,
      child: ListView.separated(
        key: const Key('practice.sectionStrip'),
        scrollDirection: Axis.horizontal,
        itemCount: view.sectionNames.length,
        separatorBuilder: (_, __) => SizedBox(width: v.spacing.xs),
        itemBuilder: (context, index) {
          final current = index == view.sectionIndex;
          final reachable = controller.canGoToSection(index);

          return Semantics(
            button: true,
            selected: current,
            enabled: current || reachable,
            label: view.sectionNames[index],
            child: InkWell(
              key: Key('practice.section.$index'),
              onTap: reachable ? () => controller.goToSection(index) : null,
              borderRadius: BorderRadius.circular(v.shapes.controlRadius),
              child: Opacity(
                opacity: current || reachable ? 1 : 0.4,
                child: Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
                  decoration: BoxDecoration(
                    color: current
                        ? v.colors.selected.withValues(alpha: 0.18)
                        : v.components.chip.background,
                    borderRadius:
                        BorderRadius.circular(v.shapes.controlRadius),
                    border: Border.all(
                      color: current ? v.colors.selected : v.colors.border,
                      width: current
                          ? v.shapes.selectedBorderWidth
                          : v.shapes.borderWidth,
                    ),
                  ),
                  child: Text(
                    view.sectionNames[index],
                    style: v.typography.labelMedium.copyWith(
                      color: current
                          ? v.colors.textPrimary
                          : v.colors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Everything that changes with the clock, and nothing else.
///
/// Listens to the controller's tick rather than the controller itself, so a
/// 1 Hz refresh repaints this area alone. The exercise list, metronome panel
/// and transport used to rebuild every second for no reason.
class _TimerArea extends StatelessWidget {
  const _TimerArea({required this.controller});

  final PracticeSessionController controller;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ValueListenableBuilder<int>(
        valueListenable: controller.timerTick,
        builder: (context, _, __) {
          final view = controller.view;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SectionTimer(view: view),
              if (view.isFocusActive) _FocusLine(view: view),
              _SessionProgress(view: view),
            ],
          );
        },
      ),
    );
  }
}

/// The one big number on the screen: time spent in this section.
///
/// There is deliberately no second large readout and no countdown. A count-down
/// and a count-up of the same interval are the same fact twice, and the elapsed
/// figure is the one that keeps its meaning after the target passes.
class _SectionTimer extends StatelessWidget {
  const _SectionTimer({required this.view});
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final t = v.timer;
    final over = view.isOverrunning;

    return Container(
      key: const Key('practice.timer'),
      padding: t.padding,
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(t.radius),
        border: Border.all(
          color: over ? v.colors.warning : t.borderColor,
          width: t.borderWidth,
        ),
        boxShadow: t.hasGlow
            ? [BoxShadow(color: t.glowColor!, blurRadius: t.glowRadius)]
            : null,
      ),
      child: Column(
        children: [
          Semantics(
            container: true,
            label: context.l10n.sectionTimeSpoken(context.l10n.spokenClock(view.sectionElapsed)),
            excludeSemantics: true,
            child: FittedBox(
              child: Text(
                formatClock(view.sectionElapsed),
                key: const Key('practice.sectionElapsed'),
                style: v.typography.timerLarge.copyWith(
                  color: over ? v.colors.warning : t.primaryColor,
                ),
              ),
            ),
          ),
          SizedBox(height: v.spacing.sm),
          ThemedProgress(
            key: const Key('practice.sectionProgress'),
            value: view.sectionProgress,
            tokens: v.progress,
            color: over ? v.colors.warning : v.progress.sectionColor,
          ),
          SizedBox(height: v.spacing.xs),
          Text(
            over
                // The target is behind you; say by how much and carry on.
                ? context.l10n.overTarget(formatClock(view.sectionOverrun), context.l10n.duration(view.sectionPlanned))
                : context.l10n.ofTarget(context.l10n.duration(view.sectionPlanned)),
            key: const Key('practice.sectionTarget'),
            style: v.typography.labelMedium.copyWith(
              color: over ? v.colors.warning : t.secondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// The focus attempt: secondary to the section, and absent without one.
class _FocusLine extends StatelessWidget {
  const _FocusLine({required this.view});
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final focus = view.focus;

    final parts = <String>[
      formatClock(view.focusElapsed),
      if (view.metronomeEnabled)
        context.l10n.bpmValue(view.metronomeBpm)
      else if (focus.stagedBpm != null)
        context.l10n.bpmValue(focus.stagedBpm!),
      if (focus.tuningLabel != null) focus.tuningLabel!,
    ];

    return Padding(
      padding: EdgeInsets.only(top: v.spacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.focusNamed(
              focus.selectedExerciseName ?? context.l10n.focus,
            ),
            key: const Key('practice.focusLabel'),
            style: v.typography.labelMedium,
          ),
          Text(
            parts.join(' · '),
            key: const Key('practice.focusElapsed'),
            style: v.typography.numericMedium,
          ),
        ],
      ),
    );
  }
}

/// The whole session, as a quiet bar rather than a second clock.
class _SessionProgress extends StatelessWidget {
  const _SessionProgress({required this.view});
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(top: v.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            // A container, or the annotation merges into an ancestor and never
            // becomes a node of its own.
            container: true,
            label: context.l10n.sessionProgress,
            value: context.l10n.percentSpoken((view.sessionProgress * 100).round()),
            child: ThemedProgress(
              key: const Key('practice.sessionProgress'),
              value: view.sessionProgress,
              tokens: v.progress,
              color: v.progress.sessionColor,
            ),
          ),
          SizedBox(height: v.spacing.xs),
          SizedBox(
            width: double.infinity,
            // The next section drops to its own line when both don't fit.
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: v.spacing.sm,
              children: [
                Text(
                  context.l10n.sectionOf(view.sectionIndex + 1, view.sectionCount),
                  style: v.typography.bodySmall,
                ),
                if (view.nextSectionName != null)
                  Text(
                    context.l10n.nextNamed(view.nextSectionName!),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: v.typography.bodySmall,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown when completion failed, with the way out of it.
///
/// A failed End Session used to look exactly like a working one that had gone
/// quiet: the button disabled itself and nothing else ever happened.
class _EndFailedNote extends StatelessWidget {
  const _EndFailedNote({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('practice.endFailed'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: BoxDecoration(
        color: v.components.elevatedCard.background,
        borderRadius: BorderRadius.circular(v.shapes.cardRadius),
        border: Border.all(color: v.colors.failure),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.error_outline, color: v.colors.failure),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: Text(message, style: v.typography.bodyLarge),
              ),
            ],
          ),
          SizedBox(height: v.spacing.sm),
          Text(
            context.l10n.nothingLost,
            style: v.typography.bodySmall,
          ),
          SizedBox(height: v.spacing.sm),
          SizedBox(
            width: double.infinity,
            height: v.ergonomics.minTouchTarget,
            child: TextButton(
              key: const Key('practice.retryEnd'),
              onPressed: onRetry,
              child: Text(
                context.l10n.retryEnding,
                style: v.typography.labelLarge.copyWith(color: v.colors.accent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown from the moment End Session is confirmed until it completes.
///
/// The point is that the screen changes immediately: previously every practice
/// control stayed live and the UI simply froze until the summary appeared.
class _FinishingNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('practice.finishing'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.elevatedCard.toDecoration(),
      child: Row(
        children: [
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: v.colors.accent,
            ),
          ),
          SizedBox(width: v.spacing.md),
          Expanded(
            child: Text(
              context.l10n.finishingSession,
              style: v.typography.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}

/// A section with no exercises is a first-class mode, not an empty state.
class _SimpleModeNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('practice.simpleMode'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.card.toDecoration(),
      child: Text(
        context.l10n.justPlay,
        style: v.typography.bodyMedium,
      ),
    );
  }
}

class _ExercisePanel extends StatelessWidget {
  const _ExercisePanel({required this.controller, required this.view});

  final PracticeSessionController controller;
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final selectedId = view.focus.selectedSlotId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(context.l10n.exercises, style: v.typography.headingSmall),
        SizedBox(height: v.spacing.sm),
        for (final exercise in view.exercises)
          Padding(
            padding: EdgeInsets.only(bottom: v.spacing.sm),
            child: _ExerciseRow(
              key: Key('practice.exercise.${exercise.id}'),
              exercise: exercise,
              selected: exercise.id == selectedId,
              // Inert either way: selecting stages values and starts nothing,
              // and tapping the selected row again simply clears it.
              onTap: view.canSelectExercise
                  ? () => controller.toggleExercise(exercise)
                  : null,
            ),
          ),
        if (view.hasSelection) ...[
          // Derived figures for the selection, only the enabled ones, only
          // when there is something to say. Loaded on selection, never on a
          // tick.
          ExerciseInfoPanel(
            fields: controller.fields,
            summary: controller.insight.summary,
            difficulty: controller.insight.difficulty,
            tags: controller.insight.tags,
            techniques: controller.insight.techniques,
          ),
          SizedBox(height: v.spacing.sm),
          if (view.progression != null)
            _ProgressionNote(progression: view.progression!),
          _StagedBpmRow(controller: controller, view: view),
          SizedBox(height: v.spacing.md),
          PrimaryActionButton(
            key: const Key('practice.startFocus'),
            label: context.l10n.startFocus,
            icon: Icons.play_arrow,
            onPressed: view.canStartFocus ? controller.startFocus : null,
          ),
        ],
      ],
    );
  }
}

class _ExerciseRow extends StatelessWidget {
  const _ExerciseRow({
    required this.exercise,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final PlannedExercise exercise;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final style =
        selected ? v.components.selectedExerciseRow : v.components.exerciseRow;

    final details = <String>[
      if (exercise.config.bpm != null) context.l10n.bpmValue(exercise.config.bpm!),
      if (exercise.config.focusTargetDuration != null)
        context.l10n.duration(exercise.config.focusTargetDuration!),
      if (exercise.config.tuningLabel != null) exercise.config.tuningLabel!,
    ];

    return Semantics(
      button: true,
      selected: selected,
      // Says what the tap will do, which is the part that was invisible.
      label: selected ? context.l10n.selectedNamed(exercise.name) : exercise.name,
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          // Short enough to feel instant, long enough to read as a change.
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
          padding: EdgeInsets.all(v.spacing.md),
          decoration: style.toDecoration(),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exercise.name, style: v.typography.bodyLarge),
                    if (details.isNotEmpty)
                      Text(details.join(' · '), style: v.typography.bodySmall),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle : Icons.circle_outlined,
                color: selected ? v.colors.selected : v.colors.unselected,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressionNote extends StatelessWidget {
  const _ProgressionNote({required this.progression});
  final ProgressionState progression;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final p = progression;

    final text = p.atTarget
        ? context.l10n.targetReached(p.currentBpm)
        : p.readyToAdvance
            ? context.l10n.cleanNext(p.consecutiveClean, p.cleanAttemptsRequired, p.currentBpm, p.recommendedNextBpm)
            : context.l10n.cleanAt(p.consecutiveClean, p.cleanAttemptsRequired, p.currentBpm);

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: Text(
        text,
        key: const Key('practice.progression'),
        style: v.typography.bodySmall.copyWith(color: v.colors.accent),
      ),
    );
  }
}

class _StagedBpmRow extends StatelessWidget {
  const _StagedBpmRow({required this.controller, required this.view});

  final PracticeSessionController controller;
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final bpm = view.stagedBpm;
    if (bpm == null) return const SizedBox.shrink();

    return Row(
      textDirection: TextDirection.ltr,
      children: [
        Text(context.l10n.bpm, style: v.typography.labelMedium),
        SizedBox(width: v.spacing.md),
        _StepButton(
          key: const Key('practice.bpmDown'),
          icon: Icons.remove,
          semanticLabel: context.l10n.tempoDown,
          onPressed: () => controller.setStagedBpm(bpm - 1),
        ),
        Expanded(
          child: Semantics(
            container: true,
            label: context.l10n.exerciseTempo,
            value: context.l10n.bpmSpoken(bpm),
            excludeSemantics: true,
            child: Text(
              '$bpm',
              key: const Key('practice.stagedBpm'),
              textAlign: TextAlign.center,
              style: v.typography.numericLarge,
            ),
          ),
        ),
        _StepButton(
          key: const Key('practice.bpmUp'),
          icon: Icons.add,
          semanticLabel: context.l10n.tempoUp,
          onPressed: () => controller.setStagedBpm(bpm + 1),
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    super.key,
  });

  final IconData icon;

  /// Icon-only, so the label has to come from somewhere.
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Semantics(
      button: true,
      label: semanticLabel,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          width: v.ergonomics.minTouchTarget,
          height: v.ergonomics.minTouchTarget,
          decoration: v.components.chip.toDecoration(),
          child: Icon(icon, color: v.colors.textPrimary),
        ),
      ),
    );
  }
}

class _FocusPanel extends StatelessWidget {
  const _FocusPanel({required this.view, required this.onFinish});

  final PracticeView view;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final focus = view.focus;
    final target = focus.targetDuration;

    return Container(
      key: const Key('practice.focusPanel'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.selectedCard.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            focus.selectedExerciseName ?? '',
            style: v.typography.headingSmall,
          ),
          if (target != null) ...[
            SizedBox(height: v.spacing.xs),
            Text(
              context.l10n.targetTime(context.l10n.duration(target)),
              style: v.typography.bodySmall,
            ),
          ],
          SizedBox(height: v.spacing.md),
          PrimaryActionButton(
            key: const Key('practice.finishFocus'),
            label: context.l10n.finishFocus,
            icon: Icons.stop,
            onPressed: onFinish,
          ),
        ],
      ),
    );
  }

}

class _RatingPrompt extends StatefulWidget {
  const _RatingPrompt({required this.controller});
  final PracticeSessionController controller;

  @override
  State<_RatingPrompt> createState() => _RatingPromptState();
}

class _RatingPromptState extends State<_RatingPrompt> {
  int? _quality;
  int? _fatigue;

  PracticeSessionController get controller => widget.controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final states = v.states;

    Widget option(String label, StatePresentation state, AttemptOutcome o) {
      return Expanded(
        child: Semantics(
          button: true,
          label: label,
          child: InkWell(
            key: Key('practice.rate.${o.name}'),
            onTap: () => controller.rateLastAttempt(
              o,
              qualityScore: _quality,
              fatigueRating: _fatigue,
            ),
            borderRadius: BorderRadius.circular(v.shapes.controlRadius),
            child: Container(
              // Icon AND label AND a bordered treatment. Colour is never the
              // only difference — this is judged in a dim room, at a glance,
              // holding a guitar.
              constraints: BoxConstraints(
                minHeight: v.ergonomics.minTouchTarget,
              ),
              padding: EdgeInsets.symmetric(vertical: v.spacing.xs),
              decoration: BoxDecoration(
                color: v.components.chip.background,
                borderRadius: BorderRadius.circular(v.shapes.controlRadius),
                border: Border.all(
                  color: state.color,
                  width: state.borderWidth,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(state.icon, color: state.color, size: 20),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: v.typography.labelMedium.copyWith(color: state.color),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    Widget row(List<Widget> children) => Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) SizedBox(width: v.spacing.sm),
              children[i],
            ],
          ],
        );

    return Container(
      key: const Key('practice.ratingPrompt'),
      margin: EdgeInsets.only(bottom: v.spacing.md),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.elevatedCard.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.howDidThatGo, style: v.typography.labelLarge),
          SizedBox(height: v.spacing.sm),
          // Two by two rather than four across: four labels on a narrow phone
          // leaves each one too cramped to read or to hit reliably.
          IntrinsicHeight(
            child: row([
              option(context.l10n.clean, states.clean, AttemptOutcome.clean),
              option(context.l10n.shaky, states.shaky, AttemptOutcome.shaky),
            ]),
          ),
          SizedBox(height: v.spacing.sm),
          IntrinsicHeight(
            child: row([
              option(context.l10n.failed, states.failed, AttemptOutcome.failed),
              // Skipping stores nothing, which is exactly what unrated means.
              option(context.l10n.skip, states.unrated, AttemptOutcome.unrated),
            ]),
          ),
          // Optional, never mandatory, and never a sequence of dialogs: one
          // row each, inline, and the outcome buttons still finish the job on
          // their own.
          if (controller.fields.qualityScore)
            _RatingScale(
              key: const Key('practice.quality'),
              label: context.l10n.quality,
              value: _quality,
              onChanged: (value) => setState(() => _quality = value),
            ),
          if (controller.fields.fatigueRating)
            _RatingScale(
              key: const Key('practice.fatigue'),
              label: context.l10n.fatigue,
              value: _fatigue,
              onChanged: (value) => setState(() => _fatigue = value),
            ),
        ],
      ),
    );
  }
}

/// A one-tap 1..5 scale. Tapping the chosen value again clears it.
class _RatingScale extends StatelessWidget {
  const _RatingScale({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Padding(
      padding: EdgeInsets.only(top: v.spacing.sm),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: Text(label, style: v.typography.bodySmall),
          ),
          for (var i = 1; i <= 5; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: value == i,
                label: '$label $i',
                child: InkWell(
                  key: Key('practice.${label.toLowerCase()}.$i'),
                  onTap: () => onChanged(value == i ? null : i),
                  child: Container(
                    height: v.ergonomics.minTouchTarget,
                    margin: EdgeInsetsDirectional.only(start: v.spacing.xs),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: value == i
                          ? v.colors.selected.withValues(alpha: 0.18)
                          : v.components.chip.background,
                      borderRadius:
                          BorderRadius.circular(v.shapes.controlRadius),
                      border: Border.all(
                        color: value == i
                            ? v.colors.selected
                            : v.colors.border,
                      ),
                    ),
                    child: Text('$i', style: v.typography.labelMedium),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Transport extends StatelessWidget {
  const _Transport({
    required this.view,
    required this.onTogglePause,
    required this.onPrevious,
    required this.onNext,
    required this.onEnd,
  });

  final PracticeView view;

  /// One control with two labels, never two independent buttons.
  final VoidCallback onTogglePause;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      color: v.colors.surface,
      padding: EdgeInsets.all(v.spacing.md),
      child: Column(
        children: [
          // Previous, pause and next keep their places in every language, as on
          // any player.
          Row(
            textDirection: TextDirection.ltr,
            children: [
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.previous'),
                  label: context.l10n.previous,
                  icon: Icons.skip_previous,
                  // Literally null at the first section, so there is nothing
                  // for a rapid tap to reach.
                  onPressed: view.canGoPrevious ? onPrevious : null,
                ),
              ),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.pause'),
                  label: view.isPaused ? context.l10n.resume : context.l10n.pause,
                  icon: view.isPaused ? Icons.play_arrow : Icons.pause,
                  onPressed: (view.isPaused ? view.canResume : view.canPause)
                      ? onTogglePause
                      : null,
                ),
              ),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.next'),
                  label: context.l10n.next,
                  icon: Icons.skip_next,
                  onPressed: view.canGoNext ? onNext : null,
                ),
              ),
            ],
          ),
          SizedBox(height: v.spacing.sm),
          // Full width and a full touch target: deliberately easy to hit
          // on purpose, and guarded by a confirmation against hitting it by
          // accident.
          SizedBox(
            width: double.infinity,
            height: v.ergonomics.minTouchTarget,
            child: TextButton(
              key: const Key('practice.end'),
              // Disabled the moment finishing starts, so a second tap cannot
              // begin a second completion.
              onPressed: view.canEnd ? onEnd : null,
              child: Text(
                view.isFinishing
                    ? context.l10n.finishing
                    : (view.endFailed ? context.l10n.retryEnd : context.l10n.endSession),
                style: v.typography.labelLarge.copyWith(
                  color: v.colors.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TransportButton extends StatelessWidget {
  const _TransportButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final enabled = onPressed != null;
    final style =
        enabled ? v.components.secondaryButton : v.components.disabledButton;

    return Semantics(
      button: true,
      // Reported disabled, not merely painted differently.
      enabled: enabled,
      label: label,
      child: InkWell(
        onTap: onPressed,
        child: Opacity(
          // The theme's disabled tokens carry the colours; this makes the
          // difference unmistakable rather than a subtle tint.
          opacity: enabled ? 1 : 0.4,
          child: Container(
            // At least this tall: large text needs more room.
            constraints: BoxConstraints(
              minHeight: v.ergonomics.primaryControlHeight,
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: style.background,
              borderRadius: BorderRadius.circular(style.radius),
              border: Border.all(
                color: style.borderColor,
                width: style.borderWidth,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: style.foreground, size: 22),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: v.typography.labelMedium
                        .copyWith(color: style.foreground),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// mm:ss, or h:mm:ss past an hour.
String formatClock(Duration duration) {
  final total = duration.isNegative ? Duration.zero : duration;
  final hours = total.inHours;
  final minutes = total.inMinutes.remainder(60);
  final seconds = total.inSeconds.remainder(60);

  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');
  return hours > 0 ? '$hours:$mm:$ss' : '$mm:$ss';
}
