import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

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
            tooltip: _step == 0 ? 'Cancel' : 'Back',
          ),
          title: Text('Guitar DNA', style: v.typography.headingMedium),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: v.spacing.md),
              child: Center(
                child: Semantics(
                  label: 'Question ${_step + 1} of $_stepCount',
                  excludeSemantics: true,
                  container: true,
                  child: Text(
                    '${_step + 1} / $_stepCount',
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
            isLast ? 'See my Guitar DNA' : 'Continue',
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
        const DnaStepHeader(
          title: 'In three years, what do you want people to say about your '
              'playing?',
          subtitle: 'Pick the one that makes you want to pick up the guitar.',
        ),
        for (final mission in Mission.values) ...[
          DnaChoiceTile(
            key: Key('dna.mission.${mission.name}'),
            label: DnaEngine.missionLabel(mission),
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
        const DnaStepHeader(
          title: 'Which guitar do you play?',
          subtitle: 'Leaves out what your guitar or hand can\'t do. You can '
              'skip this.',
        ),
        for (final guitar in GuitarType.values) ...[
          DnaChoiceTile(
            key: Key('dna.guitar.${guitar.name}'),
            label: guitar.label,
            selected: answers.guitar == guitar,
            onTap: () {
              answers.guitar = answers.guitar == guitar ? null : guitar;
              onChanged();
            },
          ),
          SizedBox(height: v.spacing.sm),
        ],
        SizedBox(height: v.spacing.md),
        Text('What do you play with?', style: v.typography.headingSmall),
        SizedBox(height: v.spacing.sm),
        for (final playedWith in PlayedWith.values) ...[
          DnaChoiceTile(
            key: Key('dna.played-with.${playedWith.name}'),
            label: playedWith.label,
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
        const DnaStepHeader(
          title: 'What can you already play cleanly?',
          subtitle: 'Tick all that apply. It sets the starting tempo. You can '
              'skip this.',
        ),
        for (final skill in CleanSkill.values) ...[
          DnaChoiceTile(
            key: Key('dna.skill.${skill.name}'),
            label: skill.label,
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
          label: 'None of these yet',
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
          title: 'Which guitarists make you want to practise?',
          subtitle: 'Up to ${GuitarDNAProfile.maxInspirations}. '
              'Not on the list? Type any name. You can also skip this.',
        ),
        TextField(
          key: const Key('dna.inspiration.search'),
          controller: _search,
          onChanged: (value) => setState(() => _query = value),
          onSubmitted: (_) => _addTyped(),
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: 'Search or type a name',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.trim().isEmpty
                ? null
                : IconButton(
                    key: const Key('dna.inspiration.add-custom'),
                    icon: const Icon(Icons.add),
                    tooltip: 'Add "${_search.text.trim()}"',
                    onPressed: full ? null : _addTyped,
                  ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(v.shapes.inputRadius),
            ),
          ),
        ),
        SizedBox(height: v.spacing.md),

        if (answers.inspirations.isNotEmpty) ...[
          Text('Chosen', style: v.typography.labelLarge),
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
            'No one by that name is built in — add "${_search.text.trim()}" '
            'and tell us why they inspire you.',
            style: v.typography.bodyMedium
                .copyWith(color: v.colors.textSecondary),
          ),
        for (final group in InspirationGroup.values)
          if (matches.any((preset) => preset.group == group)) ...[
            SizedBox(height: v.spacing.sm),
            Semantics(
              header: true,
              child: Text(group.label, style: v.typography.labelLarge),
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
      return const DnaStepHeader(
        title: 'What is it about them?',
        subtitle: 'You skipped choosing guitarists, so there is nothing to '
            'say here. Continue.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DnaStepHeader(
          title: 'What is it about them?',
          subtitle: 'This matters more than the name. Pick anything that fits.',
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
                  label: trait.displayName,
                  selected:
                      answers.hasTrait(selection.inspirationId, trait.id),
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
              "Pick at least one, or they won't change your routine.",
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
        const DnaStepHeader(
          title: 'How long is a realistic session?',
          subtitle: 'Honest beats ambitious. A routine you finish is worth '
              'more than one you abandon.',
        ),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (final minutes in DnaAnswers.offeredDurations)
              DnaChoiceChip(
                key: Key('dna.duration.$minutes'),
                label: minutes < 120 ? '$minutes min' : '${minutes ~/ 60} hours',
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
            'Build up to this. Add about 10 minutes a day.'
            '${answers.daysPerWeek == 7 ? ' Keep one day a week off.' : ''}',
            key: const Key('dna.duration.advice'),
            style: v.typography.bodyMedium.copyWith(color: v.colors.warning),
          ),
        ],
        SizedBox(height: v.spacing.lg),
        Text('Days per week', style: v.typography.headingSmall),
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

  static const Map<ExperienceProfile, String> _detail = {
    ExperienceProfile.findingNotes:
        'You are still working out where the notes are.',
    ExperienceProfile.scaleKnowledgeDisconnected:
        'You know shapes, but they do not connect to music yet.',
    ExperienceProfile.technicalButUnmusical:
        'Your hands work. The phrases do not sing yet.',
    ExperienceProfile.repetitiveImproviser:
        'Every solo comes out sounding like the last one.',
    ExperienceProfile.plateaued:
        'You practise, and nothing seems to move.',
  };

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DnaStepHeader(
          title: 'Where are you right now?',
          subtitle: 'Not a level. Just what it currently feels like.',
        ),
        for (final experience in ExperienceProfile.values) ...[
          DnaChoiceTile(
            key: Key('dna.experience.${experience.name}'),
            label: DnaEngine.experienceLabel(experience),
            detail: _detail[experience],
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
        const DnaStepHeader(
          title: 'What annoys you most about your own playing?',
          subtitle: 'One answer. This one counts for a lot.',
        ),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (final weakness in Weakness.values)
              DnaChoiceChip(
                key: Key('dna.weakness.${weakness.name}'),
                label: DnaEngine.weaknessLabel(weakness),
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
        const DnaStepHeader(
          title: 'Which musical worlds pull at you?',
          subtitle: 'Pick as many as you like, or none. These are pulls, not '
              'labels — nothing here decides what you "are".',
        ),
        Wrap(
          spacing: v.spacing.sm,
          runSpacing: v.spacing.sm,
          children: [
            for (final style in MusicalStyle.values)
              DnaChoiceChip(
                key: Key('dna.style.${style.name}'),
                label: DnaEngine.styleLabel(style),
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
        const DnaStepHeader(
          title: 'If you could fix one thing overnight, what would it be?',
          subtitle: 'The strongest single signal in the whole questionnaire.',
        ),
        for (final skill in DreamSkill.values) ...[
          DnaChoiceTile(
            key: Key('dna.dream.${skill.name}'),
            label: DnaEngine.dreamSkillLabel(skill),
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
