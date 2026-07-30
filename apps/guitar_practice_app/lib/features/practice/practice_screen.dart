import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../runtime/screen_wake.dart';
import '../../theme/theme_adapter.dart';
import '../../theme/tokens/component_tokens.dart';
import '../../theme/widgets/themed_progress.dart';
import '../routines/widgets/routine_widgets.dart';
import 'practice_plan.dart';
import 'practice_session_controller.dart';
import 'session_summary_screen.dart';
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

  @override
  void initState() {
    super.initState();
    _controller.startSession();
    // Acquired here and released in dispose, so the wake request cannot
    // outlive the screen that needs it — not while editing, not in history,
    // and not after the summary.
    if (widget.keepScreenAwake) widget.screenWake.acquire();
  }

  @override
  void dispose() {
    // Unconditional: releasing something never acquired is a no-op, and that
    // is cheaper than trusting a flag to still be true.
    widget.screenWake.release();
    // This screen is the controller's last owner — the launcher builds it for
    // this route and nothing outlives it. Without this the 1 Hz ticker would
    // keep running after the route is gone.
    _controller.dispose();
    super.dispose();
  }

  Future<void> _end() async {
    await _controller.endSession();
    await widget.screenWake.release();
    if (!mounted) return;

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
    // One confirmation at a time, and none once finishing has begun: a double
    // tap or a back gesture during the dialog must not start a second end.
    if (_confirmingEnd || _controller.isFinishing) return;
    _confirmingEnd = true;
    try {
      await _runConfirmEnd();
    } finally {
      _confirmingEnd = false;
    }
  }

  bool _confirmingEnd = false;

  Future<void> _runConfirmEnd() async {
    final confirmed = await confirmDestructive(
      context,
      title: 'End this session?',
      message: 'Everything practised so far is saved to history. '
          'The session cannot be resumed.',
      confirmLabel: 'End session',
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
                        SizedBox(height: v.spacing.md),
                        _SectionTimer(view: view),
                        SizedBox(height: v.spacing.md),
                        _ProgressBlock(view: view),
                        SizedBox(height: v.spacing.lg),
                        if (view.isFinishing)
                          _FinishingNote()
                        else if (view.isFocusActive)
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
                        MetronomePanel(controller: _controller, view: view),
                      ],
                    ),
                  ),
                  _Transport(
                    view: view,
                    onPause: _controller.pause,
                    onResume: _controller.resume,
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
          // FittedBox, not a fixed size: the timer is the one thing that must
          // stay readable at music-stand distance on any width, and it must
          // still fit when the user has scaled their text up.
          Semantics(
            // Announced as speech, not as "12:34" read digit by digit.
            // `excludeSemantics` only takes effect on a container node.
            container: true,
            label: 'Section time ${spokenClock(view.sectionElapsed)}',
            excludeSemantics: true,
            child: FittedBox(
              child: Text(
                formatClock(view.sectionElapsed),
                style: v.typography.timerLarge.copyWith(
                  color: view.isOverrunning ? v.colors.warning : t.primaryColor,
                ),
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
            // Flexible, because on a narrow phone with a long planned total
            // this pair is a few pixels wider than the screen. Secondary
            // information gives way rather than overflowing.
            Flexible(
              child: Text(
                '${formatClock(view.sessionElapsed)} of '
                '${formatDuration(view.sessionPlanned)}',
                key: const Key('practice.sessionElapsed'),
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
                style: v.typography.labelMedium,
              ),
            ),
          ],
        ),
        SizedBox(height: v.spacing.xs),
        Semantics(
          label: 'Session progress',
          value: '${(view.sessionProgress * 100).round()} percent',
          child: ThemedProgress(
            key: const Key('practice.sessionProgress'),
            value: view.sessionProgress,
            tokens: v.progress,
            color: v.progress.sessionColor,
          ),
        ),
        SizedBox(height: v.spacing.sm),
        Semantics(
          label: 'Section progress',
          value: '${(view.sectionProgress * 100).round()} percent',
          child: ThemedProgress(
            key: const Key('practice.sectionProgress'),
            value: view.sectionProgress,
            tokens: v.progress,
            color: v.progress.sectionColor,
          ),
        ),
        if (view.nextSectionName != null) ...[
          SizedBox(height: v.spacing.sm),
          Text('Next: ${view.nextSectionName}', style: v.typography.bodySmall),
        ],
      ],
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
              'Finishing session…',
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
            onPressed: view.isFinishing ? null : controller.startFocus,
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
          semanticLabel: 'Decrease exercise tempo',
          onPressed: () => controller.setStagedBpm(bpm - 1),
        ),
        Expanded(
          child: Semantics(
            container: true,
            label: 'Exercise tempo',
            value: '$bpm beats per minute',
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
          semanticLabel: 'Increase exercise tempo',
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

    Widget option(String label, StatePresentation state, AttemptOutcome o) {
      return Expanded(
        child: Semantics(
          button: true,
          label: label,
          child: InkWell(
            key: Key('practice.rate.${o.name}'),
            onTap: () => controller.rateLastAttempt(o),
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
          Text('How did that go?', style: v.typography.labelLarge),
          SizedBox(height: v.spacing.sm),
          // Two by two rather than four across: four labels on a narrow phone
          // leaves each one too cramped to read or to hit reliably.
          IntrinsicHeight(
            child: row([
              option('Clean', states.clean, AttemptOutcome.clean),
              option('Shaky', states.shaky, AttemptOutcome.shaky),
            ]),
          ),
          SizedBox(height: v.spacing.sm),
          IntrinsicHeight(
            child: row([
              option('Failed', states.failed, AttemptOutcome.failed),
              // Skipping stores nothing, which is exactly what unrated means.
              option('Skip', states.unrated, AttemptOutcome.unrated),
            ]),
          ),
        ],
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
                  onPressed: view.isFinishing || view.sectionIndex == 0
                      ? null
                      : onPrevious,
                ),
              ),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.pause'),
                  label: view.isPaused ? 'Resume' : 'Pause',
                  icon: view.isPaused ? Icons.play_arrow : Icons.pause,
                  onPressed: view.isFinishing
                      ? null
                      : (view.isPaused ? onResume : onPause),
                ),
              ),
              SizedBox(width: v.spacing.sm),
              Expanded(
                child: _TransportButton(
                  key: const Key('practice.next'),
                  label: 'Next',
                  icon: Icons.skip_next,
                  onPressed: view.isFinishing ? null : onNext,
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
              onPressed: view.isFinishing ? null : onEnd,
              child: Text(
                view.isFinishing ? 'Finishing…' : 'End session',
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

/// The same time a screen reader can actually say.
///
/// "12:34" is announced as ambiguous digits; "12 minutes 34 seconds" is not.
String spokenClock(Duration duration) {
  final total = duration.isNegative ? Duration.zero : duration;
  final hours = total.inHours;
  final minutes = total.inMinutes.remainder(60);
  final seconds = total.inSeconds.remainder(60);

  return [
    if (hours > 0) '$hours hour${hours == 1 ? '' : 's'}',
    if (minutes > 0) '$minutes minute${minutes == 1 ? '' : 's'}',
    '$seconds second${seconds == 1 ? '' : 's'}',
  ].join(' ');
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
