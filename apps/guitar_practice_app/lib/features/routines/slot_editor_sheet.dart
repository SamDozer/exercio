import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import 'routine_validation.dart';
import 'widgets/discard_guard.dart';
import 'widgets/routine_widgets.dart';

/// Common tunings offered as chips. Free text remains available — tuning is
/// opaque descriptive metadata and the app never parses it.
const List<String> kTuningPresets = [
  'Standard',
  'Drop D',
  'D Standard',
  'Open G',
  'D A D G A D',
];

typedef SlotSaveCallback = Future<void> Function({
  int? bpmOverride,
  Duration? focusTargetDuration,
  String? tuningOverride,
  TempoProgressionPolicy? progressionOverride,
});

/// Edits one exercise placement.
///
/// Basic settings are always visible; progression sits behind an expander, so
/// the common case stays a three-field form.
class SlotEditorSheet extends StatefulWidget {
  const SlotEditorSheet({
    required this.exercise,
    required this.slot,
    required this.onSave,
    super.key,
  });

  final Exercise exercise;
  final ExerciseSlot slot;
  final SlotSaveCallback onSave;

  @override
  State<SlotEditorSheet> createState() => _SlotEditorSheetState();
}

class _SlotEditorSheetState extends State<SlotEditorSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _bpm =
      TextEditingController(text: widget.slot.bpmOverride?.toString() ?? '');
  late final TextEditingController _focusMinutes = TextEditingController(
    text: widget.slot.focusTargetDuration?.inMinutes.toString() ?? '',
  );
  late final TextEditingController _tuning =
      TextEditingController(text: widget.slot.tuningOverride ?? '');

  late final TextEditingController _startBpm = TextEditingController(
    text: widget.slot.progressionOverride?.startBpm.toString() ?? '',
  );
  late final TextEditingController _targetBpm = TextEditingController(
    text: widget.slot.progressionOverride?.targetBpm.toString() ?? '',
  );
  late final TextEditingController _incrementBpm = TextEditingController(
    text: widget.slot.progressionOverride?.incrementBpm.toString() ?? '',
  );
  late final TextEditingController _cleanAttempts = TextEditingController(
    text: widget.slot.progressionOverride?.cleanAttemptsRequired.toString() ??
        '',
  );

  late bool _progressionEnabled = widget.slot.progressionOverride != null;
  String? _progressionError;

  late final List<TextEditingController> _fields = [
    _bpm,
    _focusMinutes,
    _tuning,
    _startBpm,
    _targetBpm,
    _incrementBpm,
    _cleanAttempts,
  ];

  /// Everything the sheet can change, to tell whether anything was.
  String get _contents =>
      [_progressionEnabled, for (final field in _fields) field.text].join('\n');

  late final String _opened;

  @override
  void initState() {
    super.initState();
    _opened = _contents;
  }

  @override
  void dispose() {
    for (final controller in _fields) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    TempoProgressionPolicy? progression;
    if (_progressionEnabled) {
      final error = RoutineValidation.progression(
        startBpm: _startBpm.text,
        targetBpm: _targetBpm.text,
        incrementBpm: _incrementBpm.text,
        cleanAttempts: _cleanAttempts.text,
      );
      if (error != null) {
        setState(() => _progressionError = error);
        return;
      }
      progression = RoutineValidation.buildProgression(
        startBpm: _startBpm.text,
        targetBpm: _targetBpm.text,
        incrementBpm: _incrementBpm.text,
        cleanAttempts: _cleanAttempts.text,
      );
    }

    final minutes = int.tryParse(_focusMinutes.text.trim());

    await widget.onSave(
      bpmOverride: int.tryParse(_bpm.text.trim()),
      focusTargetDuration: minutes == null ? null : Duration(minutes: minutes),
      tuningOverride:
          _tuning.text.trim().isEmpty ? null : _tuning.text.trim(),
      progressionOverride: progression,
    );

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final defaults = widget.exercise;

    return ListenableBuilder(
      listenable: Listenable.merge(_fields),
      builder: (context, child) => DiscardGuard(
        dirty: _contents != _opened,
        title: context.l10n.discardTyped,
        child: child!,
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: v.spacing.md,
            right: v.spacing.md,
            top: v.spacing.md,
            bottom: MediaQuery.of(context).viewInsets.bottom + v.spacing.md,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(defaults.name, style: v.typography.headingSmall),
                  SizedBox(height: v.spacing.xs),
                  Text(
                    context.l10n.slotHelp,
                    style: v.typography.bodySmall,
                  ),
                  SizedBox(height: v.spacing.lg),

                  _Field(
                    key: const Key('slot.bpm'),
                    controller: _bpm,
                    label: context.l10n.bpm,
                    hint: defaults.defaultBpm == null
                        ? context.l10n.notSet
                        : context.l10n.defaultValue('${defaults.defaultBpm}'),
                    keyboardType: TextInputType.number,
                    validator: RoutineValidation.optionalBpm,
                  ),
                  SizedBox(height: v.spacing.md),

                  _Field(
                    key: const Key('slot.focus'),
                    controller: _focusMinutes,
                    label: context.l10n.focusMinutes,
                    hint: defaults.defaultFocusDuration == null
                        ? context.l10n.optional
                        : context.l10n.defaultValue('${defaults.defaultFocusDuration!.inMinutes}'),
                    keyboardType: TextInputType.number,
                    validator: RoutineValidation.optionalMinutes,
                  ),
                  SizedBox(height: v.spacing.md),

                  _Field(
                    key: const Key('slot.tuning'),
                    controller: _tuning,
                    label: context.l10n.tuning,
                    hint: defaults.defaultTuningLabel ?? context.l10n.optional,
                  ),
                  SizedBox(height: v.spacing.sm),
                  Wrap(
                    spacing: v.spacing.xs,
                    children: [
                      for (final preset in kTuningPresets)
                        ActionChip(
                          key: Key('tuning.$preset'),
                          label: Text(preset, style: v.typography.labelMedium),
                          backgroundColor: v.components.chip.background,
                          onPressed: () => setState(() => _tuning.text = preset),
                        ),
                    ],
                  ),
                  SizedBox(height: v.spacing.lg),

                  // Progressive disclosure: the advanced case stays collapsed.
                  SwitchListTile(
                    key: const Key('slot.progressionToggle'),
                    contentPadding: EdgeInsets.zero,
                    value: _progressionEnabled,
                    onChanged: (value) => setState(() {
                      _progressionEnabled = value;
                      _progressionError = null;
                    }),
                    title: Text(
                      context.l10n.tempoProgression,
                      style: v.typography.labelLarge,
                    ),
                    subtitle: Text(
                      context.l10n.tempoProgressionDetail,
                      style: v.typography.bodySmall,
                    ),
                  ),

                  if (_progressionEnabled) ...[
                    SizedBox(height: v.spacing.sm),
                    _Field(
                      key: const Key('slot.startBpm'),
                      controller: _startBpm,
                      label: context.l10n.startBpm,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: v.spacing.sm),
                    _Field(
                      key: const Key('slot.targetBpm'),
                      controller: _targetBpm,
                      label: context.l10n.targetBpm,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: v.spacing.sm),
                    _Field(
                      key: const Key('slot.incrementBpm'),
                      controller: _incrementBpm,
                      label: context.l10n.increaseBy,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: v.spacing.sm),
                    _Field(
                      key: const Key('slot.cleanAttempts'),
                      controller: _cleanAttempts,
                      label: context.l10n.afterClean,
                      keyboardType: TextInputType.number,
                    ),
                    if (_progressionError != null) ...[
                      SizedBox(height: v.spacing.sm),
                      Text(
                        context.l10n.term(_progressionError!),
                        key: const Key('slot.progressionError'),
                        style: v.typography.bodySmall.copyWith(
                          color: v.colors.failure,
                        ),
                      ),
                    ],
                  ],

                  SizedBox(height: v.spacing.xl),
                  PrimaryActionButton(
                    key: const Key('slot.save'),
                    label: context.l10n.save,
                    onPressed: _save,
                  ),
                  SizedBox(height: v.spacing.sm),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType,
    this.validator,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: v.typography.bodyLarge,
      validator: (value) {
        final problem = validator?.call(value);
        return problem == null ? null : context.l10n.term(problem);
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: v.typography.labelMedium,
        hintStyle: v.typography.bodySmall,
        filled: true,
        fillColor: v.components.input.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(v.shapes.inputRadius),
        ),
      ),
    );
  }
}
