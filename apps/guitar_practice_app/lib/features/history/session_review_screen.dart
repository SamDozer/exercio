import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../app/app_dependencies.dart';
import '../../theme/practice_theme.dart';
import '../../theme/tokens/component_tokens.dart';
import '../../theme/theme_adapter.dart';
import '../practice/practice_screen.dart' show formatClock;
import '../routines/widgets/routine_widgets.dart';
import 'session_review_controller.dart';

/// Reviews one recorded session: what was practised, how it went, what's next.
class SessionReviewScreen extends StatefulWidget {
  const SessionReviewScreen({
    required this.dependencies,
    required this.sessionRunId,
    super.key,
  });

  final AppDependencies dependencies;
  final String sessionRunId;

  @override
  State<SessionReviewScreen> createState() => _SessionReviewScreenState();
}

class _SessionReviewScreenState extends State<SessionReviewScreen> {
  late final SessionReviewController _controller = SessionReviewController(
    history: widget.dependencies.history,
    notes: widget.dependencies.notes,
    content: widget.dependencies.content,
    progression: widget.dependencies.progression,
    sessionRunId: widget.sessionRunId,
  );

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  DateTime get _nowUtc => widget.dependencies.wall.nowUtc();

  Future<void> _editSessionNote() async {
    final text = await promptForText(
      context,
      title: context.l10n.sessionNote,
      label: context.l10n.sessionNoteAsk,
      initialValue: _controller.note?.text ?? '',
    );
    if (text == null) return;
    await _controller.setSessionNote(text, _nowUtc);
  }

  Future<void> _editDetail(ReviewedAttempt attempt) async {
    final text = await promptForText(
      context,
      title: attempt.name,
      label: context.l10n.detailAsk,
      initialValue: attempt.detail?.text ?? '',
    );
    if (text == null) return;
    await _controller.setPracticeDetail(attempt.id, text, _nowUtc);
  }

  Future<void> _addObservation({ExerciseAttempt? attempt}) async {
    final text = await promptForText(
      context,
      title: context.l10n.observation,
      label: context.l10n.observationAsk,
    );
    if (text == null || text.isEmpty) return;
    await _controller.addObservation(
      text: text,
      nowUtc: _nowUtc,
      attempt: attempt,
    );
  }

  Future<void> _deleteObservation(Observation observation) async {
    final confirmed = await confirmDestructive(
      context,
      title: context.l10n.deleteObservation,
      message: context.l10n.deleteObservationDetail,
    );
    if (!confirmed) return;
    await _controller.deleteObservation(observation.id, _nowUtc);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.practiceTheme;
    final v = theme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title:
            Text(context.l10n.sessionReview, style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            if (_controller.isLoading && _controller.run == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (_controller.isMissing) {
              return EmptyState(
                key: Key('review.missing'),
                title: context.l10n.sessionMissing,
                message: context.l10n.sessionMissingDetail,
              );
            }

            final run = _controller.run!;

            return ListView(
              key: const Key('review.body'),
              padding: EdgeInsets.all(v.spacing.md),
              children: [
                _SummaryCard(
                  run: run,
                  attemptCount: _controller.attemptCount,
                  sectionCount: _controller.sections.length,
                ),
                SizedBox(height: v.spacing.lg),
                _SectionHeader(context.l10n.sections),
                for (final section in _controller.sections)
                  _SectionCard(
                    key: Key('review.section.${section.run.id}'),
                    section: section,
                    theme: theme,
                    onRate: (attempt, outcome) =>
                        _controller.setOutcome(attempt.id, outcome, _nowUtc),
                    onEditDetail: _editDetail,
                    onObserve: (attempt) =>
                        _addObservation(attempt: attempt.attempt),
                  ),
                if (_controller.progressions.isNotEmpty) ...[
                  SizedBox(height: v.spacing.lg),
                  _SectionHeader(context.l10n.nextTime),
                  for (final progression in _controller.progressions)
                    _ProgressionCard(progression: progression),
                ],
                SizedBox(height: v.spacing.lg),
                _SectionHeader(context.l10n.notes),
                _NoteCard(
                  note: _controller.note,
                  onEdit: _editSessionNote,
                ),
                SizedBox(height: v.spacing.md),
                _SectionHeader(context.l10n.observations),
                for (final observation in _controller.observations)
                  _ObservationCard(
                    key: Key('review.observation.${observation.id}'),
                    observation: observation,
                    onDelete: () => _deleteObservation(observation),
                  ),
                SizedBox(height: v.spacing.sm),
                PrimaryActionButton(
                  key: const Key('review.addObservation'),
                  label: context.l10n.addObservation,
                  icon: Icons.add,
                  onPressed: _addObservation,
                ),
                SizedBox(height: v.spacing.xl),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: Text(title, style: v.typography.headingSmall),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.run,
    required this.attemptCount,
    required this.sectionCount,
  });

  final SessionRun run;
  final int attemptCount;
  final int sectionCount;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('review.summary'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.elevatedCard.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The snapshot, not the live template: renaming or deleting the
          // routine must never rewrite what happened.
          Text(run.templateNameSnapshot, style: v.typography.headingMedium),
          SizedBox(height: v.spacing.xs),
          Text(
            context.l10n.day(run.practiceLocalDate),
            style: v.typography.bodySmall,
          ),
          SizedBox(height: v.spacing.md),
          Row(
            children: [
              _Stat(
                label: context.l10n.practised,
                value: formatClock(run.activeDuration),
                valueKey: const Key('review.active'),
              ),
              _Stat(
                label: context.l10n.paused,
                value: formatClock(run.pausedDuration),
                valueKey: const Key('review.paused'),
              ),
              _Stat(
                label: context.l10n.sections,
                value: '$sectionCount',
                valueKey: const Key('review.sectionCount'),
              ),
              _Stat(
                label: context.l10n.attempts,
                value: '$attemptCount',
                valueKey: const Key('review.attemptCount'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    required this.valueKey,
  });

  final String label;
  final String value;
  final Key valueKey;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, key: valueKey, style: v.typography.numericMedium),
          SizedBox(height: v.spacing.xs),
          Text(label, style: v.typography.bodySmall),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.section,
    required this.theme,
    required this.onRate,
    required this.onEditDetail,
    required this.onObserve,
    super.key,
  });

  final ReviewedSection section;
  final PracticeTheme theme;
  final void Function(ReviewedAttempt, AttemptOutcome) onRate;
  final void Function(ReviewedAttempt) onEditDetail;
  final void Function(ReviewedAttempt) onObserve;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: ThemedCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    section.name,
                    style: v.typography.headingSmall,
                  ),
                ),
                Text(
                  formatClock(section.run.activeDuration),
                  style: v.typography.numericMedium,
                ),
              ],
            ),
            if (section.hasOverrun) ...[
              SizedBox(height: v.spacing.xs),
              Text(
                context.l10n.overBy(formatClock(section.overrun)),
                style: v.typography.bodySmall.copyWith(
                  color: v.colors.warning,
                ),
              ),
            ],
            if (section.attempts.isEmpty) ...[
              SizedBox(height: v.spacing.xs),
              Text(
                // Sections stand alone; practising one without touching an
                // exercise is a first-class outcome, not missing data.
                context.l10n.sectionPracticeOnly,
                style: v.typography.bodySmall,
              ),
            ],
            for (final attempt in section.attempts) ...[
              SizedBox(height: v.spacing.md),
              _AttemptTile(
                key: Key('review.attempt.${attempt.id}'),
                attempt: attempt,
                theme: theme,
                onRate: (outcome) => onRate(attempt, outcome),
                onEditDetail: () => onEditDetail(attempt),
                onObserve: () => onObserve(attempt),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AttemptTile extends StatelessWidget {
  const _AttemptTile({
    required this.attempt,
    required this.theme,
    required this.onRate,
    required this.onEditDetail,
    required this.onObserve,
    super.key,
  });

  final ReviewedAttempt attempt;
  final PracticeTheme theme;
  final void Function(AttemptOutcome) onRate;
  final VoidCallback onEditDetail;
  final VoidCallback onObserve;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;
    final a = attempt.attempt;

    final facts = <String>[
      formatClock(a.activeDuration),
      if (a.bpmUsed != null) context.l10n.bpmValue(a.bpmUsed!),
      if (a.targetBpm != null) context.l10n.targetShort('${a.targetBpm}'),
      if (a.tuningSnapshot != null) a.tuningSnapshot!,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(attempt.name, style: v.typography.bodyLarge),
        SizedBox(height: v.spacing.xs),
        Text(facts.join(' · '), style: v.typography.bodySmall),
        SizedBox(height: v.spacing.sm),
        Wrap(
          spacing: v.spacing.xs,
          children: [
            for (final outcome in AttemptOutcome.values)
              _OutcomeChip(
                key: Key('review.attempt.${attempt.id}.${outcome.name}'),
                presentation: presentationFor(theme, outcome),
                selected: attempt.outcome == outcome,
                onTap: () => onRate(outcome),
              ),
          ],
        ),
        SizedBox(height: v.spacing.xs),
        Wrap(
          children: [
            TextButton(
              key: Key('review.attempt.${attempt.id}.detail'),
              onPressed: onEditDetail,
              child: Text(
                attempt.detail == null
                    ? context.l10n.addDetail
                    : context.l10n.editDetail,
                style: v.typography.labelMedium,
              ),
            ),
            TextButton(
              key: Key('review.attempt.${attempt.id}.observe'),
              onPressed: onObserve,
              child:
                  Text(context.l10n.observe, style: v.typography.labelMedium),
            ),
          ],
        ),
        if (attempt.detail != null)
          Text(
            attempt.detail!.text,
            key: Key('review.attempt.${attempt.id}.detailText'),
            style: v.typography.bodyMedium,
          ),
      ],
    );
  }
}

/// Maps an outcome to its themed presentation.
///
/// Colour is never the only signal — every state carries an icon and a label.
StatePresentation presentationFor(PracticeTheme theme, AttemptOutcome outcome) {
  final states = theme.visual.states;
  return switch (outcome) {
    AttemptOutcome.clean => states.clean,
    AttemptOutcome.shaky => states.shaky,
    AttemptOutcome.failed => states.failed,
    AttemptOutcome.unrated => states.unrated,
  };
}

class _OutcomeChip extends StatelessWidget {
  const _OutcomeChip({
    required this.presentation,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final StatePresentation presentation;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(v.shapes.controlRadius),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: v.spacing.sm,
          vertical: v.spacing.xs,
        ),
        decoration: BoxDecoration(
          color: selected
              ? presentation.color.withValues(alpha: 0.18)
              : v.components.chip.background,
          borderRadius: BorderRadius.circular(v.shapes.controlRadius),
          border: Border.all(
            color: selected ? presentation.color : v.colors.border,
            width: selected ? presentation.borderWidth : v.shapes.borderWidth,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              presentation.icon,
              size: 16,
              color: selected ? presentation.color : v.colors.textSecondary,
            ),
            SizedBox(width: v.spacing.xs),
            Text(
              context.l10n.term(presentation.label),
              style: v.typography.labelMedium.copyWith(
                color: selected ? presentation.color : v.colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressionCard extends StatelessWidget {
  const _ProgressionCard({required this.progression});

  final ReviewedProgression progression;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final state = progression.state;

    final String status;
    if (state.atTarget) {
      status = context.l10n.atTarget(state.currentBpm);
    } else if (state.readyToAdvance) {
      status = context.l10n.readyFor(state.recommendedNextBpm);
    } else {
      status = context.l10n.cleanOf(state.consecutiveClean,
          state.cleanAttemptsRequired, state.currentBpm);
    }

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: ThemedCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(progression.exerciseName, style: v.typography.bodyLarge),
            SizedBox(height: v.spacing.xs),
            Text(
              status,
              key: Key('review.progression.${progression.exerciseName}'),
              style: v.typography.bodyMedium.copyWith(
                color: state.readyToAdvance
                    ? v.colors.success
                    : v.colors.textSecondary,
              ),
            ),
            if (progression.isSlotContext) ...[
              SizedBox(height: v.spacing.xs),
              Text(
                // Two placements of the same exercise are tracked separately;
                // saying so stops the numbers from looking contradictory.
                context.l10n.placementOnly,
                style: v.typography.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({required this.note, required this.onEdit});

  final SessionNote? note;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ThemedCard(
      key: const Key('review.note'),
      onTap: onEdit,
      child: Row(
        children: [
          Expanded(
            child: Text(
              note?.text ?? context.l10n.addSessionNote,
              style: note == null
                  ? v.typography.bodyMedium
                      .copyWith(color: v.colors.textSecondary)
                  : v.typography.bodyMedium,
            ),
          ),
          Icon(Icons.edit, size: 18, color: v.colors.textSecondary),
        ],
      ),
    );
  }
}

class _ObservationCard extends StatelessWidget {
  const _ObservationCard({
    required this.observation,
    required this.onDelete,
    super.key,
  });

  final Observation observation;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    final context_ = <String>[
      // Not about an exercise: the word 'Session', saved in English.
      observation.exerciseAttemptId == null
          ? context.l10n.term(observation.exerciseNameSnapshot)
          : observation.exerciseNameSnapshot,
      if (observation.bpmAtTime != null)
        context.l10n.bpmValue(observation.bpmAtTime!),
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: v.spacing.sm),
      child: ThemedCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(observation.text, style: v.typography.bodyMedium),
                  SizedBox(height: v.spacing.xs),
                  Text(context_.join(' · '), style: v.typography.bodySmall),
                ],
              ),
            ),
            IconButton(
              onPressed: onDelete,
              icon: Icon(Icons.delete_outline, color: v.colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
