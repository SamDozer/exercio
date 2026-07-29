import 'package:flutter/material.dart';

import '../theme/practice_theme.dart';
import '../theme/theme_adapter.dart';
import '../theme/theme_registry.dart';
import '../theme/tokens/component_tokens.dart';
import '../theme/widgets/themed_progress.dart';

/// TEMPORARY. Development harness for verifying Stage 4 only.
///
/// This is not the practice screen, the session editor, or settings. It exists
/// to prove that **one widget tree** renders every registered theme, and it is
/// deleted once real screens exist.
class ThemeHarnessApp extends StatefulWidget {
  const ThemeHarnessApp({super.key});

  @override
  State<ThemeHarnessApp> createState() => _ThemeHarnessAppState();
}

class _ThemeHarnessAppState extends State<ThemeHarnessApp> {
  String _themeId = ThemeRegistry.defaultThemeId;

  @override
  Widget build(BuildContext context) {
    // Theme switching happens ABOVE the feature tree: resolve, adapt, apply.
    final theme = ThemeRegistry.resolve(_themeId);

    return MaterialApp(
      title: 'Theme Harness',
      debugShowCheckedModeBanner: false,
      theme: toThemeData(theme),
      home: ThemeHarnessScreen(
        selectedThemeId: _themeId,
        onThemeSelected: (id) => setState(() => _themeId = id),
      ),
    );
  }
}

/// The single widget tree that must render under every theme.
///
/// It reads tokens only. It contains no theme id check, no switch on the theme,
/// and no theme-specific branch of any kind.
class ThemeHarnessScreen extends StatelessWidget {
  const ThemeHarnessScreen({
    required this.selectedThemeId,
    required this.onThemeSelected,
    super.key,
  });

  final String selectedThemeId;
  final ValueChanged<String> onThemeSelected;

  @override
  Widget build(BuildContext context) {
    final theme = context.practiceTheme;
    final v = theme.visual;
    final space = v.spacing;

    return Scaffold(
      backgroundColor: v.colors.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ThemeSelector(
                selectedThemeId: selectedThemeId,
                onThemeSelected: onThemeSelected,
              ),
              SizedBox(height: space.lg),
              _Branding(theme: theme),
              SizedBox(height: space.lg),
              _Timer(theme: theme),
              SizedBox(height: space.lg),
              _ProgressBlock(theme: theme),
              SizedBox(height: space.lg),
              _Buttons(theme: theme),
              SizedBox(height: space.lg),
              _ExerciseRows(theme: theme),
              SizedBox(height: space.lg),
              _InputBlock(theme: theme),
              SizedBox(height: space.lg),
              _StateBlock(theme: theme),
              SizedBox(height: space.lg),
              _NavigationBlock(theme: theme),
              SizedBox(height: space.xl),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeSelector extends StatelessWidget {
  const _ThemeSelector({
    required this.selectedThemeId,
    required this.onThemeSelected,
  });

  final String selectedThemeId;
  final ValueChanged<String> onThemeSelected;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;

    return Wrap(
      key: const Key('harness.themeSelector'),
      spacing: v.spacing.sm,
      runSpacing: v.spacing.sm,
      children: ThemeRegistry.all.map((theme) {
        final isSelected = theme.id == selectedThemeId;
        final style =
            isSelected ? v.components.selectedCard : v.components.card;

        return InkWell(
          key: Key('harness.theme.${theme.id}'),
          onTap: () => onThemeSelected(theme.id),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: v.ergonomics.minTouchTarget,
            ),
            child: Container(
              decoration: style.toDecoration(),
              padding: EdgeInsets.symmetric(
                horizontal: v.spacing.md,
                vertical: v.spacing.sm,
              ),
              alignment: Alignment.center,
              child: Text(theme.displayName, style: v.typography.labelMedium),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _Branding extends StatelessWidget {
  const _Branding({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          theme.branding.displayName,
          key: const Key('harness.title'),
          style: v.typography.displayLarge,
        ),
        SizedBox(height: v.spacing.xs),
        Text(theme.branding.shortDescription, style: v.typography.bodyMedium),
        SizedBox(height: v.spacing.xs),
        Text(
          'Secondary supporting text, for readability at length.',
          style: v.typography.bodySmall,
        ),
      ],
    );
  }
}

class _Timer extends StatelessWidget {
  const _Timer({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;
    final t = v.timer;

    return Container(
      key: const Key('harness.timer'),
      padding: t.padding,
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(t.radius),
        border: t.framed || t.borderWidth > 0
            ? Border.all(color: t.borderColor, width: t.borderWidth)
            : null,
        boxShadow: t.hasGlow
            ? [BoxShadow(color: t.glowColor!, blurRadius: t.glowRadius)]
            : null,
      ),
      child: Column(
        children: [
          // Feature logic supplies only the value. The theme decides the look.
          FittedBox(
            child: Text(
              '42:18',
              style: v.typography.timerLarge.copyWith(color: t.primaryColor),
            ),
          ),
          SizedBox(height: v.spacing.xs),
          Text(
            'of 60:00 · Technique',
            style: v.typography.labelMedium.copyWith(color: t.secondaryColor),
          ),
          SizedBox(height: v.spacing.sm),
          FittedBox(
            child: Text(
              '126 BPM',
              key: const Key('harness.bpm'),
              style: v.typography.metronomeReadout,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBlock extends StatelessWidget {
  const _ProgressBlock({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;
    final p = v.progress;

    Widget row(String label, double value, Color color, Key key) => Padding(
          padding: EdgeInsets.only(bottom: v.spacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: v.typography.labelMedium),
              SizedBox(height: v.spacing.xs),
              ThemedProgress(key: key, value: value, tokens: p, color: color),
            ],
          ),
        );

    return Column(
      children: [
        row('Session', 0.62, p.sessionColor, const Key('harness.progress.session')),
        row('Section', 0.35, p.sectionColor, const Key('harness.progress.section')),
        row('Focus', 0.80, p.focusColor, const Key('harness.progress.focus')),
        row('Target BPM', 0.45, p.targetBpmColor,
            const Key('harness.progress.targetBpm')),
      ],
    );
  }
}

class _Buttons extends StatelessWidget {
  const _Buttons({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;

    Widget button(ButtonStyleTokens style, String label, Key key,
            {bool enabled = true}) =>
        Container(
          key: key,
          height: v.ergonomics.primaryControlHeight,
          margin: EdgeInsets.only(bottom: v.spacing.sm),
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(style.radius),
            border: Border.all(
              color: style.borderColor,
              width: style.borderWidth,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: v.typography.labelLarge.copyWith(color: style.foreground),
          ),
        );

    return Column(
      children: [
        button(v.components.primaryButton, 'START FOCUS',
            const Key('harness.button.primary')),
        button(v.components.secondaryButton, 'Pause',
            const Key('harness.button.secondary')),
        button(v.components.destructiveButton, 'End session',
            const Key('harness.button.destructive')),
        button(v.components.disabledButton, 'Unavailable',
            const Key('harness.button.disabled')),
      ],
    );
  }
}

class _ExerciseRows extends StatelessWidget {
  const _ExerciseRows({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;

    Widget row(SurfaceStyle style, String name, String meta, Key key) =>
        Container(
          key: key,
          constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
          margin: EdgeInsets.only(bottom: v.spacing.sm),
          padding: EdgeInsets.all(v.spacing.md),
          decoration: style.toDecoration(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(name, style: v.typography.bodyLarge)),
              Text(meta, style: v.typography.numericMedium),
            ],
          ),
        );

    return Column(
      children: [
        row(v.components.selectedExerciseRow, 'Alternate Picking', '120',
            const Key('harness.row.selected')),
        row(v.components.exerciseRow, 'Legato', '96',
            const Key('harness.row.unselected')),
      ],
    );
  }
}

class _InputBlock extends StatelessWidget {
  const _InputBlock({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;
    return Container(
      key: const Key('harness.input'),
      constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
      padding: EdgeInsets.all(v.spacing.md),
      decoration: v.components.input.toDecoration(),
      child: Text(
        'Minor legato over 4 strings',
        style: v.typography.bodyMedium,
      ),
    );
  }
}

class _StateBlock extends StatelessWidget {
  const _StateBlock({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;

    // Every state shows icon + label + colour. Colour is never alone.
    Widget chip(StatePresentation state, Key key) => Container(
          key: key,
          constraints: BoxConstraints(minHeight: v.ergonomics.minTouchTarget),
          padding: EdgeInsets.symmetric(
            horizontal: v.spacing.md,
            vertical: v.spacing.sm,
          ),
          decoration: BoxDecoration(
            color: v.components.chip.background,
            borderRadius: BorderRadius.circular(v.components.chip.radius),
            border: Border.all(color: state.color, width: state.borderWidth),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(state.icon, color: state.color, size: 20),
              SizedBox(width: v.spacing.xs),
              Text(
                state.label,
                style: v.typography.labelMedium.copyWith(color: state.color),
              ),
            ],
          ),
        );

    return Wrap(
      spacing: v.spacing.sm,
      runSpacing: v.spacing.sm,
      children: [
        chip(v.states.clean, const Key('harness.state.clean')),
        chip(v.states.shaky, const Key('harness.state.shaky')),
        chip(v.states.failed, const Key('harness.state.failed')),
        chip(v.states.unrated, const Key('harness.state.unrated')),
      ],
    );
  }
}

class _NavigationBlock extends StatelessWidget {
  const _NavigationBlock({required this.theme});
  final PracticeTheme theme;

  @override
  Widget build(BuildContext context) {
    final v = theme.visual;
    final nav = v.navigation;

    Widget item(String label, bool selected, Key key) => Expanded(
          child: Container(
            key: key,
            height: v.ergonomics.minTouchTarget,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: selected ? nav.selectedIndicator : Colors.transparent,
                  width: nav.indicatorHeight,
                ),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: v.typography.labelMedium.copyWith(
                color: selected
                    ? nav.selectedForeground
                    : nav.unselectedForeground,
              ),
            ),
          ),
        );

    return Container(
      color: nav.background,
      child: Row(
        children: [
          item('Practice', true, const Key('harness.nav.selected')),
          item('Library', false, const Key('harness.nav.unselected')),
          item('History', false, const Key('harness.nav.other')),
        ],
      ),
    );
  }
}
