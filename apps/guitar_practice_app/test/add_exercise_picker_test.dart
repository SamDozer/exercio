import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/features/routines/catalog_picker.dart';
import 'package:guitar_practice_app/theme/theme_adapter.dart';
import 'package:guitar_practice_app/theme/theme_registry.dart';
import 'package:practice_core/practice_core.dart';

import 'support/fake_recent_exercises.dart';

Widget _under(Widget child) => MaterialApp(
      theme: toThemeData(ThemeRegistry.defaultTheme),
      home: Scaffold(body: child),
    );

Widget _picker(
  FakeRecentExerciseQuery query, {
  String? scopeCategoryId,
}) =>
    _under(
      CatalogPickerSheet(
        title: 'Add exercise',
        topicsOnly: true,
        scopeCategoryId: scopeCategoryId,
        recentQuery: query,
      ),
    );

/// Brings a widget that exists but sits below the fold into view.
Future<void> _reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.pumpAndSettle();
}

/// How many of the user's own exercises are actually built.
int _exerciseRows(WidgetTester tester) => tester
    .widgetList(
      find.byWidgetPredicate(
        (w) => w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('picker.exercise.'),
      ),
    )
    .length;

void main() {
  group('how many recents are shown', () {
    testWidgets('none at all is not an empty section', (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery(const [])));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 0);
      expect(find.text('Recent exercises'), findsNothing);
      expect(find.byKey(const Key('picker.recent.expand')), findsNothing);
    });

    testWidgets('one is shown with no expand control', (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery.of(1)));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 1);
      expect(find.byKey(const Key('picker.recent.expand')), findsNothing);
    });

    testWidgets('exactly three is shown with no expand control',
        (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery.of(3)));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 3);
      expect(find.byKey(const Key('picker.recent.expand')), findsNothing);
    });

    testWidgets('four shows three plus an expand control', (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery.of(4)));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 3);
      expect(find.text('Show all 4'), findsOneWidget);
    });

    testWidgets('nineteen shows exactly three, never nineteen',
        (tester) async {
      final query = FakeRecentExerciseQuery.of(19);
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 3);
      expect(find.text('Show all 19'), findsOneWidget);
      expect(
        query.requestedLimits,
        [CatalogPickerSheet.collapsedRecentCount],
        reason: 'collapsed asks for three rows, not nineteen',
      );
    });
  });

  group('expanding and collapsing', () {
    testWidgets('expanding shows them all, collapsing returns to three',
        (tester) async {
      final query = FakeRecentExerciseQuery.of(19);
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();
      expect(_exerciseRows(tester), 3);

      await tester.tap(find.byKey(const Key('picker.recent.expand')));
      await tester.pumpAndSettle();

      expect(find.text('Show less'), findsOneWidget);
      // Lazily built, so only a screenful is constructed — but well past three.
      expect(_exerciseRows(tester), greaterThan(3));
      expect(query.requestedLimits, [3, 19]);

      // "Show less" now sits below nineteen rows, which is where it belongs.
      await _reveal(tester, find.byKey(const Key('picker.recent.expand')));
      await tester.tap(find.byKey(const Key('picker.recent.expand')));
      await tester.pumpAndSettle();

      expect(query.requestedLimits, [3, 19, 3],
          reason: 'collapsing asks for three again, not nineteen');
      expect(find.text('Show all 19'), findsOneWidget);
      expect(find.text('Show less'), findsNothing);
    });

    testWidgets('reopening the picker starts collapsed again',
        (tester) async {
      final query = FakeRecentExerciseQuery.of(19);

      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('picker.recent.expand')));
      await tester.pumpAndSettle();
      expect(find.text('Show less'), findsOneWidget);


      // A second opening is a fresh sheet. Expansion is view state and is not
      // persisted anywhere.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 3);
      expect(find.text('Show all 19'), findsOneWidget);
    });

    testWidgets('an unreadable library leaves the picker usable',
        (tester) async {
      final query = FakeRecentExerciseQuery.of(19)..throwOnLoad = true;
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 0);
      // The catalog is still there, and typing still creates.
      expect(find.byKey(const Key('picker.search')), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('picker.search')),
        'My own thing',
      );
      await tester.pumpAndSettle();
      expect(find.text('Create "My own thing"'), findsOneWidget);
    });
  });

  group('what "recent" is relevant to', () {
    testWidgets('a Technique section asks for Technique recents',
        (tester) async {
      final query = FakeRecentExerciseQuery.of(
        6,
        matchingCategory: 'category:technique',
      );
      await tester.pumpWidget(
        _picker(query, scopeCategoryId: 'category:technique'),
      );
      await tester.pumpAndSettle();

      expect(query.requestedCategories, ['category:technique']);
      expect(find.text('Recent in Technique'), findsOneWidget);
      expect(find.text('Recommended for Technique'), findsOneWidget);
    });

    testWidgets('a Picking section asks for Picking recents', (tester) async {
      final query = FakeRecentExerciseQuery.of(
        6,
        matchingCategory: 'category:picking',
      );
      await tester.pumpWidget(
        _picker(query, scopeCategoryId: 'category:picking'),
      );
      await tester.pumpAndSettle();

      expect(query.requestedCategories, ['category:picking']);
      expect(find.text('Recent in Picking'), findsOneWidget);
    });

    testWidgets('relevant ones come first', (tester) async {
      final query = FakeRecentExerciseQuery([
        const RecentExercise(id: 'ex-theory', name: 'Interval Drill'),
        const RecentExercise(
          id: 'ex-vibrato',
          name: 'Vibrato Exercise',
          matchesCategory: true,
        ),
      ]);
      await tester.pumpWidget(
        _picker(query, scopeCategoryId: 'category:technique'),
      );
      await tester.pumpAndSettle();

      // Recommendations lead in a classified section, so the recents sit
      // below them — exactly as the picker is meant to read.
      await _reveal(tester, find.byKey(const Key('picker.exercise.ex-theory')));
      expect(
        tester.getTopLeft(find.text('Vibrato Exercise')).dy,
        lessThan(tester.getTopLeft(find.text('Interval Drill')).dy),
      );
    });

    testWidgets('one from elsewhere says so rather than pretending',
        (tester) async {
      final query = FakeRecentExerciseQuery([
        const RecentExercise(
          id: 'ex-vibrato',
          name: 'Vibrato Exercise',
          matchesCategory: true,
        ),
        const RecentExercise(id: 'ex-theory', name: 'Interval Drill'),
      ]);
      await tester.pumpWidget(
        _picker(query, scopeCategoryId: 'category:technique'),
      );
      await tester.pumpAndSettle();
      await _reveal(tester, find.byKey(const Key('picker.exercise.ex-theory')));

      expect(find.text('From your other practice'), findsOneWidget);
    });

    testWidgets('recommendations and recents stay separate lists',
        (tester) async {
      await tester.pumpWidget(
        _picker(
          FakeRecentExerciseQuery.of(4),
          scopeCategoryId: 'category:technique',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Recommended for Technique'), findsOneWidget);
      await _reveal(tester, find.text('Recent in Technique'));

      // Two labelled lists, never one merged one.
      expect(find.text('Recent in Technique'), findsOneWidget);
    });
  });

  group('search', () {
    testWidgets('works without expanding first', (tester) async {
      final query = FakeRecentExerciseQuery.of(19);
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('picker.search')), 'Exercise 1');
      await tester.pumpAndSettle();

      expect(query.searches, ['Exercise 1']);
      expect(find.text('Your exercises'), findsOneWidget);
      expect(_exerciseRows(tester), greaterThan(3));
    });

    testWidgets('reaches an exercise far past the first three',
        (tester) async {
      final query = FakeRecentExerciseQuery([
        for (var i = 0; i < 30; i++)
          RecentExercise(id: 'ex-$i', name: 'Filler $i'),
        // Deliberately NOT a catalog topic name, so finding it proves the
        // library was searched rather than the Practice Library.
        const RecentExercise(id: 'ex-target', name: 'My Vibrato Killer'),
      ]);
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();
      expect(find.text('My Vibrato Killer'), findsNothing);

      await tester.enterText(find.byKey(const Key('picker.search')), 'vib');
      await tester.pumpAndSettle();

      expect(find.text('My Vibrato Killer'), findsOneWidget);
    });

    testWidgets('searching also reaches the catalog, not only the library',
        (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery.of(19)));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('picker.search')), 'vibrato');
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('picker.result.topic:technique:vibrato')),
        findsOneWidget,
      );
    });

    testWidgets('clearing the search returns to three collapsed recents',
        (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery.of(19)));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('picker.search')), 'Exercise');
      await tester.pumpAndSettle();
      expect(_exerciseRows(tester), greaterThan(3));

      await tester.enterText(find.byKey(const Key('picker.search')), '');
      await tester.pumpAndSettle();

      expect(_exerciseRows(tester), 3);
      expect(find.text('Show all 19'), findsOneWidget);
    });
  });

  group('choosing', () {
    testWidgets('an exercise is chosen by identity, not by name',
        (tester) async {
      CatalogChoice? chosen;

      await tester.pumpWidget(
        MaterialApp(
          theme: toThemeData(ThemeRegistry.defaultTheme),
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                chosen = await showCatalogPicker(
                  context,
                  title: 'Add exercise',
                  topicsOnly: true,
                  recentQuery: FakeRecentExerciseQuery([
                    const RecentExercise(id: 'ex-7', name: 'Same Name'),
                    const RecentExercise(id: 'ex-8', name: 'Same Name'),
                  ]),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('picker.exercise.ex-8')));
      await tester.pumpAndSettle();

      expect(chosen, isNotNull);
      expect(chosen!.exerciseId, 'ex-8');
      expect(chosen!.name, 'Same Name');
      expect(chosen!.isCustom, isFalse);
    });
  });

  group('a very large library', () {
    testWidgets('a thousand exercises still builds three rows',
        (tester) async {
      final query = FakeRecentExerciseQuery.of(1000);

      final watch = Stopwatch()..start();
      await tester.pumpWidget(_picker(query));
      await tester.pumpAndSettle();
      watch.stop();

      expect(_exerciseRows(tester), 3);
      expect(query.requestedLimits, [3]);
      expect(watch.elapsedMilliseconds, lessThan(3000));
    });

    testWidgets('expanding a thousand still builds only what fits',
        (tester) async {
      await tester.pumpWidget(_picker(FakeRecentExerciseQuery.of(1000)));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('picker.recent.expand')));
      await tester.pumpAndSettle();

      // The list is lazy: a thousand rows exist, a screenful is built.
      expect(_exerciseRows(tester), lessThan(60));
      expect(find.text('Show less'), findsOneWidget);
    });
  });
}
