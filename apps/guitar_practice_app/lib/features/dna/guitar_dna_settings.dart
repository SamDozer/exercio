import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/routine_repository_bundle.dart';
import '../routines/widgets/routine_widgets.dart';
import 'dna_answers.dart';
import 'dna_controller.dart';
import 'dna_flow.dart';

/// The Guitar DNA block inside Settings.
///
/// Where the profile lives once it exists: view it, change an answer, generate
/// another routine, or forget it entirely. Resetting removes the answers and
/// nothing else — routines and history are the player's own work.
class GuitarDnaSettings extends StatelessWidget {
  const GuitarDnaSettings({
    required this.dna,
    required this.repositories,
    super.key,
  });

  final DnaController dna;
  final RoutineRepositories repositories;

  Future<void> _start(BuildContext context) =>
      runGuitarDnaFlow(context: context, dna: dna, repositories: repositories);

  Future<void> _edit(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await runGuitarDnaFlow(
      context: context,
      dna: dna,
      repositories: repositories,
      initialAnswers: DnaAnswers.from(profile),
    );
  }

  Future<void> _view(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await showDnaResult(
      context: context,
      dna: dna,
      repositories: repositories,
      profile: profile,
    );
  }

  Future<void> _fineTune(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await openFineTune(context: context, dna: dna, profile: profile);
  }

  Future<void> _generate(BuildContext context) async {
    final profile = dna.profile;
    if (profile == null) return;
    await buildRoutineFrom(
      context: context,
      repositories: repositories,
      profile: profile,
    );
  }

  Future<void> _reset(BuildContext context) async {
    final confirmed = await confirmDestructive(
      context,
      title: context.l10n.resetDnaTitle,
      message: context.l10n.resetDnaMessage,
      confirmLabel: context.l10n.reset,
    );
    if (confirmed) await dna.reset();
  }

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ListenableBuilder(
      listenable: dna,
      builder: (context, _) {
        final profile = dna.profile;
        final result = dna.result;

        if (profile == null || result == null) {
          return ThemedCard(
            key: const Key('settings.dna.absent'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.dnaUnanswered,
                  style: v.typography.bodyMedium,
                ),
                SizedBox(height: v.spacing.sm),
                Text(
                  context.l10n.dnaOptional,
                  style: v.typography.bodySmall
                      .copyWith(color: v.colors.textSecondary),
                ),
                SizedBox(height: v.spacing.md),
                PrimaryActionButton(
                  key: const Key('settings.dna.start'),
                  label: context.l10n.answerQuestions,
                  icon: Icons.auto_awesome,
                  onPressed: () => _start(context),
                ),
              ],
            ),
          );
        }

        return ThemedCard(
          key: const Key('settings.dna.present'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.pathName(result.pathName),
                key: const Key('settings.dna.path-name'),
                style: v.typography.headingSmall,
              ),
              SizedBox(height: v.spacing.xs),
              Text(
                context.l10n.minutesAndDays(
                    profile.sessionDurationMinutes, profile.daysPerWeek),
                style: v.typography.bodySmall
                    .copyWith(color: v.colors.textSecondary),
              ),
              SizedBox(height: v.spacing.md),
              Wrap(
                spacing: v.spacing.sm,
                runSpacing: v.spacing.sm,
                children: [
                  OutlinedButton(
                    key: const Key('settings.dna.view'),
                    onPressed: () => _view(context),
                    child: Text(context.l10n.viewDna),
                  ),
                  OutlinedButton(
                    key: const Key('settings.dna.edit'),
                    onPressed: () => _edit(context),
                    child: Text(context.l10n.changeAnswers),
                  ),
                  OutlinedButton(
                    key: const Key('settings.dna.fine-tune'),
                    onPressed: () => _fineTune(context),
                    child: Text(context.l10n.fineTune),
                  ),
                  OutlinedButton(
                    key: const Key('settings.dna.generate'),
                    onPressed: () => _generate(context),
                    child: Text(context.l10n.anotherRoutine),
                  ),
                  TextButton(
                    key: const Key('settings.dna.reset'),
                    onPressed: () => _reset(context),
                    style: TextButton.styleFrom(
                      foregroundColor: v.colors.failure,
                    ),
                    child: Text(context.l10n.reset),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
