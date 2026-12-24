import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:practice_core/practice_core.dart';

import 'generated/app_localizations.dart';
import 'generated/app_localizations_en.dart';
import 'terms/terms.dart';

export 'generated/app_localizations.dart';

/// The languages offered in Settings, each written in its own language.
const Map<String, String> kLanguageNames = {
  'en': 'English',
  'ar': 'العربية',
  'fa': 'فارسی',
  'es': 'Español',
  'pt': 'Português (Brasil)',
  'fr': 'Français',
  'de': 'Deutsch',
  'it': 'Italiano',
  'ru': 'Русский',
  'tr': 'Türkçe',
  'hi': 'हिन्दी',
  'id': 'Bahasa Indonesia',
  'zh': '简体中文',
  'ja': '日本語',
  'ko': '한국어',
};

final AppLocalizations _english = AppLocalizationsEn();

/// The language on screen, for code that has no [BuildContext]. The app keeps
/// it up to date. Widgets use `context.l10n`, which also rebuilds them.
AppLocalizations currentL10n = _english;

/// Follows the phone's language until a screen says otherwise.
void useDeviceLanguage() {
  currentL10n = lookupAppLocalizations(
    basicLocaleListResolution(
      PlatformDispatcher.instance.locales,
      AppLocalizations.supportedLocales,
    ),
  );
}

extension L10nContext on BuildContext {
  /// English when no language is set up above this widget.
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? _english;
}

/// Wording that comes from the English names and sentences of `practice_core`
/// and `practice_data`, which know nothing about languages.
extension L10nWording on AppLocalizations {
  bool get isEnglish => localeName == 'en';

  /// The translation of [english], or [english] itself when there is none.
  String term(String english) => kTerms[localeName]?[english] ?? english;

  bool hasTerm(String english) =>
      isEnglish || (kTerms[localeName]?.containsKey(english) ?? false);

  /// A duration the way a musician reads it.
  String duration(Duration value) {
    final all = value.inMinutes;
    if (all < 60) return minutesShort(all);
    final rest = all % 60;
    return rest == 0 ? hours(all ~/ 60) : hoursMinutes(all ~/ 60, rest);
  }

  /// A clock value for a screen reader.
  ///
  /// "12:34" is announced as ambiguous digits; "12 minutes 34 seconds" is not.
  String spokenClock(Duration value) {
    final total = value.isNegative ? 0 : value.inSeconds;
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    return [
      if (h > 0) spokenHours(h),
      if (m > 0) spokenMinutes(m),
      spokenSeconds(total % 60),
    ].join(' ');
  }

  /// A calendar day. Always with the digits 0-9.
  String day(DateTime date) => (isEnglish
          ? DateFormat('d MMM y')
          : (DateFormat.yMMMd(localeName)..useNativeDigits = false))
      .format(date);

  /// Why a section was suggested.
  String reason(RecommendationReason reason) {
    if (isEnglish) return '$reason';
    final detail = reason.detail;
    final split = detail.lastIndexOf(' · ');
    final worded = switch (reason.source) {
      // The player's own words.
      'Song' => detail,
      'Tempo' => startsAt(int.parse(RegExp(r'\d+').stringMatch(detail)!)),
      'Inspiration' => split < 0
          ? detail
          : '${detail.substring(0, split)} · '
              '${term(detail.substring(split + 3))}',
      _ => term(detail),
    };
    return '${term(reason.source)}: $worded';
  }

  /// What a practice path is about, strongest first.
  String pathSummaryOf(DnaResult result) {
    if (isEnglish) return result.summary;
    final names = [
      for (final id in result.rankedCategories.take(5))
        term(PracticeCatalog.findCategory(id)?.name ?? id),
    ];
    return names.isEmpty ? pathBalanced : pathSummary(names.join(listComma));
  }

  /// The name of a practice path, such as "Rhythmic Melodic Improviser".
  ///
  /// An adjective and a noun don't combine the same way in every language, so
  /// elsewhere it reads "Melodic improviser · Rhythm".
  String pathName(String english) {
    if (isEnglish) return english;
    for (final noun in kPathNouns) {
      if (english.endsWith(' $noun')) {
        final focus = english.substring(0, english.length - noun.length - 1);
        return '${term(noun)} · ${term(focus)}';
      }
    }
    return english;
  }
}

/// Topic and category names in the language on screen, with English searched
/// too: many players know a technique by its English name.
String translatedName(String english) => currentL10n.term(english);
