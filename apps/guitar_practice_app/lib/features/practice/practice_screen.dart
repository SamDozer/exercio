import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../theme/theme_adapter.dart';
import '../../theme/widgets/themed_progress.dart';
import '../routines/widgets/routine_widgets.dart';
import 'practice_plan.dart';
import 'practice_session_controller.dart';
import 'session_summary_screen.dart';

/// The practice screen.
///
/// Renders derived state and dispatches intent. It contains **no timing
/// logic**: every duration comes from `practice_core` via the controller.
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({required this.controller, super.key});

  final PracticeSessionController controller;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  PracticeSessionController get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    _controller.startSession();
  }

  Future<void> _end() async {
    await _controller.endSession();
    if (!mounted) return;

    final summary = _controller.summary;
    if (summary == null) return;

    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SessionSummaryScreen(summary: summary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return PopScope(
      canPop: false,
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
                        SizedBox(height: v.spacing.md),
                        _SectionTimer(view: view),
                        SizedBox(height: v.spacing.md),
                        _ProgressBlock(view: view),
                        SizedBox(height: v.spacing.lg),
                        if (view.isFocusActive)
                          _FocusPanel(
                            view: view,
                            onFinish: _controller.finishFocus,
                          )
                        else ...[
                          if (_controller.awaitingRating != null)
                            _RatingPrompt(controller: _controller),
                          if (view.hasExercises)
                            _ExercisePanel(controller: _controller, view: view)
                          else
                            _SimpleModeNote(),
                        ],
                        SizedBox(height: v.spacing.lg),
                        _MetronomePanel(controller: _controller, view: view),
                      ],
                    ),
                  ),
                  _Transport(
                    view: view,
                    onPause: _controller.pause,
                    onResume: _controller.resume,
                    onPrevious: _controller.previousSection,
                    onNext: _controller.nextSection,
                    onEnd: _end,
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
        Row(
          children: [
            Expanded(
              child: Text(
                view.sectionName,
                key: const Key('practice.sectionName'),
                style: v.typography.displayMedium,
              ),
            ),
            Text(
              '${view.sectionIndex + 1}/${view.sectionCount}',
              style: v.typography.numericMedium,
            ),
          ],
        ),
        if (view.isPaused)
          Padding(
            padding: EdgeInsets.only(top: v.spacing.xs),
            child: Text(
              'PAUSED',
              key: const Key('practice.paused'),
              style: v.typography.labelLarge.copyWith(color: v.colors.warning),
            ),
          ),
      ],
    );
  }
}

class _SectionTimer extends StatelessWidget {
  const _SectionTimer({required this.view});
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final t = v.timer;

    return Container(
      key: const Key('practice.timer'),
      padding: t.padding,
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(t.radius),
        border: Border.all(color: t.borderColor, width: t.borderWidth),
        boxShadow: t.hasGlow
            ? [BoxShadow(color: t.glowColor!, blurRadius: t.glowRadius)]
            : null,
      ),
      child: Column(
        children: [
          FittedBox(
            child: Text(
              formatClock(view.sectionElapsed),
              style: v.typography.timerLarge.copyWith(
                color: view.isOverrunning ? v.colors.warning : t.primaryColor,
              ),
            ),
          ),
          SizedBox(height: v.spacing.xs),
          Text(
            view.isOverrunning
                ? 'over by ${formatClock(view.sectionOverrun)} · '
                    'planned ${formatDuration(view.sectionPlanned)}'
                : '${formatClock(view.sectionRemaining)} left · '
                    'planned ${formatDuration(view.sectionPlanned)}',
            key: const Key('practice.sectionRemaining'),
            style: v.typography.labelMedium.copyWith(color: t.secondaryColor),
          ),
        ],
      ),
    );
  }
}

class _ProgressBlock extends StatelessWidget {
  const _ProgressBlock({required this.view});
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Session', style: v.typography.labelMedium),
            Text(
              '${formatClock(view.sessionElapsed)} of '
              '${formatDuration(view.sessionPlanned)}',
              key: const Key('practice.sessionElapsed'),
              style: v.typography.labelMedium,
            ),
          ],
        ),
        SizedBox(height: v.spacing.xs),
        ThemedProgress(
          key: const Key('practice.sessionProgress'),
          value: view.sessionProgress,
          tokens: v.progress,
          color: v.progress.sessionColor,
        ),
        SizedBox(height: v.spacing.sm),
        ThemedProgress(
          key: const Key('practice.sectionProgress'),
          value: view.sectionProgress,
          tokens: v.progress,
          color: v.progress.sectionColor,
        ),
        if (view.nextSectionName != null) ...[
          SizedBox(height: v.spacing.sm),
          Text('Next: ${view.nextSectionName}', style: v.typography.bodySmall),
        ],
      ],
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
        'Just play. Use Next when you are ready to move on.',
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
        Text('Exercises', style: v.typography.headingSmall),
        SizedBox(height: v.spacing.sm),
        for (final exercise in view.exercises)
          Padding(
            padding: EdgeInsets.only(bottom: v.spacing.sm),
            child: _ExerciseRow(
              key: Key('practice.exercise.${exercise.id}'),
              exercise: exercise,
              selected: exercise.id == selectedId,
              // Selecting is inert: it stages values and starts nothing.
              onTap: () => controller.selectExercise(exercise),
            ),
          ),
        if (view.hasSelection) ...[
          SizedBox(height: v.spacing.sm),
          if (view.progression != null)
            _ProgressionNote(progression: view.progression!),
          _StagedBpmRow(controller: controller, view: view),
          SizedBox(height: v.spacing.md),
          PrimaryActionButton(
            key: const Key('practice.startFocus'),
            label: 'Start Focus',
            icon: Icons.play_arrow,
            onPressed: controller.startFocus,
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
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final style =
        selected ? v.components.selectedExerciseRow : v.components.exerciseRow;

    final details = <String>[
      if (exercise.config.bpm != null) '${exercise.config.bpm} BPM',
      if (exercise.config.focusTargetDuration != null)
        formatDuration(exercise.config.focusTargetDuration!),
      if (exercise.config.tuningLabel != null) exercise.config.tuningLabel!,
    ];

    return InkWell(
      onTap: onTap,
      child: Container(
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
            if (selected)
              Icon(Icons.check_circle, color: v.colors.selected, size: 22),
          ],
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
        ? 'Target reached — ${p.currentBpm} BPM'
        : p.readyToAdvance
            ? '${p.consecutiveClean}/${p.cleanAttemptsRequired} clean at '
                '${p.currentBpm} · next ${p.recommendedNextBpm} BPM'
            : '${p.consecutiveClean}/${p.cleanAttemptsRequired} clean at '
                '${p.currentBpm} BPM';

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
      children: [
        Text('BPM', style: v.typography.labelMedium),
        SizedBox(width: v.spacing.md),
        _StepButton(
          key: const Key('practice.bpmDown'),
          icon: Icons.remove,
          onPressed: () => controller.setStagedBpm(bpm - 1),
        ),
        Expanded(
          child: Text(
            '$bpm',
            key: const Key('practice.stagedBpm'),
            textAlign: TextAlign.center,
            style: v.typography.numericLarge,
          ),
        ),
        _StepButton(
          key: const Key('practice.bpmUp'),
          icon: Icons.add,
          onPressed: () => controller.setStagedBpm(bpm + 1),
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onPressed, super.key});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return InkWell(
      onTap: onPressed,
      child: Container(
        width: v.ergonomics.minTouchTarget,
        height: v.ergonomics.minTouchTarget,
        decoration: v.components.chip.toDecoration(),
        child: Icon(icon, color: v.colors.textPrimary),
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
          SizedBox(height: v.spacing.sm),
          Center(
            child: Text(
              formatClock(view.focusElapsed),
              key: const Key('practice.focusElapsed'),
              style: v.typography.numericLarge,
            ),
          ),
          if (target != null)
            Center(
              child: Text(
                'target ${formatDuration(target)}',
                style: v.typography.bodySmall,
              ),
            ),
          SizedBox(height: v.spacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (focus.stagedBpm != null)
                Text('${focus.stagedBpm} BPM',
                    style: v.typography.labelMedium),
              if (focus.tuningLabel != null) ...[
                SizedBox(width: v.spacing.md),
                Text(focus.tuningLabel!, style: v.typography.labelMedium),
              ],
            ],
          ),
          SizedBox(height: v.spacing.md),
          PrimaryActionButton(
            key: const Key('practice.finishFocus'),
            label: 'Finish Focus',
            icon: Icons.stop,
            onPressed: onFinish,
          ),
        ],
      ),
    );
  }

}

class _RatingPrompt extends StatelessWidget {
  const _RatingPrompt({required this.controller});
  final PracticeSessionController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final states = v.states;

    Widget option(String label, IconData icon, Color color, AttemptOutcome o) {
      return Expanded(
        child: Padding(
          padding: EdgeInsets.only(right: v.spacing.xs),
          child: InkWell(
            key: Key('practice.rate.${o.name}'),
            onTap: () => controller.rateLastAttempt(o),
            child: Container(
              height: v.ergonomics.minTouchTarget,
              decoration: BoxDecoration(
                color: v.components.chip.background,
                borderRadius: BorderRadius.circular(v.shapes.controlRadius),
                border: Border.all(color: color),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: color, size: 18),
                  Text(
                    label,
                    style: v.typography.labelMedium.copyWith(color: color),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      key: const Key('practice.ratingPrompt'),
      margin: EdgeInsets.only(bottom: v.spacing.md),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.elevatedCard.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('How did that go?', style: v.typography.labelLarge),
          SizedBox(height: v.spacing.sm),
          Row(
            children: [
              option('Clean', states.clean.icon, states.clean.color,
                  AttemptOutcome.clean),
              option('Shaky', states.shaky.icon, states.shaky.color,
                  AttemptOutcome.shaky),
              option('Failed', states.failed.icon, states.failed.color,
                  AttemptOutcome.failed),
              // Skipping stores nothing, which is exactly what unrated means.
              option('Skip', states.unrated.icon, states.unrated.color,
                  AttemptOutcome.unrated),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetronomePanel extends StatelessWidget {
  const _MetronomePanel({required this.controller, required this.view});

  final PracticeSessionController controller;
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
      decoration: v.components.card.toDecoration(),
      child: SwitchListTile(
        key: const Key('practice.metronomeToggle'),
        contentPadding: EdgeInsets.zero,
        value: view.metronomeEnabled,
        onChanged: controller.setMetronomeEnabled,
        title: Text('Metronome', style: v.typography.labelLarge),
        subtitle: Text(
          view.stagedBpm == null
              ? 'Select an exercise with a tempo'
              : '${view.stagedBpm} BPM',
          style: v.typography.bodySmall,
        ),
      ),
    );
  }
}

class _Transport extends StatelessWidget {
  const _Transport({
    required this.view,
    required this.onPause,
    required this.onResume,
    required this.onPrevious,
    required this.onNext,
    required this.onEnd,
  });

  final PracticeView view;
  final VoidCallback onPause;
  final VoidCallback onResume;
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
          Row(
            children: [
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.previous'),
                  label: 'Previous',
                  icon: Icons.skip_previous,
                  onPressed: view.sectionIndex == 0 ? null : onPrevious,
                ),
              ),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.pause'),
                  label: view.isPaused ? 'Resume' : 'Pause',
                  icon: view.isPaused ? Icons.play_arrow : Icons.pause,
                  onPressed: view.isPaused ? onResume : onPause,
                ),
              ),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.next'),
                  label: 'Next',
                  icon: Icons.skip_next,
                  onPressed: onNext,
                ),
              ),
            ],
          ),
          SizedBox(height: v.spacing.sm),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              key: const Key('practice.end'),
              onPressed: onEnd,
              child: Text(
                'End session',
                style: v.typography.labelMedium.copyWith(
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

    return InkWell(
      onTap: onPressed,
      child: Container(
        height: v.ergonomics.primaryControlHeight,
        decoration: BoxDecoration(
          color: style.background,
          borderRadius: BorderRadius.circular(style.radius),
          border: Border.all(color: style.borderColor, width: style.borderWidth),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: style.foreground, size: 22),
            Text(
              label,
              style: v.typography.labelMedium.copyWith(color: style.foreground),
            ),
          ],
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
