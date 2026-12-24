import 'dart:async';

import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../../l10n/l10n.dart';
import '../../../theme/theme_adapter.dart';
import '../practice_session_controller.dart';

/// The metronome: its own tempo, its own on/off, always available.
///
/// Present and usable with nothing selected, in a section with no exercises,
/// and for an exercise that carries no BPM — the metronome is not owned by an
/// exercise.
class MetronomePanel extends StatelessWidget {
  const MetronomePanel({
    required this.controller,
    required this.view,
    super.key,
  });

  final PracticeSessionController controller;
  final PracticeView view;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final locked = view.isBpmLocked;
    final enabled = !locked && !view.isFinishing;

    return Container(
      key: const Key('practice.metronomePanel'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.card.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(context.l10n.metronome, style: v.typography.labelLarge),
              const Spacer(),
              if (view.metronomeState == MetronomeState.starting)
                Text(context.l10n.starting,
                    key: const Key('practice.metronome.starting'),
                    style: v.typography.labelMedium),
              if (view.metronomeState == MetronomeState.failed)
                Text(
                  context.l10n.couldntStart,
                  key: const Key('practice.metronome.failed'),
                  style: v.typography.labelMedium
                      .copyWith(color: v.colors.failure),
                ),
            ],
          ),
          SizedBox(height: v.spacing.sm),

          // The tempo, large enough to read at music-stand distance.
          Center(
            child: Semantics(
              container: true,
              label: context.l10n.metronomeTempo,
              value: context.l10n.bpmSpoken(view.metronomeBpm),
              enabled: enabled,
              excludeSemantics: true,
              child: Text(
                context.l10n.bpmValue(view.metronomeBpm),
                key: const Key('practice.metronome.bpm'),
                style: v.typography.numericLarge.copyWith(
                  color: enabled ? v.colors.textPrimary : v.colors.textDisabled,
                ),
              ),
            ),
          ),
          if (locked)
            Center(
              child: Text(
                context.l10n.lockedFocus,
                key: const Key('practice.metronome.locked'),
                style: v.typography.bodySmall,
              ),
            ),
          SizedBox(height: v.spacing.sm),

          // Three ways to the same value: minus, slider, plus. Slower stays on
          // the left in every language.
          Row(
            textDirection: TextDirection.ltr,
            children: [
              _HoldRepeatButton(
                key: const Key('practice.metronome.down'),
                icon: Icons.remove,
                semanticLabel: context.l10n.metronomeDown,
                enabled: enabled,
                onStep: () => controller.setMetronomeBpm(
                  view.metronomeBpm - 1,
                  commit: true,
                ),
                onRepeatStep: () =>
                    controller.setMetronomeBpm(controller.metronomeBpm - 1),
                onRepeatEnd: () => controller.setMetronomeBpm(
                  controller.metronomeBpm,
                  commit: true,
                ),
              ),
              Expanded(
                child: _BpmSlider(controller: controller, enabled: enabled),
              ),
              _HoldRepeatButton(
                key: const Key('practice.metronome.up'),
                icon: Icons.add,
                semanticLabel: context.l10n.metronomeUp,
                enabled: enabled,
                onStep: () => controller.setMetronomeBpm(
                  view.metronomeBpm + 1,
                  commit: true,
                ),
                onRepeatStep: () =>
                    controller.setMetronomeBpm(controller.metronomeBpm + 1),
                onRepeatEnd: () => controller.setMetronomeBpm(
                  controller.metronomeBpm,
                  commit: true,
                ),
              ),
            ],
          ),

          // The exercise's recommendation, offered rather than imposed.
          if (view.suggestedBpm != null && enabled) ...[
            SizedBox(height: v.spacing.xs),
            SizedBox(
              height: v.ergonomics.minTouchTarget,
              child: TextButton(
                key: const Key('practice.metronome.useSuggested'),
                onPressed: controller.useSuggestedBpm,
                child: Text(
                  context.l10n.useBpm(view.suggestedBpm!),
                  style:
                      v.typography.labelLarge.copyWith(color: v.colors.accent),
                ),
              ),
            ),
          ],

          SizedBox(height: v.spacing.xs),
          Material(
            type: MaterialType.transparency,
            child: SwitchListTile(
              key: const Key('practice.metronomeToggle'),
              contentPadding: EdgeInsets.zero,
              value: view.metronomeEnabled,
              onChanged: view.isFinishing
                  ? null
                  : controller.setMetronomeEnabled,
              title: Text(
                view.metronomeEnabled ? context.l10n.on : context.l10n.off,
                style: v.typography.labelLarge,
              ),
            ),
          ),
          if (controller.metronomeError != null)
            Text(
              context.l10n.term(controller.metronomeError!),
              key: const Key('practice.metronome.error'),
              style: v.typography.bodySmall.copyWith(color: v.colors.failure),
            ),
        ],
      ),
    );
  }
}

/// A tempo slider large enough to hit with a guitar in your hands.
class _BpmSlider extends StatelessWidget {
  const _BpmSlider({required this.controller, required this.enabled});

  final PracticeSessionController controller;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return SizedBox(
      height: v.ergonomics.minTouchTarget,
      child: Semantics(
        slider: true,
        enabled: enabled,
        label: context.l10n.metronomeTempo,
        value: context.l10n.bpmSpoken(controller.metronomeBpm),
        child: SliderTheme(
          data: SliderTheme.of(context).copyWith(
            // Deliberately chunky: a thin slider is unusable mid-practice.
            trackHeight: 10,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
            activeTrackColor: v.colors.accent,
            inactiveTrackColor: v.colors.border,
            thumbColor: enabled ? v.colors.accent : v.colors.textDisabled,
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Slider(
              key: const Key('practice.metronome.slider'),
              min: MetronomeBpm.min.toDouble(),
              max: MetronomeBpm.max.toDouble(),
              // Integer BPM only, and the range the engine validates against.
              divisions: MetronomeBpm.max - MetronomeBpm.min,
              value: controller.metronomeBpm
                  .clamp(MetronomeBpm.min, MetronomeBpm.max)
                  .toDouble(),
              // Live while dragging; the native update is coalesced.
              onChanged: enabled
                  ? (value) => controller.setMetronomeBpm(value.round())
                  : null,
              // The end of a drag is a boundary: push and persist for certain.
              onChangeEnd: enabled
                  ? (value) =>
                      controller.setMetronomeBpm(value.round(), commit: true)
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

/// A button that steps once on tap and repeats while held.
///
/// Owns its own timer and cancels it on release **and on disposal**, so no
/// repeat can outlive the control.
class _HoldRepeatButton extends StatefulWidget {
  const _HoldRepeatButton({
    required this.icon,
    required this.semanticLabel,
    required this.enabled,
    required this.onStep,
    required this.onRepeatStep,
    required this.onRepeatEnd,
    super.key,
  });

  final IconData icon;
  final String semanticLabel;
  final bool enabled;

  /// One deliberate press.
  final VoidCallback onStep;

  /// Each repeat while held — not persisted individually.
  final VoidCallback onRepeatStep;

  /// Called once when the finger lifts, to commit the final value.
  final VoidCallback onRepeatEnd;

  @override
  State<_HoldRepeatButton> createState() => _HoldRepeatButtonState();
}

class _HoldRepeatButtonState extends State<_HoldRepeatButton> {
  /// Long enough that an ordinary tap never starts repeating.
  static const _holdDelay = Duration(milliseconds: 450);
  static const _repeatInterval = Duration(milliseconds: 100);

  /// A modest floor: fast enough for big jumps, slow enough to stay controlled.
  static const _fastInterval = Duration(milliseconds: 45);
  static const _accelerateAfter = 15;

  Timer? _delay;
  Timer? _repeat;
  int _repeats = 0;
  bool _didRepeat = false;

  @override
  void dispose() {
    // The timer must never outlive the control.
    _stop(commit: false);
    super.dispose();
  }

  void _pressed() {
    if (!widget.enabled) return;

    // The first change is immediate, so a tap always does something.
    widget.onStep();
    _didRepeat = false;
    _repeats = 0;

    _delay?.cancel();
    _delay = Timer(_holdDelay, _beginRepeating);
  }

  void _beginRepeating() {
    if (!mounted || !widget.enabled) return;
    _didRepeat = true;
    _schedule(_repeatInterval);
  }

  void _schedule(Duration interval) {
    _repeat?.cancel();
    _repeat = Timer.periodic(interval, (_) {
      if (!mounted || !widget.enabled) {
        _stop(commit: false);
        return;
      }
      widget.onRepeatStep();
      _repeats++;
      if (_repeats == _accelerateAfter) _schedule(_fastInterval);
    });
  }

  void _stop({required bool commit}) {
    _delay?.cancel();
    _delay = null;
    _repeat?.cancel();
    _repeat = null;
    if (commit && _didRepeat) widget.onRepeatEnd();
    _didRepeat = false;
    _repeats = 0;
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final size = v.ergonomics.minTouchTarget;

    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      // A raw Listener rather than a GestureDetector: inside a scrollable the
      // tap recognizer competes with the list's drag and onTapDown is deferred
      // until the arena resolves, which makes press-and-hold start late or not
      // at all. Pointer events are not arbitrated, so the first step is always
      // immediate and the repeat always stops on release.
      child: Listener(
        onPointerDown: widget.enabled ? (_) => _pressed() : null,
        onPointerUp: (_) => _stop(commit: true),
        onPointerCancel: (_) => _stop(commit: true),
        child: Container(
          width: size,
          height: size,
          decoration: v.components.chip.toDecoration(),
          child: Icon(
            widget.icon,
            color:
                widget.enabled ? v.colors.textPrimary : v.colors.textDisabled,
          ),
        ),
      ),
    );
  }
}
