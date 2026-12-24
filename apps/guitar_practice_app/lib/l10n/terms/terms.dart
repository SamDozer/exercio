import 'ar.dart';
import 'de.dart';
import 'es.dart';
import 'fa.dart';
import 'fr.dart';
import 'hi.dart';
import 'id.dart';
import 'it.dart';
import 'ja.dart';
import 'ko.dart';
import 'pt.dart';
import 'ru.dart';
import 'tr.dart';
import 'zh.dart';

/// One table per language, from the English wording to the translation.
const Map<String, Map<String, String>> kTerms = {
  'ar': termsAr,
  'fa': termsFa,
  'es': termsEs,
  'pt': termsPt,
  'fr': termsFr,
  'de': termsDe,
  'it': termsIt,
  'ru': termsRu,
  'tr': termsTr,
  'hi': termsHi,
  'id': termsId,
  'zh': termsZh,
  'ja': termsJa,
  'ko': termsKo,
};

/// The noun of every practice path name.
const List<String> kPathNouns = [
  'Technician',
  'Harmony Explorer',
  'Rhythmic Architect',
  'Melodic Improviser',
  'Expressive Storyteller',
  'Creative Explorer',
  'Fretboard Navigator',
  'Listening Musician',
];
