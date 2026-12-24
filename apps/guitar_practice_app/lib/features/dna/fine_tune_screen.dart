import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../theme/theme_adapter.dart';
import '../routines/widgets/discard_guard.dart';
import '../routines/widgets/routine_widgets.dart';
import 'dna_answers.dart';
import 'dna_controller.dart';
import 'widgets/dna_choice.dart';

/// The optional questions, on one page.
///
/// None of them is needed for a routine. Tapping a chosen answer again clears
/// it, so "not answered" is always reachable.
class FineTuneScreen extends StatefulWidget {
  const FineTuneScreen({required this.dna, required this.profile, super.key});

  final DnaController dna;
  final GuitarDNAProfile profile;

  @override
  State<FineTuneScreen> createState() => _FineTuneScreenState();
}

class _FineTuneScreenState extends State<FineTuneScreen> {
  late final DnaAnswers _answers = DnaAnswers.from(widget.profile);
  late final TextEditingController _song =
      TextEditingController(text: _answers.currentSong);
  bool _dirty = false;
  bool _isSaving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _dropUnsuitableWay();
  }

  @override
  void dispose() {
    _song.dispose();
    super.dispose();
  }

  void _change(VoidCallback change) => setState(() {
        change();
        _dropUnsuitableWay();
        _dirty = true;
      });

  /// Sore hands take speed bursts off the list, chosen or not.
  void _dropUnsuitableWay() {
    if (!_answers.offeredWays.contains(_answers.practiceWay)) {
      _answers.practiceWay = null;
    }
  }

  Future<void> _save() async {
    if (_isSaving) return;
    final song = _song.text.trim().replaceAll(RegExp(r'\s+'), ' ');
    _answers.currentSong = song.isEmpty ? null : song;
    setState(() {
      _isSaving = true;
      _error = null;
    });

    final saved = await widget.dna.saveAnswers(
      (id, nowUtc, createdAt) => _answers.toProfile(
        id: id,
        nowUtc: nowUtc,
        createdAtUtc: createdAt,
      ),
    );
    if (!mounted) return;
    if (saved != null) return Navigator.of(context).pop();
    setState(() {
      _isSaving = false;
      _error = widget.dna.error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    Widget tile(
      String key,
      String label, {
      required bool selected,
      required VoidCallback onTap,
      String? detail,
    }) =>
        Padding(
          padding: EdgeInsets.only(bottom: v.spacing.sm),
          child: DnaChoiceTile(
            key: Key('fine-tune.$key'),
            label: label,
            detail: detail,
            selected: selected,
            onTap: () => _change(onTap),
          ),
        );

    Widget heading(String text) => Padding(
          padding: EdgeInsets.only(top: v.spacing.lg, bottom: v.spacing.sm),
          child: Semantics(
            header: true,
            child: Text(text, style: v.typography.headingSmall),
          ),
        );

    return DiscardGuard(
      dirty: _dirty,
      title: 'Discard your changes?',
      child: Scaffold(
        backgroundColor: v.colors.canvas,
        appBar: AppBar(
          backgroundColor: v.colors.surface,
          title: Text('Fine-tune', style: v.typography.headingMedium),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  key: const Key('fine-tune.list'),
                  padding: EdgeInsets.all(v.spacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const DnaStepHeader(
                        title: 'How do you want to practise?',
                        subtitle: 'Everything on this page is optional. It '
                            'changes new routines, not saved ones.',
                      ),
                      tile(
                        'way.mix',
                        'Mix it for me',
                        selected: _answers.practiceWay == null,
                        onTap: () => _answers.practiceWay = null,
                      ),
                      for (final way in _answers.offeredWays)
                        tile(
                          'way.${way.name}',
                          way.label,
                          detail: '${way.description}\n${way.onRecord}',
                          selected: _answers.practiceWay == way,
                          onTap: () => _answers.practiceWay =
                              _answers.practiceWay == way ? null : way,
                        ),
                      heading('What usually goes wrong?'),
                      for (final problem in PracticeProblem.values)
                        tile(
                          'problem.${problem.name}',
                          problem.label,
                          selected: _answers.problem == problem,
                          onTap: () => _answers.problem =
                              _answers.problem == problem ? null : problem,
                        ),
                      heading('Is anything coming up?'),
                      for (final event in ComingUp.values)
                        tile(
                          'coming-up.${event.name}',
                          event.label,
                          selected: _answers.comingUp == event,
                          onTap: () => _answers.comingUp =
                              _answers.comingUp == event ? null : event,
                        ),
                      heading('Which song are you learning?'),
                      TextField(
                        key: const Key('fine-tune.song'),
                        controller: _song,
                        maxLength: GuitarDNAProfile.maxSongLength,
                        textInputAction: TextInputAction.done,
                        onChanged: (_) => setState(() => _dirty = true),
                        decoration: InputDecoration(
                          labelText: 'Song name',
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(v.shapes.inputRadius),
                          ),
                        ),
                      ),
                      heading('How are your hands?'),
                      tile(
                        'hands.break',
                        "I'm back after a break",
                        selected: _answers.backAfterBreak,
                        onTap: () =>
                            _answers.backAfterBreak = !_answers.backAfterBreak,
                      ),
                      tile(
                        'hands.stretches',
                        'Wide stretches bother me',
                        selected: _answers.stretchesBother,
                        onTap: () => _answers.stretchesBother =
                            !_answers.stretchesBother,
                      ),
                      Text(
                        'If playing hurts, stop and ask a doctor or a teacher.',
                        style: v.typography.bodyMedium
                            .copyWith(color: v.colors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                color: v.colors.surface,
                padding: EdgeInsets.all(v.spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_error != null)
                      Padding(
                        padding: EdgeInsets.only(bottom: v.spacing.sm),
                        child: Text(
                          _error!,
                          key: const Key('fine-tune.error'),
                          style: v.typography.bodyMedium
                              .copyWith(color: v.colors.failure),
                        ),
                      ),
                    PrimaryActionButton(
                      key: const Key('fine-tune.save'),
                      label: 'Save',
                      icon: Icons.check,
                      onPressed: _isSaving ? null : _save,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
