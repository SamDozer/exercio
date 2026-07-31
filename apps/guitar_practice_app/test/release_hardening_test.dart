import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/dna/dna_answers.dart';
import 'package:guitar_practice_app/features/dna/dna_controller.dart';
import 'package:guitar_practice_app/features/dna/dna_onboarding_screen.dart';
import 'package:guitar_practice_app/features/dna/dna_result_screen.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_controller.dart';
import 'package:guitar_practice_app/features/dna/routine_draft_screen.dart';
import 'package:guitar_practice_app/features/dna/widgets/dna_radar_chart.dart';
import 'package:guitar_practice_app/features/routines/catalog_picker.dart';
import 'package:guitar_practice_app/features/routines/routine_repository_bundle.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';

import 'support/fake_recent_exercises.dart';

/// Release hardening for everything Stages 10.6 and 11 added.
///
/// The older screens already have their own layout, ergonomics and lifecycle
/// coverage. This is the same discipline applied to the screens that did not
/// exist when those tests were written.

final _utc = DateTime.utc(2026, 7, 31, 12);

GuitarDNAProfile _profile({int minutes = 60}) {
  final base = GuitarDNAProfile(
    id: 'dna-1',
    createdAtUtc: _utc,
    updatedAtUtc: _utc,
    mission: Mission.solosTellStories,
    sessionDurationMinutes: minutes,
    daysPerWeek: 5,
    experience: ExperienceProfile.repetitiveImproviser,
    weakness: Weakness.rhythm,
    dreamSkill: DreamSkill.improvise,
    inspirations: const [
      InspirationSelection(
        inspirationId: 'inspiration:guthrie-govan',
        traitIds: ['trait:govan:phrasing'],
      ),
    ],
    styles: const [MusicalStyle.fusion],
  );
  final result = DnaEngine.compute(base);
  return base.copyWith(
    computedCategoryWeights: result.categoryScores,
    generatedPathName: result.pathName,
    generatedSummary: result.summary,
  );
}

void main() {
  late PracticeDatabase db;
  late RoutineRepositories repositories;

  setUp(() {
    db = PracticeDatabase(NativeDatabase.memory());
    repositories = RoutineRepositories(
      content: DriftContentRepository(db),
      catalog: DriftCatalogRepository(db),
      recent: DriftRecentExerciseQuery(db),
    );
  });

  tearDown(() => db.close());

  Widget under(Widget child, {String themeId = 'studio_dark'}) => MaterialApp(
        theme: toThemeData(ThemeRegistry.resolve(themeId)),
        home: child,
      );

  /// The screens Stage 10.6 and Task 0 added, each buildable in isolation.
  Map<String, Widget Function()> screens() => {
        'Guitar DNA onboarding': () => const DnaOnboardingScreen(),
        'Guitar DNA result': () {
          final profile = _profile();
          return DnaResultScreen(
            profile: profile,
            result: DnaEngine.compute(profile),
          );
        },
        'routine draft': () => RoutineDraftScreen(
              controller: RoutineDraftController(
                repositories: repositories,
                profile: _profile(),
                now: () => _utc,
              ),
            ),
        'Add Exercise picker': () => Scaffold(
              body: CatalogPickerSheet(
                title: 'Add exercise',
                topicsOnly: true,
                scopeCategoryId: 'category:technique',
                recentQuery: FakeRecentExerciseQuery.of(
                  19,
                  matchingCategory: 'category:technique',
                ),
              ),
            ),
      };

  group('layout matrix', () {
    // A narrow phone, the S20 FE reference, a large phone, and landscape.
    const sizes = <String, Size>{
      'narrow phone': Size(320, 640),
      'normal phone': Size(412, 915),
      'large phone': Size(480, 1000),
      'landscape': Size(915, 412),
    };

    for (final entry in screens().entries) {
      for (final size in sizes.entries) {
        testWidgets('${entry.key} lays out at ${size.key}', (tester) async {
          tester.view.physicalSize = size.value;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          await tester.pumpWidget(under(entry.value()));
          await tester.pumpAndSettle();

          // Overflow is reported as an exception in tests; nothing may throw.
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('text scaling', () {
    // 100% through 200%. Usable beats pixel-identical: the requirement is that
    // nothing throws and nothing is clipped away, not that it looks the same.
    for (final scale in const [1.0, 1.3, 1.6, 2.0]) {
      for (final entry in screens().entries) {
        testWidgets('${entry.key} survives ${(scale * 100).round()}% text',
            (tester) async {
          tester.view.physicalSize = const Size(412, 915);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          await tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(scale)),
              child: under(entry.value()),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('every theme', () {
    for (final theme in ThemeRegistry.all) {
      testWidgets('the result card renders under ${theme.displayName}',
          (tester) async {
        final profile = _profile();
        await tester.pumpWidget(
          under(
            DnaResultScreen(
              profile: profile,
              result: DnaEngine.compute(profile),
            ),
            themeId: theme.id,
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byKey(const Key('dna.radar')), findsOneWidget);
      });
    }
  });

  group('touch targets', () {
    testWidgets('every questionnaire answer clears 48 logical pixels',
        (tester) async {
      await tester.pumpWidget(under(const DnaOnboardingScreen()));
      await tester.pumpAndSettle();

      for (final mission in Mission.values) {
        final finder = find.byKey(Key('dna.mission.${mission.name}'));
        await tester.scrollUntilVisible(
          finder,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(
          tester.getSize(finder).height,
          greaterThanOrEqualTo(48),
          reason: mission.name,
        );
      }
    });

    testWidgets('Continue and Back clear 48 logical pixels', (tester) async {
      await tester.pumpWidget(under(const DnaOnboardingScreen()));
      await tester.pumpAndSettle();

      expect(
        tester.getSize(find.byKey(const Key('dna.next'))).height,
        greaterThanOrEqualTo(48),
      );
      expect(
        tester.getSize(find.byKey(const Key('dna.back'))).height,
        greaterThanOrEqualTo(48),
      );
    });

    testWidgets('the recents expand control clears 48 logical pixels',
        (tester) async {
      await tester.pumpWidget(
        under(
          Scaffold(
            body: CatalogPickerSheet(
              title: 'Add exercise',
              topicsOnly: true,
              recentQuery: FakeRecentExerciseQuery.of(19),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        tester.getSize(find.byKey(const Key('picker.recent.expand'))).height,
        greaterThanOrEqualTo(48),
      );
    });
  });

  group('spoken labels', () {
    testWidgets('a chosen answer is announced as chosen, not merely coloured',
        (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(under(const DnaOnboardingScreen()));
      await tester.pumpAndSettle();

      final finder = find.byKey(const Key('dna.mission.ridiculousGroove'));
      expect(tester.getSemantics(finder), isSemantics(isSelected: false));

      await tester.tap(finder);
      await tester.pumpAndSettle();
      expect(tester.getSemantics(finder), isSemantics(isSelected: true));
      handle.dispose();
    });

    testWidgets('a disabled Continue says it is disabled', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(under(const DnaOnboardingScreen()));
      await tester.pumpAndSettle();

      expect(
        tester.getSemantics(find.byKey(const Key('dna.next'))),
        isSemantics(isEnabled: false, hasEnabledState: true),
      );
      handle.dispose();
    });

    testWidgets('the expand control announces its state', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        under(
          Scaffold(
            body: CatalogPickerSheet(
              title: 'Add exercise',
              topicsOnly: true,
              recentQuery: FakeRecentExerciseQuery.of(19),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final finder = find.byKey(const Key('picker.recent.expand'));
      expect(tester.getSemantics(finder), isSemantics(label: 'Show all 19'));

      await tester.tap(finder);
      await tester.pumpAndSettle();
      expect(tester.getSemantics(finder), isSemantics(label: 'Show less'));
      handle.dispose();
    });

    testWidgets('the radar chart reads as words', (tester) async {
      final result = DnaEngine.compute(_profile());
      final spoken = DnaRadarChart.describe(result.dimensions);

      // Every dimension, each with a plain band — no numbers, no polygon.
      for (final dimension in DnaDimension.values) {
        expect(spoken, contains('${dimension.label}: '));
      }
      expect(spoken, isNot(contains('0.')));
    });
  });

  group('lifecycle', () {
    testWidgets('entering and leaving the draft repeatedly leaves nothing '
        'behind', (tester) async {
      for (var pass = 0; pass < 5; pass++) {
        final controller = RoutineDraftController(
          repositories: repositories,
          profile: _profile(),
          now: () => _utc,
        );
        await tester.pumpWidget(
          under(RoutineDraftScreen(controller: controller)),
        );
        await tester.pumpAndSettle();

        controller.setMinutes(0, 12);
        await tester.pumpAndSettle();

        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();

        // Nothing listens any more, so this must be inert rather than throw.
        controller.regenerate();
        controller.dispose();
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('a DNA controller disposed mid-load does not notify after',
        (tester) async {
      final dna = DnaController(repository: DriftDnaRepository(db));
      final loading = dna.load();
      dna.dispose();
      await loading;

      expect(tester.takeException(), isNull);
    });

    testWidgets('closing the picker while a query is in flight is safe',
        (tester) async {
      await tester.pumpWidget(
        under(
          Scaffold(
            body: CatalogPickerSheet(
              title: 'Add exercise',
              topicsOnly: true,
              recentQuery: FakeRecentExerciseQuery.of(19),
            ),
          ),
        ),
      );
      // Torn down before the first load can land.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });

    testWidgets('the questionnaire can be opened and abandoned repeatedly',
        (tester) async {
      for (var pass = 0; pass < 5; pass++) {
        final answers = DnaAnswers()..mission = Mission.techniqueUnreal;
        await tester.pumpWidget(under(DnaOnboardingScreen(initial: answers)));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('dna.next')));
        await tester.pumpAndSettle();

        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  });

  group('nothing fails silently', () {
    testWidgets('a routine that cannot be saved says so', (tester) async {
      final controller = RoutineDraftController(
        repositories: repositories,
        profile: _profile(),
        now: () => _utc,
      );
      // Remove every section, which is the one state that cannot be saved.
      while (controller.sections.isNotEmpty) {
        controller.removeSection(0);
      }

      final id = await controller.save();
      expect(id, isNull);
      expect(controller.error, isNotNull);
      expect(controller.error, contains('at least one section'));
      expect(controller.error, isNot(contains('Exception')),
          reason: 'a person reads this, not a stack trace');
      controller.dispose();
    });

    testWidgets('storage that fails is reported, not swallowed',
        (tester) async {
      final dna = DnaController(repository: _FailingDnaRepository());

      await dna.load();
      expect(dna.hasProfile, isFalse);
      expect(dna.error, startsWith('Could not load'));

      final saved = await dna.save(_profile());
      expect(saved, isNull);
      expect(dna.error, startsWith('Could not save'));

      await dna.reset();
      expect(dna.error, startsWith('Could not reset'));

      // Understandable, and without a stack trace on screen.
      expect(dna.error, isNot(contains('#0')));
      dna.dispose();
    });
  });
}

/// Storage that always fails, so the error path is exercised deterministically.
///
/// A closed drift database is not enough: it does not reliably throw, and a
/// test that passes because nothing went wrong proves nothing about what
/// happens when something does.
class _FailingDnaRepository implements DnaRepository {
  @override
  Future<GuitarDNAProfile?> load() async => throw StateError('disk gone');

  @override
  Future<void> save(GuitarDNAProfile profile) async =>
      throw StateError('disk gone');

  @override
  Future<void> clear() async => throw StateError('disk gone');
}
