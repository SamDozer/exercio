import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import 'dna_answers.dart';
import 'widgets/dna_choice.dart';

/// The questions, about one per screen.
///
/// Answers are preserved when moving back, and only the ones a routine can do
/// without may be skipped. The whole flow is
/// abandonable at any point: closing it saves nothing.
class DnaOnboardingScreen extends StatefulWidget {
  const DnaOnboardingScreen({this.initial, super.key});

  /// Existing answers, when the player is editing rather than starting.
  final DnaAnswers? initial;

  @override
  State<DnaOnboardingScreen> createState() => _DnaOnboardingScreenState();
}

class _DnaOnboardingScreenState extends State<DnaOnboardingScreen> {
  late final DnaAnswers _answers = widget.initial ?? DnaAnswers();
  int _step = 0;

  static const int _stepCount = 10;

  /// Whether the current step has the answer it needs to move on.
  ///
  /// The rest are optional: a player with no guitar hero still deserves a
  /// routine.
  bool get _canAdvance => switch (_step) {
        0 => _answers.mission != null,
        5 => _answers.experience != null,
        7 => _answers.weakness != null,
        9 => _answers.dreamSkill != null,
        _ => true,
      };

  void _next() {
    if (!_canAdvance) return;
    if (_step == _stepCount - 1) {
      Navigator.of(context).pop(_answers);
      return;
    }
    setState(() => _step++);
  }

  void _back() {
    if (_step == 0) {
      Navigator.of(context).pop();
      return;
    }
    // The answers object is never rebuilt, so going back cannot lose one.
    setState(() => _step--);
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: v.colors.canvas,
        appBar: AppBar(
          backgroundColor: v.colors.surface,
          leading: IconButton(
            key: const Key('dna.back'),
            icon: const Icon(Icons.arrow_back),
            onPressed: _back,
            tooltip: _step == 0 ? context.l10n.cancel : context.l10n.back,
          ),
          title: Text('Guitar DNA', style: v.typography.headingMedium),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: v.spacing.md),
              child: Center(
                child: Semantics(
                  label: context.l10n.questionOf(_step + 1, _stepCount),
                  excludeSemantics: true,
                  container: true,
                  child: Text(
                    '${_step + 1} / $_stepCount',
                    textDirection: TextDirection.ltr,
                    style: v.typography.labelMedium
                        .copyWith(color: v.colors.textSecondary),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              LinearProgressIndicator(
                key: const Key('dna.progress'),
                value: (_step + 1) / _stepCount,
                backgroundColor: v.colors.surface,
                color: v.colors.primary,
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: ValueKey('dna.step.$_step'),
                  padding: EdgeInsets.all(v.spacing.md),
                  child: _buildStep(),
                ),
              ),
              _Footer(
                canAdvance: _canAdvance,
                isLast: _step == _stepCount - 1,
                onNext: _next,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep() => switch (_step) {
        0 => _MissionStep(answers: _answers, onChanged: _refresh),
        1 => _GuitarStep(answers: _answers, onChanged: _refresh),
        2 => _InspirationStep(answers: _answers, onChanged: _refresh),
        3 => _TraitStep(answers: _answers, onChanged: _refresh),
        4 => _TimeStep(answers: _answers, onChanged: _refresh),
        5 => _ExperienceStep(answers: _answers, onChanged: _refresh),
        6 => _SkillStep(answers: _answers, onChanged: _refresh),
        7 => _WeaknessStep(answers: _answers, onChanged: _refresh),
        8 => _StyleStep(answers: _answers, onChanged: _refresh),
        _ => _DreamStep(answers: _answers, onChanged: _refresh),
      };

  void _refresh() => setState(() {});
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.canAdvance,
    required this.isLast,
    required this.onNext,
  });

  final bool canAdvance;
  final bool isLast;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      width: double.infinity,
      color: v.colors.surface,
      padding: EdgeInsets.all(v.spacing.md),
      child: SizedBox(
        height: v.ergonomics.primaryControlHeight,
        child: FilledButton(
          key: const Key('dna.next'),
          onPressed: canAdvance ? onNext : null,
          style: FilledButton.styleFrom(
            backgroundColor: v.colors.primary,
            foregroundColor: v.colors.onPrimary,
            disabledBackgroundColor: v.colors.surfaceInteractive,
            disabledForegroundColor: v.colors.textDisabled,
          ),
          child: Text(
            isLast ? context.l10n.seeDna : context.l10n.continueLabel,
            // The button owns the foreground colour; labelLarge carries
            // textPrimary, which would override it and render light on light.
            style: v.typography.labelLarge.copyWith(
              color: canAdvance ? v.colors.onPrimary : v.colors.textDisabled,
            ),
          ),
        ),
      ),
    );
  }
}

// --- the steps -------------------------------------------------------------

class _MissionStep extends StatelessWidget {
  const _MissionStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q1,
          subtitle: context.l10n.q1Detail,
        ),
        for (final mission in Mission.values) ...[
          DnaChoiceTile(
            key: Key('dna.mission.${mission.name}'),
            label: context.l10n.term(DnaEngine.missionLabel(mission)),
            selected: answers.mission == mission,
            onTap: () {
              answers.mission = mission;
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
      ],
    );
  }
}

class _GuitarStep extends StatelessWidget {
  const _GuitarStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q2,
          subtitle: context.l10n.q2Detail,
        ),
        for (final guitar in GuitarType.values) ...[
          DnaChoiceTile(
            key: Key('dna.guitar.${guitar.name}'),
            label: context.l10n.term(guitar.label),
            selected: answers.guitar == guitar,
            onTap: () {
              answers.guitar = answers.guitar == guitar ? null : guitar;
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
        SizedBox(height: v.spacing.md),
        Text(context.l10n.q2With, style: v.typography.headingSmall),
        SizedBox(height: v.spacing.sm),
        for (final playedWith in PlayedWith.values) ...[
          DnaChoiceTile(
            key: Key('dna.played-with.${playedWith.name}'),
            label: context.l10n.term(playedWith.label),
            selected: answers.playedWith == playedWith,
            onTap: () {
              answers.playedWith =
                  answers.playedWith == playedWith ? null : playedWith;
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
      ],
    );
  }
}

class _SkillStep extends StatelessWidget {
  const _SkillStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q7,
          subtitle: context.l10n.q7Detail,
        ),
        for (final skill in CleanSkill.values) ...[
          DnaChoiceTile(
            key: Key('dna.skill.${skill.name}'),
            label: context.l10n.term(skill.label),
            selected: answers.cleanSkills?.contains(skill) ?? false,
            onTap: () {
              answers.toggleSkill(skill);
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
        DnaChoiceTile(
          key: const Key('dna.skill.none'),
          label: context.l10n.noneYet,
          selected: answers.hasNoSkillsYet,
          onTap: () {
            answers.toggleNoSkillsYet();
            onChanged();
          },
        ),
      ],
    );
  }
}

class _InspirationStep extends StatefulWidget {
  const _InspirationStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  State<_InspirationStep> createState() => _InspirationStepState();
}

class _InspirationStepState extends State<_InspirationStep> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _addTyped() {
    final typed = _search.text.trim();
    if (typed.isEmpty) return;
    widget.answers.addCustomInspiration(typed);
    _search.clear();
    setState(() => _query = '');
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final answers = widget.answers;
    final matches = InspirationRegistry.search(_query);
    final full = !answers.canAddInspiration;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q3,
          subtitle: context.l10n.q3Detail(GuitarDNAProfile.maxInspirations),
        ),
        TextField(
          key: const Key('dna.inspiration.search'),
          controller: _search,
          onChanged: (value) => setState(() => _query = value),
          onSubmitted: (_) => _addTyped(),
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: context.l10n.searchName,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.trim().isEmpty
                ? null
                : IconButton(
                    key: const Key('dna.inspiration.add-custom'),
                    icon: const Icon(Icons.add),
                    tooltip: context.l10n.addNamed(_search.text.trim()),
                    onPressed: full ? null : _addTyped,
                  ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(v.shapes.inputRadius),
            ),
          ),
        ),
        SizedBox(height: v.spacing.md),
        if (answers.inspirations.isNotEmpty) ...[
          Text(context.l10n.chosen, style: v.typography.labelLarge),
          SizedBox(height: v.spacing.sm),
          Wrap(
            spacing: v.spacing.sm,
            runSpacing: v.spacing.sm,
            children: [
              for (final selection in answers.inspirations)
                DnaChoiceChip(
                  key: Key('dna.inspiration.chosen.${selection.inspirationId}'),
                  label: DnaEngine.inspirationName(selection),
                  selected: true,
                  onTap: () {
                    answers.toggleInspiration(selection.inspirationId);
                    widget.onChanged();
                    setState(() {});
                  },
                ),
            ],
          ),
          SizedBox(height: v.spacing.md),
        ],
        if (matches.isEmpty && _query.trim().isNotEmpty)
          Text(
            context.l10n.noneBuiltIn(_search.text.trim()),
            style:
                v.typography.bodyMedium.copyWith(color: v.colors.textSecondary),
          ),
        for (final group in InspirationGroup.values)
          if (matches.any((preset) => preset.group == group)) ...[
            SizedBox(height: v.spacing.sm),
            Semantics(
              header: true,
              child: Text(context.l10n.term(group.label),
                  style: v.typography.labelLarge),
            ),
            SizedBox(height: v.spacing.sm),
            for (final preset in matches)
              if (preset.group == group) ...[
                DnaChoiceTile(
                  key: Key('dna.inspiration.${preset.id}'),
                  label: preset.displayName,
                  selected: answers.hasInspiration(preset.id),
                  enabled: answers.hasInspiration(preset.id) ||
                      answers.canChooseInspiration(preset.id),
                  onTap: () {
                    answers.toggleInspiration(preset.id);
                    widget.onChanged();
                    setState(() {});
                  },
                ),
                SizedBox(height: v.spacing.sm),
              ],
          ],
      ],
    );
  }
}

class _TraitStep extends StatelessWidget {
  const _TraitStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    if (answers.inspirations.isEmpty) {
      return DnaStepHeader(
        title: context.l10n.q4,
        subtitle: context.l10n.q4Skipped,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q4,
          subtitle: context.l10n.q4Detail,
        ),
        for (final selection in answers.inspirations) ...[
          Text(
            DnaEngine.inspirationName(selection),
            style: v.typography.headingSmall,
          ),
          SizedBox(height: v.spacing.sm),
          Wrap(
            spacing: v.spacing.sm,
            runSpacing: v.spacing.sm,
            children: [
              for (final trait in answers.traitsFor(selection))
                DnaChoiceChip(
                  key: Key('dna.trait.${selection.inspirationId}.${trait.id}'),
                  label: context.l10n.term(trait.displayName),
                  selected: answers.hasTrait(selection.inspirationId, trait.id),
                  onTap: () {
                    answers.toggleTrait(selection.inspirationId, trait.id);
                    onChanged();
                  },
                ),
            ],
          ),
          // Nothing is known about a typed name, so its traits are all it has.
          if (selection.customName != null && selection.traitIds.isEmpty) ...[
            SizedBox(height: v.spacing.sm),
            Text(
              context.l10n.q4None,
              key: Key('dna.trait.${selection.inspirationId}.hint'),
              style: v.typography.bodySmall.copyWith(color: v.colors.warning),
            ),
          ],
          SizedBox(height: v.spacing.lg),
        ],
      ],
    );
  }
}

class _TimeStep extends StatelessWidget {
  const _TimeStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q5,
          subtitle: context.l10n.q5Detail,
        ),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (final minutes in DnaAnswers.offeredDurations)
              DnaChoiceChip(
                key: Key('dna.duration.$minutes'),
                label: minutes < 120
                    ? context.l10n.minutesShort(minutes)
                    : context.l10n.hoursLong(minutes ~/ 60),
                selected: answers.sessionDurationMinutes == minutes,
                onTap: () {
                  answers.sessionDurationMinutes = minutes;
                  onChanged();
                },
              ),
          ],
        ),
        if (answers.sessionDurationMinutes >= 120) ...[
          SizedBox(height: v.spacing.md),
          Text(
            [
              context.l10n.buildUp,
              if (answers.daysPerWeek == 7) context.l10n.dayOff,
            ].join(' '),
            key: const Key('dna.duration.advice'),
            style: v.typography.bodyMedium.copyWith(color: v.colors.warning),
          ),
        ],
        SizedBox(height: v.spacing.lg),
        Text(context.l10n.daysPerWeek, style: v.typography.headingSmall),
        SizedBox(height: v.spacing.sm),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (var days = 1; days <= 7; days++)
              DnaChoiceChip(
                key: Key('dna.days.$days'),
                label: '$days',
                selected: answers.daysPerWeek == days,
                onTap: () {
                  answers.daysPerWeek = days;
                  onChanged();
                },
              ),
          ],
        ),
      ],
    );
  }
}

class _ExperienceStep extends StatelessWidget {
  const _ExperienceStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  static String _detail(ExperienceProfile experience, AppLocalizations l) =>
      switch (experience) {
        ExperienceProfile.findingNotes => l.feelNotes,
        ExperienceProfile.scaleKnowledgeDisconnected => l.feelShapes,
        ExperienceProfile.technicalButUnmusical => l.feelHands,
        ExperienceProfile.repetitiveImproviser => l.feelRepeat,
        ExperienceProfile.plateaued => l.feelStuck,
      };

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q6,
          subtitle: context.l10n.q6Detail,
        ),
        for (final experience in ExperienceProfile.values) ...[
          DnaChoiceTile(
            key: Key('dna.experience.${experience.name}'),
            label: context.l10n.term(DnaEngine.experienceLabel(experience)),
            detail: _detail(experience, context.l10n),
            selected: answers.experience == experience,
            onTap: () {
              answers.experience = experience;
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
      ],
    );
  }
}

class _WeaknessStep extends StatelessWidget {
  const _WeaknessStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q8,
          subtitle: context.l10n.q8Detail,
        ),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (final weakness in Weakness.values)
              DnaChoiceChip(
                key: Key('dna.weakness.${weakness.name}'),
                label: context.l10n.term(DnaEngine.weaknessLabel(weakness)),
                selected: answers.weakness == weakness,
                onTap: () {
                  answers.weakness = weakness;
                  onChanged();
                },
              ),
          ],
        ),
      ],
    );
  }
}

class _StyleStep extends StatelessWidget {
  const _StyleStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q9,
          subtitle: context.l10n.q9Detail,
        ),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (final style in MusicalStyle.values)
              DnaChoiceChip(
                key: Key('dna.style.${style.name}'),
                label: context.l10n.term(DnaEngine.styleLabel(style)),
                selected: answers.styles.contains(style),
                onTap: () {
                  answers.toggleStyle(style);
                  onChanged();
                },
              ),
          ],
        ),
      ],
    );
  }
}

class _DreamStep extends StatelessWidget {
  const _DreamStep({required this.answers, required this.onChanged});

  final DnaAnswers answers;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DnaStepHeader(
          title: context.l10n.q10,
          subtitle: context.l10n.q10Detail,
        ),
        for (final skill in DreamSkill.values) ...[
          DnaChoiceTile(
            key: Key('dna.dream.${skill.name}'),
            label: context.l10n.term(DnaEngine.dreamSkillLabel(skill)),
            selected: answers.dreamSkill == skill,
            onTap: () {
              answers.dreamSkill = skill;
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
      ],
    );
  }
}
