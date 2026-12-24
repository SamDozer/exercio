// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get failTitle => 'Exercio konnte deine Übungsdaten nicht öffnen';

  @override
  String get failRetry => 'Erneut versuchen';

  @override
  String get failSaveCopy => 'Kopie meiner Daten sichern';

  @override
  String get reportBug => 'Fehler melden';

  @override
  String get failCopied => 'Eine Kopie deiner Daten wurde gespeichert.';

  @override
  String get failAction => 'Das hat nicht geklappt. Nichts wurde geändert.';

  @override
  String get browserFailed => 'Der Browser ließ sich nicht öffnen.';

  @override
  String get failCopyNote =>
      'Der Import kann diese Kopie nicht lesen. Sie bewahrt deine Daten, damit sie sich von Hand retten lassen. Hänge sie nicht an eine Fehlermeldung an: Meldungen sind öffentlich, und die Kopie enthält deine Notizen.';

  @override
  String get failNothingDeleted => 'Nichts wurde gelöscht.';

  @override
  String get failDontUninstall =>
      'Bitte deinstalliere die App nicht. Das würde die Daten löschen.';

  @override
  String get systemFailed => 'Etwas ist schiefgelaufen. Nichts wurde geändert.';

  @override
  String get exported => 'Deine Daten wurden exportiert.';

  @override
  String get imported => 'Deine Daten wurden importiert.';

  @override
  String get importTitle => 'Alles ersetzen?';

  @override
  String get importMessage =>
      'Die Sicherung ersetzt die Routinen, den Verlauf und die Einstellungen auf diesem Handy. Das lässt sich nicht rückgängig machen.';

  @override
  String get importConfirm => 'Ersetzen';

  @override
  String get wipeTitle => 'Alles löschen?';

  @override
  String get wipeMessage =>
      'Das löscht jede Routine, Übung, Sitzung und Einstellung auf diesem Handy. Es lässt sich nicht rückgängig machen. Exportiere deine Daten vorher, falls du sie noch brauchst.';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get areYouSure => 'Bist du sicher?';

  @override
  String get deleteEverything => 'Alles löschen';

  @override
  String get wiped => 'Alles wurde gelöscht.';

  @override
  String get about => 'Über';

  @override
  String get whatsNew => 'Neuigkeiten';

  @override
  String get enjoying => 'Gefällt dir die App?';

  @override
  String get exportData => 'Daten exportieren';

  @override
  String get importData => 'Daten importieren';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get aboutText =>
      'Gitarre üben, auch offline. Kostenlos und Open Source, ohne Konto und ohne Werbung.';

  @override
  String get sourceCode => 'Quellcode';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String get licences => 'Open-Source-Lizenzen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsLoading => 'Einstellungen werden geladen…';

  @override
  String get theme => 'Design';

  @override
  String get practiceFields => 'Übungsangaben';

  @override
  String get metronomeSound => 'Metronomklang';

  @override
  String get practice => 'Üben';

  @override
  String get system => 'System';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'Ziel-BPM';

  @override
  String get currentBpm => 'Aktuelle BPM';

  @override
  String get progressGraph => 'Fortschrittskurve';

  @override
  String get streak => 'Serie';

  @override
  String get exerciseInfo => 'Übungsinfo';

  @override
  String get techniquesTrained => 'Geübte Techniken';

  @override
  String get afterPractice => 'Nach dem Üben';

  @override
  String get fatigueRating => 'Ermüdung bewerten';

  @override
  String get qualityScore => 'Qualität bewerten';

  @override
  String get outcomeRating => 'Sauber / Wacklig / Misslungen';

  @override
  String get outcomeNote =>
      'Die Temposteigerung richtet sich nach Sauber / Wacklig / Misslungen. Ist das aus, bleiben Versuche unbewertet und das Tempo steigt nicht.';

  @override
  String get hidingNote =>
      'Ausblenden löscht nie, was du schon festgehalten hast.';

  @override
  String get preview => 'Anhören';

  @override
  String get packNote => 'Gilt ab dem nächsten Start des Metronoms.';

  @override
  String get sectionCompletion => 'Ende eines Abschnitts';

  @override
  String get manual => 'Manuell';

  @override
  String get manualDetail =>
      'Der Hinweis ertönt, die Zeit läuft weiter und du tippst auf Weiter.';

  @override
  String get autoAdvance => 'Automatisch weiter';

  @override
  String get autoAdvanceDetail =>
      'Springt beim Ziel weiter, unterbricht aber nie einen laufenden Versuch.';

  @override
  String get on => 'An';

  @override
  String get needsPermission => 'Berechtigung nötig';

  @override
  String get notAvailable => 'Auf diesem Gerät nicht verfügbar';

  @override
  String get backgroundCues => 'Hinweise im Hintergrund';

  @override
  String get backgroundCuesOn =>
      'Töne für Abschnitts- und Fokusziele erklingen auch bei gesperrtem Bildschirm.';

  @override
  String get backgroundCuesOff =>
      'Erlaube genaue Wecker, damit Töne für Abschnitts- und Fokusziele auch bei gesperrtem Bildschirm erklingen. Sonst kann es dann still bleiben, außer das Metronom läuft. Das Üben selbst funktioniert in beiden Fällen.';

  @override
  String get backgroundCuesEnable => 'Hinweise im Hintergrund einschalten';

  @override
  String get suggestBreaks => 'Pausen vorschlagen';

  @override
  String get suggestBreaksDetail =>
      'Eine ruhige Zeile nach 45 Minuten ohne Pause, oder nach 25, wenn du Guitar DNA von deinen Händen erzählt hast. Die Zeit läuft immer weiter.';

  @override
  String get keepAwake => 'Bildschirm beim Üben anlassen';

  @override
  String get keepAwakeDetail =>
      'Nur während einer laufenden Sitzung. Zeit und Ton ändern sich nicht.';

  @override
  String get newRoutine => 'Neue Routine';

  @override
  String get buildRoutine => 'Routine zusammenstellen';

  @override
  String get buildRoutineDetail =>
      'Ein paar Fragen, dann eine Routine nach deinen Antworten.';

  @override
  String get createManually => 'Selbst erstellen';

  @override
  String get createManuallyDetail => 'Mit einer leeren Routine beginnen.';

  @override
  String get routineName => 'Name der Routine';

  @override
  String get create => 'Erstellen';

  @override
  String get renameRoutine => 'Routine umbenennen';

  @override
  String get deleteRoutineTitle => 'Routine löschen?';

  @override
  String deleteRoutineMessage(String name) {
    return '„$name“ wird aus deinen Routinen entfernt.';
  }

  @override
  String get routines => 'Routinen';

  @override
  String get somethingWrong => 'Etwas ist schiefgelaufen';

  @override
  String get noRoutines => 'Noch keine Routinen';

  @override
  String get noRoutinesDetail =>
      'Erstelle eine Routine, um deine Übungszeit einzuteilen.';

  @override
  String get addRoutine => 'Routine';

  @override
  String get needHelp => 'Hilfe beim Erstellen einer Routine?';

  @override
  String get needHelpDetail =>
      'Beantworte ein paar Fragen und bekomme eine Routine für das, was du wirklich spielen willst.';

  @override
  String get noSections => 'Noch keine Abschnitte';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Abschnitte',
      one: '$n Abschnitt',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Üben starten';

  @override
  String get rename => 'Umbenennen';

  @override
  String get delete => 'Löschen';

  @override
  String get discard => 'Verwerfen';

  @override
  String get keepEditing => 'Weiter bearbeiten';

  @override
  String get discardTyped => 'Eingabe verwerfen?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get addSection => 'Abschnitt hinzufügen';

  @override
  String placementAddTo(String name) {
    return 'Zu „$name“ hinzufügen';
  }

  @override
  String get placementAddToDetail => 'Behält deinen Abschnitt';

  @override
  String placementBoth(String section, String exercise) {
    return 'Abschnitt: $section, Übung: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Weiteren Abschnitt „$name“ erstellen';
  }

  @override
  String get placementBothDetail => 'Behält die Kategorie als Abschnitt';

  @override
  String placementTopic(String name) {
    return '„$name“ als Abschnitt verwenden';
  }

  @override
  String get placementTopicDetail => 'Das Thema wird selbst zum Abschnitt';

  @override
  String get howLong => 'Wie lange?';

  @override
  String get minutes => 'Minuten';

  @override
  String get add => 'Hinzufügen';

  @override
  String get renameSection => 'Abschnitt umbenennen';

  @override
  String get sectionName => 'Name des Abschnitts';

  @override
  String get sectionLength => 'Länge des Abschnitts';

  @override
  String get deleteSectionTitle => 'Abschnitt löschen?';

  @override
  String deleteSectionMessage(String name) {
    return '„$name“ und die Übungen darin werden aus dieser Routine entfernt.';
  }

  @override
  String removedName(String name) {
    return '$name entfernt';
  }

  @override
  String get undo => 'Rückgängig';

  @override
  String get addExercise => 'Übung hinzufügen';

  @override
  String get routineMissing => 'Routine nicht gefunden';

  @override
  String get routineMissingDetail =>
      'Vielleicht wurde sie auf einem anderen Bildschirm gelöscht.';

  @override
  String get noSectionsDetail =>
      'Füge einen Abschnitt hinzu, um diese Routine zu gestalten.';

  @override
  String get addSectionShort => 'Abschnitt';

  @override
  String totalTime(String time) {
    return 'Gesamt $time';
  }

  @override
  String get changeLength => 'Länge ändern';

  @override
  String get noExercises =>
      'Keine Übungen: Dieser Abschnitt läuft nur nach Zeit.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Steigerung';

  @override
  String get slotHelp =>
      'Diese Einstellungen gelten nur an dieser Stelle. Lass ein Feld leer, um den Wert der Übung zu nutzen.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String defaultValue(String value) {
    return 'Standard: $value';
  }

  @override
  String get focusMinutes => 'Fokusziel (Minuten)';

  @override
  String get optional => 'Optional';

  @override
  String get tuning => 'Stimmung';

  @override
  String get tempoProgression => 'Temposteigerung';

  @override
  String get tempoProgressionDetail =>
      'Steigere das Tempo über wiederholte saubere Versuche';

  @override
  String get startBpm => 'Start-BPM';

  @override
  String get increaseBy => 'Erhöhen um';

  @override
  String get afterClean => 'Nach so vielen sauberen Versuchen';

  @override
  String get save => 'Speichern';

  @override
  String get yourExercises => 'Deine Übungen';

  @override
  String get recentExercises => 'Letzte Übungen';

  @override
  String recentIn(String name) {
    return 'Zuletzt in $name';
  }

  @override
  String get allCategories => 'Alle Kategorien';

  @override
  String get searchHint => 'Suchen oder etwas eingeben…';

  @override
  String createNamed(String name) {
    return '„$name“ erstellen';
  }

  @override
  String useAsSection(String name) {
    return '$name als Abschnitt verwenden';
  }

  @override
  String get nothingMatches =>
      'Nichts gefunden. Gib einen Namen ein, um etwas Eigenes zu erstellen.';

  @override
  String recommendedFor(String name) {
    return 'Empfohlen für $name';
  }

  @override
  String get recommended => 'Empfohlen';

  @override
  String get fromOther => 'Aus deinem übrigen Üben';

  @override
  String get showLess => 'Weniger anzeigen';

  @override
  String showAll(int n) {
    return 'Alle $n anzeigen';
  }

  @override
  String get back => 'Zurück';

  @override
  String questionOf(int n, int total) {
    return 'Frage $n von $total';
  }

  @override
  String get seeDna => 'Meine Guitar DNA ansehen';

  @override
  String get q1 => 'Was sollen die Leute in drei Jahren über dein Spiel sagen?';

  @override
  String get q1Detail =>
      'Nimm das, wobei du sofort zur Gitarre greifen willst.';

  @override
  String get q2 => 'Welche Gitarre spielst du?';

  @override
  String get q2Detail =>
      'Lässt weg, was deine Gitarre oder deine Hand nicht kann. Du kannst das überspringen.';

  @override
  String get q2With => 'Womit spielst du?';

  @override
  String get q7 => 'Was spielst du schon sauber?';

  @override
  String get q7Detail =>
      'Kreuze alles an, was passt. Es legt das Starttempo fest. Du kannst das überspringen.';

  @override
  String get noneYet => 'Noch nichts davon';

  @override
  String get q3 => 'Bei welchen Gitarristen bekommst du Lust zu üben?';

  @override
  String q3Detail(int n) {
    return 'Bis zu $n. Nicht in der Liste? Gib einen Namen ein. Du kannst das auch überspringen.';
  }

  @override
  String get searchName => 'Namen suchen oder eingeben';

  @override
  String addNamed(String name) {
    return '„$name“ hinzufügen';
  }

  @override
  String get chosen => 'Ausgewählt';

  @override
  String noneBuiltIn(String name) {
    return 'Dieser Name ist nicht in der Liste. Füge „$name“ hinzu und sag uns, was dich daran inspiriert.';
  }

  @override
  String get q4 => 'Was gefällt dir an ihnen?';

  @override
  String get q4Skipped =>
      'Du hast keine Gitarristen gewählt, also gibt es hier nichts zu sagen. Weiter.';

  @override
  String get q4Detail => 'Das zählt mehr als der Name. Wähle alles, was passt.';

  @override
  String get q4None =>
      'Wähle mindestens eins, sonst ändert sich deine Routine nicht.';

  @override
  String get q5 => 'Wie lang ist eine realistische Sitzung?';

  @override
  String get q5Detail =>
      'Lieber ehrlich als ehrgeizig. Eine Routine, die du schaffst, ist mehr wert als eine, die du aufgibst.';

  @override
  String minutesShort(int n) {
    return '$n Min.';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Stunden',
      one: '$n Stunde',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Tage pro Woche';

  @override
  String get q6 => 'Wo stehst du gerade?';

  @override
  String get q6Detail => 'Kein Level. Nur, wie es sich gerade anfühlt.';

  @override
  String get q8 => 'Was nervt dich an deinem Spiel am meisten?';

  @override
  String get q8Detail => 'Eine Antwort. Sie zählt viel.';

  @override
  String get q9 => 'Welche Musikwelten ziehen dich an?';

  @override
  String get q9Detail =>
      'So viele du magst, oder keine. Das sind Vorlieben, keine Etiketten: Nichts hier legt fest, was du „bist“.';

  @override
  String get q10 =>
      'Wenn du über Nacht eine Sache lösen könntest, welche wäre das?';

  @override
  String get q10Detail => 'Die Antwort mit dem größten Gewicht.';

  @override
  String get feelNotes => 'Du suchst noch, wo die Töne liegen.';

  @override
  String get feelShapes =>
      'Du kennst Griffbilder, aber sie werden noch nicht zu Musik.';

  @override
  String get feelHands => 'Die Hände können es. Die Phrasen singen noch nicht.';

  @override
  String get feelRepeat => 'Jedes Solo klingt am Ende wie das letzte.';

  @override
  String get feelStuck => 'Du übst, und nichts scheint sich zu bewegen.';

  @override
  String get yourDna => 'Deine Guitar DNA';

  @override
  String get fineTuneOptional => 'Feinabstimmung (optional)';

  @override
  String get changeMyAnswers => 'Meine Antworten ändern';

  @override
  String answerGuitar(String value) {
    return 'Gitarre: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Spielt mit: $value';
  }

  @override
  String answerWay(String value) {
    return 'So übst du: $value';
  }

  @override
  String answerProblem(String value) {
    return 'Was schiefgeht: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'Steht an: $value';
  }

  @override
  String answerSong(String name) {
    return 'Song: $name';
  }

  @override
  String get answerBreak => 'Hände: Zurück nach einer Pause';

  @override
  String get answerStretches => 'Hände: Keine weiten Spreizungen';

  @override
  String get yourPath => 'Dein Übungsweg';

  @override
  String shapedBy(String names) {
    return 'Geprägt von $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage pro Woche',
      one: '$days Tag pro Woche',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Änderungen verwerfen?';

  @override
  String get fineTune => 'Feinabstimmung';

  @override
  String get wayQuestion => 'Wie möchtest du üben?';

  @override
  String get wayDetail =>
      'Alles auf dieser Seite ist optional. Es ändert neue Routinen, keine gespeicherten.';

  @override
  String get wayMix => 'Misch es für mich';

  @override
  String get problemQuestion => 'Was geht meistens schief?';

  @override
  String get comingUpQuestion => 'Steht etwas an?';

  @override
  String get songQuestion => 'Welchen Song lernst du?';

  @override
  String get songName => 'Name des Songs';

  @override
  String get handsQuestion => 'Wie geht es deinen Händen?';

  @override
  String get handsBreak => 'Ich steige nach einer Pause wieder ein';

  @override
  String get handsStretches => 'Weite Spreizungen machen mir Mühe';

  @override
  String get handsPain =>
      'Wenn Spielen wehtut, hör auf und frag einen Arzt oder Lehrer.';

  @override
  String get resetDnaTitle => 'Guitar DNA zurücksetzen?';

  @override
  String get resetDnaMessage =>
      'Deine Antworten werden vergessen. Gespeicherte Routinen und der ganze Verlauf bleiben genau so, wie sie sind.';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get dnaUnanswered =>
      'Du hast die Fragen zur Guitar DNA noch nicht beantwortet.';

  @override
  String get dnaOptional => 'Optional. Die App funktioniert ohne genauso.';

  @override
  String get answerQuestions => 'Fragen beantworten';

  @override
  String get viewDna => 'Meine DNA ansehen';

  @override
  String get changeAnswers => 'Meine Antworten ändern';

  @override
  String get anotherRoutine => 'Weitere Routine erzeugen';

  @override
  String get name => 'Name';

  @override
  String get nameRequired => 'Gib der Routine einen Namen';

  @override
  String get changeSection => 'Abschnitt ändern';

  @override
  String whyNamed(String name) {
    return 'Warum $name?';
  }

  @override
  String get addedYourself => 'Du hast diesen Abschnitt selbst hinzugefügt.';

  @override
  String get close => 'Schließen';

  @override
  String get discardRoutine => 'Diese Routine verwerfen?';

  @override
  String get yourRoutine => 'Deine Routine';

  @override
  String get regenerate => 'Neu erzeugen';

  @override
  String get nothingLeft => 'Nichts mehr übrig';

  @override
  String get nothingLeftDetail =>
      'Füge einen Abschnitt hinzu oder erzeuge sie neu aus deinen Antworten.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Minuten',
      one: '$n Minute',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Minuten',
      one: '$n Minute',
    );
    return '$_temp0 · du sagtest $asked';
  }

  @override
  String reorderNamed(String name) {
    return '$name verschieben';
  }

  @override
  String get changeTopics => 'Themen ändern';

  @override
  String get whyThis => 'Warum das?';

  @override
  String get remove => 'Entfernen';

  @override
  String get noTopics => 'Keine Themen gewählt';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get saveRoutine => 'Routine speichern';

  @override
  String get shorter => 'Kürzer';

  @override
  String get longer => 'Länger';

  @override
  String get set => 'Übernehmen';

  @override
  String get topics => 'Themen';

  @override
  String get done => 'Fertig';

  @override
  String dnaSpoken(String levels) {
    return 'Deine Guitar DNA. $levels';
  }

  @override
  String get history => 'Verlauf';

  @override
  String get historyLoading => 'Verlauf wird geladen…';

  @override
  String get historyUnavailable => 'Verlauf nicht verfügbar';

  @override
  String get noSessions => 'Noch keine Sitzungen';

  @override
  String get noSessionsDetail =>
      'Beende eine Sitzung im Tab „Üben“, dann erscheint sie hier.';

  @override
  String get olderSessions => 'Ältere Sitzungen anzeigen';

  @override
  String get sectionPractice => 'Abschnitt geübt';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Versuche',
      one: '$n Versuch',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n Min. pausiert';
  }

  @override
  String get sessionNote => 'Notiz zur Sitzung';

  @override
  String get sessionNoteAsk => 'Wie lief die Sitzung?';

  @override
  String get detailAsk => 'Was hast du geübt?';

  @override
  String get observation => 'Beobachtung';

  @override
  String get observationAsk => 'Was ist dir aufgefallen?';

  @override
  String get deleteObservation => 'Beobachtung löschen?';

  @override
  String get deleteObservationDetail =>
      'Die Beobachtung verschwindet aus dem Rückblick. An deinem Üben ändert sich nichts.';

  @override
  String get sessionReview => 'Rückblick';

  @override
  String get sessionMissing => 'Sitzung nicht gefunden';

  @override
  String get sessionMissingDetail => 'Diese Sitzung ist nicht mehr verfügbar.';

  @override
  String get sections => 'Abschnitte';

  @override
  String get nextTime => 'Nächstes Mal';

  @override
  String get notes => 'Notizen';

  @override
  String get observations => 'Beobachtungen';

  @override
  String get addObservation => 'Beobachtung hinzufügen';

  @override
  String overBy(String time) {
    return '$time drüber';
  }

  @override
  String get sectionPracticeOnly => 'Abschnitt geübt, ohne Übungsversuche';

  @override
  String targetShort(String value) {
    return 'Ziel $value';
  }

  @override
  String get addDetail => 'Details hinzufügen';

  @override
  String get editDetail => 'Details bearbeiten';

  @override
  String get observe => 'Beobachten';

  @override
  String atTarget(int bpm) {
    return 'Ziel erreicht: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Bereit für $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n von $total sauber bei $bpm BPM';
  }

  @override
  String get placementOnly => 'nur an dieser Stelle';

  @override
  String get addSessionNote => 'Schreib eine Notiz zu dieser Sitzung';

  @override
  String get discardSession => 'Diese Sitzung verwerfen?';

  @override
  String get discardSessionDetail =>
      'Das Geübte erscheint nicht im Verlauf. Das lässt sich nicht rückgängig machen.';

  @override
  String get interrupted => 'Deine Sitzung wurde unterbrochen';

  @override
  String get interruptedNotSaved =>
      'Diese Sitzung konnte nicht gespeichert werden. Sie ist noch da.';

  @override
  String get saveAndFinish => 'Speichern und beenden';

  @override
  String get interruptedLast => 'Deine letzte Sitzung wurde unterbrochen';

  @override
  String get interruptedUnreadable =>
      'Exercio konnte das Gespeicherte nicht lesen, daher geht es damit nicht weiter. Dein Verlauf ist nicht betroffen.';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'Diese Sitzung hat länger gedauert';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name war für $planned geplant und lief $actual.';
  }

  @override
  String get usePlanned => 'Geplante Zeit nehmen';

  @override
  String get keepFull => 'Ganze Zeit behalten';

  @override
  String get addSectionFirst => 'Füge vor dem Üben einen Abschnitt hinzu.';

  @override
  String get endSessionTitle => 'Diese Sitzung beenden?';

  @override
  String get endSessionDetail =>
      'Alles bisher Geübte wird im Verlauf gespeichert. Die Sitzung lässt sich nicht fortsetzen.';

  @override
  String get endSession => 'Sitzung beenden';

  @override
  String get sessionNotSaved =>
      'Diese Sitzung konnte nicht gespeichert werden.';

  @override
  String get pausedBig => 'PAUSIERT';

  @override
  String get breakNote =>
      'Zeit für fünf Minuten Pause. Halte an und ruh deine Hände aus.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Abschnittszeit $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over über dem Ziel von $time';
  }

  @override
  String ofTarget(String time) {
    return 'Ziel $time';
  }

  @override
  String focusNamed(String name) {
    return 'Fokus: $name';
  }

  @override
  String get sessionProgress => 'Fortschritt der Sitzung';

  @override
  String percentSpoken(int n) {
    return '$n Prozent';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Abschnitt $n von $total';
  }

  @override
  String nextNamed(String name) {
    return 'Als Nächstes: $name';
  }

  @override
  String get nothingLost =>
      'Nichts ist verloren, dein Üben ist noch da. Versuch es noch einmal.';

  @override
  String get retryEnding => 'Beenden erneut versuchen';

  @override
  String get finishingSession => 'Sitzung wird beendet…';

  @override
  String get justPlay =>
      'Spiel einfach. Tippe auf Weiter, wenn du so weit bist.';

  @override
  String get exercises => 'Übungen';

  @override
  String get startFocus => 'Fokus starten';

  @override
  String selectedNamed(String name) {
    return '$name, ausgewählt';
  }

  @override
  String targetReached(int bpm) {
    return 'Ziel erreicht: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total sauber bei $bpm · dann $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total sauber bei $bpm BPM';
  }

  @override
  String get tempoDown => 'Übungstempo verringern';

  @override
  String get exerciseTempo => 'Übungstempo';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm Schläge pro Minute',
      one: '$bpm Schlag pro Minute',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Übungstempo erhöhen';

  @override
  String targetTime(String time) {
    return 'Ziel $time';
  }

  @override
  String get finishFocus => 'Fokus beenden';

  @override
  String get howDidThatGo => 'Wie war das?';

  @override
  String get clean => 'Sauber';

  @override
  String get shaky => 'Wacklig';

  @override
  String get failed => 'Misslungen';

  @override
  String get skip => 'Überspringen';

  @override
  String get quality => 'Qualität';

  @override
  String get fatigue => 'Ermüdung';

  @override
  String get previous => 'Zurück';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Weiter';

  @override
  String get finishing => 'Wird beendet…';

  @override
  String get retryEnd => 'Beenden erneut versuchen';

  @override
  String get beforeStart => 'Bevor du anfängst';

  @override
  String plannedTime(String time) {
    return '$time geplant';
  }

  @override
  String get advanceAuto => 'Abschnitte wechseln automatisch';

  @override
  String get advanceManual => 'Du wechselst die Abschnitte selbst';

  @override
  String get startSession => 'Sitzung starten';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Übungen',
      one: '$n Übung',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Sitzung geschafft';

  @override
  String get practised => 'Geübt';

  @override
  String get paused => 'Pausiert';

  @override
  String visitedOf(int n, int total) {
    return '$n von $total';
  }

  @override
  String get exerciseAttempts => 'Übungsversuche';

  @override
  String get current => 'Aktuell';

  @override
  String get target => 'Ziel';

  @override
  String get difficulty => 'Schwierigkeit';

  @override
  String cleanCount(int n) {
    return '$n sauber';
  }

  @override
  String get tempoHistory => 'Tempoverlauf';

  @override
  String get noTempo => 'Noch kein Tempo festgehalten';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Versuche',
      one: '$n Versuch',
    );
    return '$_temp0, $from bis $to BPM';
  }

  @override
  String get metronome => 'Metronom';

  @override
  String get starting => 'Startet…';

  @override
  String get couldntStart => 'Start nicht möglich';

  @override
  String get metronomeTempo => 'Metronomtempo';

  @override
  String get lockedFocus => 'Während des Fokus gesperrt';

  @override
  String get metronomeDown => 'Metronomtempo verringern';

  @override
  String get metronomeUp => 'Metronomtempo erhöhen';

  @override
  String useBpm(int bpm) {
    return '$bpm BPM nehmen';
  }

  @override
  String get off => 'Aus';

  @override
  String get language => 'Sprache';

  @override
  String get languagePhone => 'Wie auf dem Handy';

  @override
  String get languageNote =>
      'Klingt etwas falsch? Sag es uns unten mit „Fehler melden“.';

  @override
  String typeWord(String word) {
    return '$word eingeben';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Gib zur Bestätigung $word ein';
  }

  @override
  String get deleteWord => 'LÖSCHEN';

  @override
  String get updateToOpen => 'Aktualisiere die App, um sie zu öffnen.';

  @override
  String hours(int n) {
    return '$n Std.';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h Std. $m Min.';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Stunden',
      one: '$n Stunde',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Minuten',
      one: '$n Minute',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Sekunden',
      one: '$n Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get buildUp =>
      'Arbeite dich langsam hoch. Leg etwa 10 Minuten pro Tag drauf.';

  @override
  String get dayOff => 'Lass einen Tag pro Woche frei.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Ein ausgewogener Übungsweg.';

  @override
  String pathSummary(String names) {
    return 'Dieser Weg konzentriert sich auf: $names.';
  }

  @override
  String todayAt(String time) {
    return 'heute um $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'gestern um $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day um $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Beginnt bei $bpm BPM';
  }

  @override
  String get sessions => 'Sitzungen';

  @override
  String get attempts => 'Versuche';

  @override
  String get playing => 'Läuft';

  @override
  String get stop => 'Stopp';

  @override
  String get focus => 'Fokus';
}
