import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/app/seed_content.dart';
import 'package:guitar_practice_app/l10n/l10n.dart';
import 'package:guitar_practice_app/l10n/terms/terms.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:drift/native.dart';

import 'all_terms.dart';

Map<String, dynamic> _arb(String language) =>
    jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
        as Map<String, dynamic>;

Set<String> _placeholders(String text) => {
      for (final match in RegExp(r'\{([a-zA-Z]+)[,}]').allMatches(text))
        match[1]!,
    };

void main() {
  final others = kLanguageNames.keys.where((code) => code != 'en').toList();
  final english = _arb('en');
  final keys = english.keys.where((key) => !key.startsWith('@')).toSet();

  setUpAll(() => initializeDateFormatting());
  tearDown(() => currentL10n = lookupAppLocalizations(const Locale('en')));

  test('Settings offers exactly the languages the app was built with', () {
    expect(
      kLanguageNames.keys.toSet(),
      {for (final l in AppLocalizations.supportedLocales) l.languageCode},
    );
    expect(kTerms.keys.toSet(), others.toSet());
  });

  for (final language in others) {
    group(language, () {
      final arb = _arb(language);
      final terms = kTerms[language]!;
      final l = lookupAppLocalizations(Locale(language));

      test('has every text, with the same placeholders', () {
        expect(arb.keys.where((k) => !k.startsWith('@')).toSet(), keys);
        for (final key in keys) {
          final text = arb[key] as String;
          expect(text.trim(), isNotEmpty, reason: key);
          expect(
            _placeholders(text),
            _placeholders(english[key] as String),
            reason: key,
          );
        }
      });

      test('has every name and sentence of the practice library', () {
        expect(allTerms().difference(terms.keys.toSet()), isEmpty);
        expect(terms.keys.toSet().difference(allTerms()), isEmpty);
        expect(terms.values.where((t) => t.trim().isEmpty), isEmpty);
      });

      test('uses the digits 0-9 and no em dash', () {
        final texts = [
          for (final key in keys) arb[key] as String,
          ...terms.values,
          l.day(DateTime(2026, 12, 24)),
          l.duration(const Duration(minutes: 95)),
        ];
        final wrong = RegExp('[٠-٩۰-۹०-९—]');
        expect(texts.where(wrong.hasMatch), isEmpty);
      });

      test('names every practice path and reason', () {
        for (final mission in Mission.values) {
          final result = DnaEngine.compute(
            GuitarDNAProfile(
              id: 'dna',
              createdAtUtc: DateTime.utc(2026),
              updatedAtUtc: DateTime.utc(2026),
              mission: mission,
              sessionDurationMinutes: 45,
              daysPerWeek: 5,
              experience: ExperienceProfile.values.first,
              weakness: Weakness.values.first,
              dreamSkill: DreamSkill.values.first,
            ),
          );
          final name = l.pathName(result.pathName);
          expect(name, contains(' · '), reason: result.pathName);
          for (final half in name.split(' · ')) {
            expect(terms.values, contains(half), reason: result.pathName);
          }
        }
        expect(
          l.reason(const RecommendationReason(
              source: 'Song', detail: 'Little Wing')),
          '${terms['Song']}: Little Wing',
        );
      });
    });
  }

  test('counts read right in Arabic and Russian', () {
    final ar = lookupAppLocalizations(const Locale('ar'));
    final arabic = {
      for (final n in [0, 1, 2, 3, 11, 100]) ar.spokenMinutes(n)
    };
    expect(arabic, hasLength(6));
    final ru = lookupAppLocalizations(const Locale('ru'));
    expect(
      [
        for (final n in [1, 2, 5, 11, 21, 22, 25]) ru.spokenMinutes(n)
      ],
      [
        '1 минута', '2 минуты', '5 минут', '11 минут', //
        '21 минута', '22 минуты', '25 минут',
      ],
    );
  });

  test('a tempo keeps its order and leaves the next number alone', () {
    for (final language in ['ar', 'fa']) {
      final l10n = lookupAppLocalizations(Locale(language));
      // Left-to-right mark, the tempo, right-to-left mark. Without the last
      // one, "84 BPM · 5 min" shows the 5 on the wrong side of its unit.
      const tempo = '\u200e84 BPM\u200f';
      expect(l10n.bpmValue(84), tempo);
      expect(l10n.useBpm(84), contains(tempo));
      expect(l10n.startsAt(84), contains(tempo));
    }
  });

  test('fingerings keep their order in right-to-left text', () {
    for (final language in ['ar', 'fa']) {
      for (final text in kTerms[language]!.values) {
        // Without the mark, 1-2-3-4 is displayed as 4-3-2-1.
        expect(text, isNot(matches(RegExp(r'(^|[^\u200e\d-])\d-\d'))));
      }
    }
  });

  test('a topic is found by its own name and by its English one', () {
    currentL10n = lookupAppLocalizations(const Locale('ru'));
    for (final query in ['Переменный', 'alternate pick']) {
      final found = CatalogSearch.search(query, translate: translatedName);
      expect(found.first.name, 'Переменный штрих', reason: query);
    }
  });

  test('the example routine is written in the language of the app', () async {
    currentL10n = lookupAppLocalizations(const Locale('ar'));
    final db = PracticeDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final content = DriftContentRepository(db);
    await SeedContent.seedIfEmpty(content, DateTime.utc(2026));

    final routine = (await content.listSessionTemplates()).single;
    expect(routine.name, kTerms['ar']![SeedContent.routineName]);
  });
}
