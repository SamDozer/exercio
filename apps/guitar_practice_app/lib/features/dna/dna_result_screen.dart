import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import '../routines/widgets/routine_widgets.dart';
import 'widgets/dna_radar_chart.dart';

/// What the answers came to.
///
/// The path name is a description of the routine's emphasis, never a verdict
/// about the player, and the summary says so in plain words.
class DnaResultScreen extends StatelessWidget {
  const DnaResultScreen({
    required this.profile,
    required this.result,
    this.onBuildRoutine,
    this.onFineTune,
    this.onEditAnswers,
    super.key,
  });

  final GuitarDNAProfile profile;
  final DnaResult result;
  final VoidCallback? onBuildRoutine;
  final VoidCallback? onFineTune;
  final VoidCallback? onEditAnswers;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text(context.l10n.yourDna, style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(v.spacing.md),
          children: [
            DnaResultCard(profile: profile, result: result),
            SizedBox(height: v.spacing.lg),
            if (onBuildRoutine != null)
              SizedBox(
                height: v.ergonomics.primaryControlHeight,
                child: FilledButton.icon(
                  key: const Key('dna.result.build'),
                  onPressed: onBuildRoutine,
                  style: FilledButton.styleFrom(
                    backgroundColor: v.colors.primary,
                    foregroundColor: v.colors.onPrimary,
                  ),
                  icon: const Icon(Icons.auto_awesome),
                  label: Text(
                    context.l10n.buildRoutine,
                    style: v.typography.labelLarge
                        .copyWith(color: v.colors.onPrimary),
                  ),
                ),
              ),
            if (onFineTune != null) ...[
              SizedBox(height: v.spacing.sm),
              OutlinedButton.icon(
                key: const Key('dna.result.fine-tune'),
                onPressed: onFineTune,
                icon: const Icon(Icons.tune),
                label: Text(context.l10n.fineTuneOptional),
              ),
            ],
            if (onEditAnswers != null) ...[
              SizedBox(height: v.spacing.sm),
              TextButton(
                key: const Key('dna.result.edit'),
                onPressed: onEditAnswers,
                child: Text(context.l10n.changeMyAnswers),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The card itself, reusable inside Settings.
class DnaResultCard extends StatelessWidget {
  const DnaResultCard({
    required this.profile,
    required this.result,
    super.key,
  });

  final GuitarDNAProfile profile;
  final DnaResult result;

  /// The optional answers, so the player can see what a routine will use.
  List<String> _extras(AppLocalizations l) => [
        if (profile.guitar case final guitar?)
          l.answerGuitar(l.term(guitar.label)),
        if (profile.playedWith case final playedWith?)
          l.answerPlayedWith(l.term(playedWith.label)),
        if (profile.practiceWay case final way?) l.answerWay(l.term(way.label)),
        if (profile.problem case final problem?)
          l.answerProblem(l.term(problem.label)),
        if (profile.comingUp case final event?)
          l.answerComingUp(l.term(event.label)),
        if (profile.currentSong case final song?) l.answerSong(song),
        if (profile.backAfterBreak) l.answerBreak,
        if (profile.stretchesBother) l.answerStretches,
      ];

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return ThemedCard(
      key: const Key('dna.result.card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.yourPath,
              style: v.typography.labelMedium.copyWith(
                color: v.colors.textSecondary,
              )),
          SizedBox(height: v.spacing.xs),
          Text(
            context.l10n.pathName(result.pathName),
            key: const Key('dna.result.path-name'),
            style: v.typography.headingLarge,
          ),
          SizedBox(height: v.spacing.sm),
          Text(context.l10n.pathSummaryOf(result),
              style: v.typography.bodyMedium),

          if (profile.inspirations.isNotEmpty) ...[
            SizedBox(height: v.spacing.md),
            Text(
              context.l10n.shapedBy(
                profile.inspirations
                    .map(DnaEngine.inspirationName)
                    .map(context.l10n.term)
                    .join(context.l10n.listComma),
              ),
              style: v.typography.bodySmall
                  .copyWith(color: v.colors.textSecondary),
            ),
          ],

          SizedBox(height: v.spacing.lg),
          Center(child: DnaRadarChart(dimensions: result.dimensions)),
          SizedBox(height: v.spacing.md),

          // The same information as the chart, in words. Not a fallback — a
          // player who reads this instead of squinting at a polygon has lost
          // nothing.
          Wrap(
            spacing: v.spacing.md,
            runSpacing: v.spacing.xs,
            children: [
              for (final dimension in DnaDimension.values)
                Text(
                  DnaRadarChart.describeOne(
                    dimension,
                    result.dimensions,
                    context.l10n,
                  ),
                  key: Key('dna.dimension.${dimension.name}'),
                  style: v.typography.bodySmall,
                ),
            ],
          ),

          SizedBox(height: v.spacing.md),
          Text(
            context.l10n.minutesAndDays(
              profile.sessionDurationMinutes,
              profile.daysPerWeek,
            ),
            style:
                v.typography.bodySmall.copyWith(color: v.colors.textSecondary),
          ),
          for (final extra in _extras(context.l10n))
            Padding(
              padding: EdgeInsets.only(top: v.spacing.xs),
              child: Text(
                extra,
                style: v.typography.bodySmall
                    .copyWith(color: v.colors.textSecondary),
              ),
            ),
        ],
      ),
    );
  }
}
