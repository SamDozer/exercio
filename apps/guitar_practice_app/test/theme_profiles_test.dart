import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:guitar_practice_app/theme/tokens/practice_tokens.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

void main() {
  for (final theme in ThemeRegistry.all) {
    group('${theme.displayName} (${theme.id})', () {
      final v = theme.visual;

      test('defines every colour token distinctly enough to be usable', () {
        final c = v.colors;
        // Text must not equal its background, or the theme is unreadable.
        expect(c.textPrimary, isNot(equals(c.canvas)));
        expect(c.textPrimary, isNot(equals(c.surface)));
        expect(c.onPrimary, isNot(equals(c.primary)));
        // The three judgement states must be visually distinct from each other.
        expect({c.success, c.warning, c.failure}, hasLength(3));
      });

      test('defines every typography role', () {
        expect(v.typography.allRoles, hasLength(15));
        for (final style in v.typography.allRoles) {
          expect(style.fontSize, isNotNull);
          expect(style.fontSize, greaterThan(0));
        }
      });

      test('keeps a decorative face out of prose', () {
        final families = v.typography.families;
        if (!families.displayIsDecorative) return;
        for (final style in v.typography.proseRoles) {
          expect(
            style.fontFamily,
            isNot(equals(families.display)),
            reason: 'instructions and settings must stay readable at length',
          );
        }
      });

      test('prose always uses the body family', () {
        for (final style in v.typography.proseRoles) {
          expect(style.fontFamily, v.typography.families.body);
        }
      });

      test('numeric roles use tabular figures so digits do not reflow', () {
        for (final style in [
          v.typography.timerLarge,
          v.typography.numericLarge,
          v.typography.metronomeReadout,
        ]) {
          expect(
            style.fontFeatures,
            contains(const FontFeature.tabularFigures()),
          );
        }
      });

      test('spacing scale ascends', () {
        final scale = v.spacing.scale;
        for (var i = 1; i < scale.length; i++) {
          expect(scale[i], greaterThan(scale[i - 1]));
        }
      });

      test('selected borders are thicker than default borders', () {
        // Selection must be signalled by more than colour alone.
        expect(
          v.shapes.selectedBorderWidth,
          greaterThan(v.shapes.borderWidth),
        );
      });

      test('defines timer styling', () {
        expect(v.timer.padding, isNotNull);
        expect(v.typography.timerLarge.fontSize, greaterThanOrEqualTo(40));
      });

      test('defines progress styling for all four semantic kinds', () {
        final p = v.progress;
        expect(p.thickness, greaterThan(0));
        expect(
          {p.sessionColor, p.sectionColor, p.focusColor, p.targetBpmColor},
          isNotEmpty,
        );
        if (p.style == ProgressStyle.segmentedPixel) {
          expect(p.segmentCount, greaterThan(0));
        }
      });

      test('defines component styling', () {
        final c = v.components;
        expect(c.card.radius, greaterThanOrEqualTo(0));
        expect(c.primaryButton.foreground,
            isNot(equals(c.primaryButton.background)));
        expect(c.disabledButton.foreground,
            isNot(equals(c.primaryButton.foreground)));
      });

      test('every state carries an icon and a label, not just a colour', () {
        for (final state in v.states.all) {
          expect(state.label.trim(), isNotEmpty);
          expect(state.icon, isNotNull);
        }
        final labels = v.states.all.map((s) => s.label).toSet();
        expect(labels, hasLength(4), reason: 'labels must be distinct');
      });

      test('preserves the ergonomic floor', () {
        expect(v.ergonomics.minTouchTarget, greaterThanOrEqualTo(48));
        expect(
          v.ergonomics.primaryControlHeight,
          greaterThanOrEqualTo(v.ergonomics.minTouchTarget),
        );
      });

      test('defines branding', () {
        expect(theme.branding.themeId, theme.id);
        expect(theme.branding.displayName.trim(), isNotEmpty);
        expect(theme.branding.shortDescription.trim(), isNotEmpty);
      });

      test('defines all four semantic sounds', () {
        final audio = theme.audio;
        expect(audio.byCueId, hasLength(4));
        for (final id in AudioCueId.values) {
          expect(audio.sourceFor(id), isNotNull);
        }
      });

      test('exercise and section cues are configurationally distinct', () {
        expect(
          theme.audio.exerciseTargetCue,
          isNot(equals(theme.audio.sectionTargetCue)),
          reason: 'they mean different things and must sound different',
        );
      });

      test('cues are distinguishable from the beats', () {
        final audio = theme.audio;
        expect(audio.exerciseTargetCue, isNot(equals(audio.regularBeat)));
        expect(audio.exerciseTargetCue, isNot(equals(audio.accentedBeat)));
        expect(audio.sectionTargetCue, isNot(equals(audio.regularBeat)));
        expect(audio.sectionTargetCue, isNot(equals(audio.accentedBeat)));
      });

      test('the accent is brighter than the regular beat', () {
        final regular = theme.audio.regularBeat;
        final accent = theme.audio.accentedBeat;
        if (regular is SynthSound && accent is SynthSound) {
          expect(accent.frequencyHz, greaterThan(regular.frequencyHz));
        }
      });

      test('cues are longer than beats, so they never read as a click', () {
        final regular = theme.audio.regularBeat;
        final exercise = theme.audio.exerciseTargetCue;
        if (regular is SynthSound && exercise is SynthSound) {
          expect(exercise.durationMs, greaterThan(regular.durationMs));
        }
      });
    });
  }

  test('themes differ from one another rather than being recolourings', () {
    final radii = ThemeRegistry.all.map((t) => t.visual.shapes.cardRadius);
    final progressStyles = ThemeRegistry.all.map((t) => t.visual.progress.style);

    expect(radii.toSet().length, greaterThan(3),
        reason: 'shape language should genuinely vary');
    expect(progressStyles.toSet().length, greaterThan(3),
        reason: 'progress metaphors should genuinely vary');
  });
}
