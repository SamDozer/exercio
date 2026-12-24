import 'package:flutter/material.dart';
import 'package:practice_core/practice_core.dart';

import '../../l10n/l10n.dart';
import '../../audio/metronome_sound_pack.dart';
import '../../runtime/practice_deadline_scheduler.dart';
import '../../theme/practice_theme.dart';
import '../../theme/theme_adapter.dart';
import '../../theme/theme_registry.dart';
import '../dna/dna_controller.dart';
import '../dna/guitar_dna_settings.dart';
import '../practice/practice_screen.dart' show formatClock;
import '../routines/routine_repository_bundle.dart';
import 'language_setting.dart';
import 'settings_controller.dart';

/// Settings.
///
/// Deliberately short: a theme, how sections finish, and whether the screen
/// stays awake. Everything else about a practice session stays where it is
/// decided — in the session itself.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.controller,
    this.dna,
    this.repositories,
    this.system,
    super.key,
  });

  final SettingsController controller;

  /// Guitar DNA, when the app supplies it. Absent simply omits the section —
  /// Settings has never required a profile to exist.
  final DnaController? dna;

  /// Needed only to build a routine from the profile.
  final RoutineRepositories? repositories;

  /// The System section, built by the shell because it acts on data every
  /// screen shares.
  final Widget? system;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      appBar: AppBar(
        backgroundColor: v.colors.surface,
        title: Text(context.l10n.settings, style: v.typography.headingMedium),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            if (controller.isLoading) {
              // A static placeholder, not a spinner. Settings sits inside the
              // shell's IndexedStack, so an animating indicator would keep
              // requesting frames even while the user is on another tab.
              return Center(
                key: const Key('settings.loading'),
                child: Text(context.l10n.settingsLoading, style: v.typography.bodyMedium),
              );
            }

            return ListView(
              key: const Key('settings.list'),
              padding: EdgeInsets.all(v.spacing.md),
              children: [
                if (controller.error != null)
                  _ErrorNote(message: context.l10n.term(controller.error!)),
                _SettingsSection(
                  title: context.l10n.language,
                  child: LanguageSetting(controller: controller),
                ),
                SizedBox(height: v.spacing.lg),
                _SettingsSection(
                  title: context.l10n.theme,
                  child: _ThemePicker(controller: controller),
                ),
                SizedBox(height: v.spacing.lg),
                _SettingsSection(
                  title: context.l10n.practiceFields,
                  child: _PracticeFieldsPicker(controller: controller),
                ),
                SizedBox(height: v.spacing.lg),
                _SettingsSection(
                  title: context.l10n.metronomeSound,
                  child: _SoundPackPicker(controller: controller),
                ),
                SizedBox(height: v.spacing.lg),
                _SettingsSection(
                  title: context.l10n.practice,
                  child: Column(
                    children: [
                      _CompletionModePicker(controller: controller),
                      SizedBox(height: v.spacing.md),
                      _KeepAwakeToggle(controller: controller),
                      SizedBox(height: v.spacing.md),
                      _BreakReminderToggle(controller: controller),
                      SizedBox(height: v.spacing.md),
                      _BackgroundCueRow(controller: controller),
                    ],
                  ),
                ),
                if (dna != null && repositories != null) ...[
                  SizedBox(height: v.spacing.lg),
                  _SettingsSection(
                    title: 'Guitar DNA',
                    child: GuitarDnaSettings(
                      dna: dna!,
                      repositories: repositories!,
                    ),
                  ),
                ],
                if (system != null) ...[
                  SizedBox(height: v.spacing.lg),
                  _SettingsSection(title: context.l10n.system, child: system!),
                ],
                SizedBox(height: v.spacing.xl),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ErrorNote extends StatelessWidget {
  const _ErrorNote({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      key: const Key('settings.error'),
      margin: EdgeInsets.only(bottom: v.spacing.md),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: BoxDecoration(
        color: v.components.card.background,
        borderRadius: BorderRadius.circular(v.shapes.cardRadius),
        border: Border.all(color: v.colors.warning),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber, color: v.colors.warning),
          SizedBox(width: v.spacing.sm),
          Expanded(child: Text(message, style: v.typography.bodyMedium)),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: v.typography.headingSmall),
        SizedBox(height: v.spacing.sm),
        child,
      ],
    );
  }
}

class _ThemePicker extends StatelessWidget {
  const _ThemePicker({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final selectedId = controller.theme.id;

    return Column(
      children: [
        for (final theme in ThemeRegistry.all)
          Padding(
            padding: EdgeInsets.only(bottom: v.spacing.sm),
            child: _ThemeOption(
              key: Key('settings.theme.${theme.id}'),
              theme: theme,
              selected: theme.id == selectedId,
              onTap: () => controller.setThemeId(theme.id),
            ),
          ),
      ],
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.theme,
    required this.selected,
    required this.onTap,
    super.key,
  });

  /// The theme being offered — not the one currently in use.
  final PracticeTheme theme;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Chrome comes from the ACTIVE theme; the preview inside comes from the
    // offered one. Mixing those up would make every row look identical.
    final v = context.practiceTheme.visual;
    final style = selected ? v.components.selectedCard : v.components.card;

    return Semantics(
      button: true,
      selected: selected,
      label: '${theme.displayName}. '
          '${context.l10n.term(theme.branding.shortDescription)}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(style.radius),
        child: Container(
          constraints:
              BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
          padding: EdgeInsets.all(v.spacing.md),
          decoration: style.toDecoration(),
          child: Row(
            children: [
              _ThemeSwatch(theme: theme),
              SizedBox(width: v.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(theme.displayName, style: v.typography.bodyLarge),
                    SizedBox(height: v.spacing.xs),
                    Text(
                      context.l10n.term(theme.branding.shortDescription),
                      style: v.typography.bodySmall,
                    ),
                  ],
                ),
              ),
              // Selection is a check plus a border, never colour alone.
              Icon(
                selected ? Icons.check_circle : Icons.circle_outlined,
                color: selected ? v.colors.selected : v.colors.unselected,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A miniature of the thing the theme actually changes: the timer.
class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final p = theme.visual;

    return ExcludeSemantics(
      child: Container(
        width: 64,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: p.timer.surface,
          borderRadius: BorderRadius.circular(p.timer.radius),
          border: Border.all(
            color: p.timer.borderColor,
            width: p.timer.borderWidth,
          ),
        ),
        child: FittedBox(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              formatClock(const Duration(minutes: 12, seconds: 34)),
              style: p.typography.timerCompact
                  .copyWith(color: p.timer.primaryColor),
            ),
          ),
        ),
      ),
    );
  }
}

/// Which optional fields appear during and after practice.
///
/// Visibility only. Every toggle is safe to flip at any time: nothing recorded
/// while a field was on is removed by turning it off.
class _PracticeFieldsPicker extends StatelessWidget {
  const _PracticeFieldsPicker({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final fields = controller.fields;

    Widget toggle(String key, String label, bool value,
        PracticeFields Function(bool) apply) {
      return Material(
        type: MaterialType.transparency,
        child: SwitchListTile(
          key: Key('settings.field.$key'),
          contentPadding: EdgeInsets.zero,
          dense: true,
          value: value,
          onChanged: (next) => controller.setFields(apply(next)),
          title: Text(label, style: v.typography.bodyMedium),
        ),
      );
    }

    Widget group(String title, List<Widget> children) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: v.spacing.sm),
            Text(title, style: v.typography.labelLarge),
            ...children,
          ],
        );

    return Container(
      key: const Key('settings.practiceFields'),
      padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
      decoration: v.components.card.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          group(context.l10n.tempo, [
            toggle('targetBpm', context.l10n.targetBpm, fields.targetBpm,
                (x) => fields.copyWith(targetBpm: x)),
            toggle('currentBpm', context.l10n.currentBpm, fields.currentBpm,
                (x) => fields.copyWith(currentBpm: x)),
            toggle('progressGraph', context.l10n.progressGraph, fields.progressGraph,
                (x) => fields.copyWith(progressGraph: x)),
            toggle('streak', context.l10n.streak, fields.streak,
                (x) => fields.copyWith(streak: x)),
          ]),
          group(context.l10n.exerciseInfo, [
            // Difficulty, tags and video references are stored but nothing in
            // the app can enter them yet, so offering to show them would be a
            // switch that does nothing.
            toggle('techniquesTrained', context.l10n.techniquesTrained,
                fields.techniquesTrained,
                (x) => fields.copyWith(techniquesTrained: x)),
          ]),
          group(context.l10n.afterPractice, [
            toggle('fatigueRating', context.l10n.fatigueRating, fields.fatigueRating,
                (x) => fields.copyWith(fatigueRating: x)),
            toggle('qualityScore', context.l10n.qualityScore, fields.qualityScore,
                (x) => fields.copyWith(qualityScore: x)),
            toggle('outcomeRating', context.l10n.outcomeRating,
                fields.outcomeRating,
                (x) => fields.copyWith(outcomeRating: x)),
          ]),
          if (!fields.outcomeRating)
            Padding(
              padding: EdgeInsets.only(bottom: v.spacing.sm),
              child: Text(
                // Stated, not prevented: the user may switch it off knowing
                // what it costs.
                context.l10n.outcomeNote,
                key: const Key('settings.outcomeNote'),
                style: v.typography.bodySmall.copyWith(
                  color: v.colors.warning,
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.only(bottom: v.spacing.sm),
            child: Text(
              context.l10n.hidingNote,
              style: v.typography.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// The metronome's voice, chosen independently of the visual theme.
class _SoundPackPicker extends StatelessWidget {
  const _SoundPackPicker({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final selectedId = controller.soundPack.id;

    return Column(
      children: [
        for (final pack in MetronomeSoundPacks.all)
          Padding(
            padding: EdgeInsets.only(bottom: v.spacing.sm),
            child: Semantics(
              button: true,
              selected: pack.id == selectedId,
              label: '${pack.displayName}. '
                  '${context.l10n.term(pack.description)}',
              child: InkWell(
                key: Key('settings.soundPack.${pack.id}'),
                onTap: () => controller.setSoundPack(pack.id),
                borderRadius: BorderRadius.circular(v.shapes.cardRadius),
                child: Container(
                  constraints:
                      BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
                  padding: EdgeInsets.all(v.spacing.md),
                  decoration: (pack.id == selectedId
                          ? v.components.selectedCard
                          : v.components.card)
                      .toDecoration(),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(pack.displayName,
                                style: v.typography.bodyLarge),
                            SizedBox(height: v.spacing.xs),
                            Text(context.l10n.term(pack.description),
                                style: v.typography.bodySmall),
                          ],
                        ),
                      ),
                      // Hear it before committing to it. A one-shot preview,
                      // never a running metronome.
                      SizedBox(
                        height: v.ergonomics.minTouchTarget,
                        child: TextButton(
                          key: Key('settings.soundPack.${pack.id}.preview'),
                          onPressed: () => controller.previewSoundPack(pack),
                          child: Text(
                            context.l10n.preview,
                            style: v.typography.labelMedium
                                .copyWith(color: v.colors.accent),
                          ),
                        ),
                      ),
                      Icon(
                        pack.id == selectedId
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        color: pack.id == selectedId
                            ? v.colors.selected
                            : v.colors.unselected,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        Text(
          context.l10n.packNote,
          style: v.typography.bodySmall,
        ),
      ],
    );
  }
}

class _CompletionModePicker extends StatelessWidget {
  const _CompletionModePicker({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    Widget option({
      required SectionCompletionMode mode,
      required String title,
      required String description,
      required IconData icon,
    }) {
      final selected = controller.completionMode == mode;

      return Semantics(
        button: true,
        selected: selected,
        label: '$title. $description',
        child: InkWell(
          key: Key('settings.completion.${mode.name}'),
          onTap: () => controller.setCompletionMode(mode),
          borderRadius: BorderRadius.circular(v.shapes.cardRadius),
          child: Container(
            constraints:
                BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
            padding: EdgeInsets.all(v.spacing.md),
            decoration: (selected
                    ? v.components.selectedCard
                    : v.components.card)
                .toDecoration(),
            child: Row(
              children: [
                Icon(icon, color: v.colors.textSecondary),
                SizedBox(width: v.spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: v.typography.bodyLarge),
                      Text(description, style: v.typography.bodySmall),
                    ],
                  ),
                ),
                Icon(
                  selected ? Icons.check_circle : Icons.circle_outlined,
                  color: selected ? v.colors.selected : v.colors.unselected,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.sectionCompletion, style: v.typography.labelLarge),
        SizedBox(height: v.spacing.sm),
        option(
          mode: SectionCompletionMode.manual,
          title: context.l10n.manual,
          description:
              context.l10n.manualDetail,
          icon: Icons.pan_tool_alt_outlined,
        ),
        SizedBox(height: v.spacing.sm),
        option(
          mode: SectionCompletionMode.autoAdvance,
          title: context.l10n.autoAdvance,
          description:
              context.l10n.autoAdvanceDetail,
          icon: Icons.fast_forward,
        ),
      ],
    );
  }
}

/// Whether target sounds can play with the screen locked.
///
/// States the effect, not the mechanism: nobody practising the guitar needs to
/// hear the words "exact alarm".
class _BackgroundCueRow extends StatelessWidget {
  const _BackgroundCueRow({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final capability = controller.backgroundCues;

    final (String status, IconData icon, Color colour) = switch (capability) {
      DeadlineCapability.available => (
          context.l10n.on,
          Icons.check_circle_outline,
          v.colors.success,
        ),
      DeadlineCapability.needsPermission => (
          context.l10n.needsPermission,
          Icons.lock_outline,
          v.colors.warning,
        ),
      DeadlineCapability.unsupported => (
          context.l10n.notAvailable,
          Icons.info_outline,
          v.colors.textSecondary,
        ),
    };

    return Container(
      key: const Key('settings.backgroundCues'),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.card.toDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: colour, size: 20),
              SizedBox(width: v.spacing.sm),
              Expanded(
                // The status drops below the title when both don't fit.
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: v.spacing.sm,
                  children: [
                    Text(
                      context.l10n.backgroundCues,
                      style: v.typography.labelLarge,
                    ),
                    Text(
                      status,
                      key: const Key('settings.backgroundCues.status'),
                      style: v.typography.labelMedium.copyWith(color: colour),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: v.spacing.xs),
          Text(
            // Says what is actually lost. Until Android 17 a refusal only cost
            // precision; from Android 17 the system silences background audio
            // outright unless it is an alarm stream from an app holding this
            // permission — so with the metronome off, a locked-screen cue does
            // not sound late, it does not sound at all.
            capability == DeadlineCapability.available
                ? context.l10n.backgroundCuesOn
                : context.l10n.backgroundCuesOff,
            style: v.typography.bodySmall,
          ),
          if (capability == DeadlineCapability.needsPermission) ...[
            SizedBox(height: v.spacing.sm),
            SizedBox(
              height: v.ergonomics.minTouchTarget,
              child: TextButton(
                key: const Key('settings.backgroundCues.enable'),
                onPressed: controller.requestBackgroundCueAccess,
                child: Text(
                  context.l10n.backgroundCuesEnable,
                  style: v.typography.labelLarge.copyWith(
                    color: v.colors.accent,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BreakReminderToggle extends StatelessWidget {
  const _BreakReminderToggle({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final fields = controller.fields;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
      decoration: v.components.card.toDecoration(),
      child: Material(
        type: MaterialType.transparency,
        child: SwitchListTile(
          key: const Key('settings.breakReminder'),
          contentPadding: EdgeInsets.zero,
          value: fields.breakReminder,
          onChanged: (on) =>
              controller.setFields(fields.copyWith(breakReminder: on)),
          title: Text(context.l10n.suggestBreaks, style: v.typography.labelLarge),
          subtitle: Text(
            context.l10n.suggestBreaksDetail,
            style: v.typography.bodySmall,
          ),
        ),
      ),
    );
  }
}

class _KeepAwakeToggle extends StatelessWidget {
  const _KeepAwakeToggle({required this.controller});
  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: v.spacing.md),
      decoration: v.components.card.toDecoration(),
      // A transparent Material between the decoration and the tile: without
      // one, the tile paints its ink on an ancestor the decoration covers.
      child: Material(
        type: MaterialType.transparency,
        child: SwitchListTile(
          key: const Key('settings.keepAwake'),
          contentPadding: EdgeInsets.zero,
          value: controller.keepScreenOn,
          onChanged: controller.setKeepScreenOn,
          title: Text(
            context.l10n.keepAwake,
            style: v.typography.labelLarge,
          ),
          subtitle: Text(
            context.l10n.keepAwakeDetail,
            style: v.typography.bodySmall,
          ),
        ),
      ),
    );
  }
}
