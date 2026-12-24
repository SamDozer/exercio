// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get failTitle =>
      'Exercio non è riuscito ad aprire i tuoi dati di studio';

  @override
  String get failRetry => 'Riprova';

  @override
  String get failSaveCopy => 'Salva una copia dei miei dati';

  @override
  String get reportBug => 'Segnala un problema';

  @override
  String get failCopied => 'Una copia dei tuoi dati è stata salvata.';

  @override
  String get failAction => 'Non ha funzionato. Non è cambiato nulla.';

  @override
  String get browserFailed => 'Impossibile aprire il browser.';

  @override
  String get failCopyNote =>
      'L\'importazione non può leggere questa copia. Serve a conservare i tuoi dati, così si possono recuperare a mano. Non allegarla a una segnalazione: le segnalazioni sono pubbliche e la copia contiene le tue note.';

  @override
  String get failNothingDeleted => 'Non è stato eliminato nulla.';

  @override
  String get failDontUninstall =>
      'Non disinstallare l\'app, per favore: cancelleresti i dati.';

  @override
  String get systemFailed => 'Qualcosa è andato storto. Non è cambiato nulla.';

  @override
  String get exported => 'I tuoi dati sono stati esportati.';

  @override
  String get imported => 'I tuoi dati sono stati importati.';

  @override
  String get importTitle => 'Sostituire tutto?';

  @override
  String get importMessage =>
      'Il backup sostituirà le routine, la cronologia e le impostazioni di questo telefono. Non si può annullare.';

  @override
  String get importConfirm => 'Sostituisci';

  @override
  String get wipeTitle => 'Eliminare tutto?';

  @override
  String get wipeMessage =>
      'Questo cancella ogni routine, esercizio, sessione e impostazione di questo telefono. Non si può annullare. Se pensi che i dati possano servirti, esportali prima.';

  @override
  String get continueLabel => 'Continua';

  @override
  String get areYouSure => 'Sei sicuro?';

  @override
  String get deleteEverything => 'Elimina tutto';

  @override
  String get wiped => 'È stato eliminato tutto.';

  @override
  String get about => 'Informazioni';

  @override
  String get whatsNew => 'Novità';

  @override
  String get enjoying => 'Ti piace l\'app?';

  @override
  String get exportData => 'Esporta dati';

  @override
  String get importData => 'Importa dati';

  @override
  String versionLabel(String version) {
    return 'Versione $version';
  }

  @override
  String get aboutText =>
      'Studio della chitarra che funziona offline. Gratis e open source, senza account e senza pubblicità.';

  @override
  String get sourceCode => 'Codice sorgente';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get licences => 'Licenze open source';

  @override
  String get settings => 'Impostazioni';

  @override
  String get settingsLoading => 'Caricamento impostazioni…';

  @override
  String get theme => 'Tema';

  @override
  String get practiceFields => 'Dati di studio';

  @override
  String get metronomeSound => 'Suono del metronomo';

  @override
  String get practice => 'Studio';

  @override
  String get system => 'Sistema';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'BPM obiettivo';

  @override
  String get currentBpm => 'BPM attuali';

  @override
  String get progressGraph => 'Grafico dei progressi';

  @override
  String get streak => 'Serie';

  @override
  String get exerciseInfo => 'Informazioni sull\'esercizio';

  @override
  String get techniquesTrained => 'Tecniche allenate';

  @override
  String get afterPractice => 'Dopo lo studio';

  @override
  String get fatigueRating => 'Livello di stanchezza';

  @override
  String get qualityScore => 'Voto di qualità';

  @override
  String get outcomeRating => 'Pulito / Incerto / Fallito';

  @override
  String get outcomeNote =>
      'La progressione del tempo usa le valutazioni Pulito / Incerto / Fallito. Se è disattivata, i tentativi restano senza voto e il tempo non sale.';

  @override
  String get hidingNote =>
      'Nascondere un dato non cancella mai ciò che hai già registrato.';

  @override
  String get preview => 'Ascolta';

  @override
  String get packNote => 'Vale dal prossimo avvio del metronomo.';

  @override
  String get sectionCompletion => 'Fine della sezione';

  @override
  String get manual => 'Manuale';

  @override
  String get manualDetail =>
      'Il segnale suona, il tempo continua e tu premi Avanti.';

  @override
  String get autoAdvance => 'Avanzamento automatico';

  @override
  String get autoAdvanceDetail =>
      'Passa oltre all\'obiettivo, ma non interrompe mai un tentativo in corso.';

  @override
  String get on => 'Attivo';

  @override
  String get needsPermission => 'Serve un\'autorizzazione';

  @override
  String get notAvailable => 'Non disponibile su questo dispositivo';

  @override
  String get backgroundCues => 'Segnali in background';

  @override
  String get backgroundCuesOn =>
      'I suoni di fine sezione e di focus si sentono anche a schermo bloccato.';

  @override
  String get backgroundCuesOff =>
      'Consenti gli avvisi precisi, così i suoni di fine sezione e di focus si sentono anche a schermo bloccato. Altrimenti lo schermo bloccato può restare muto, a meno che il metronomo sia attivo. Lo studio funziona in ogni caso.';

  @override
  String get backgroundCuesEnable => 'Attiva i segnali in background';

  @override
  String get suggestBreaks => 'Suggerisci pause';

  @override
  String get suggestBreaksDetail =>
      'Una riga discreta dopo 45 minuti senza riposo, o 25 se hai parlato delle tue mani a Guitar DNA. Non ferma mai il tempo.';

  @override
  String get keepAwake => 'Tieni lo schermo acceso durante lo studio';

  @override
  String get keepAwakeDetail =>
      'Solo durante una sessione. Tempo e audio non cambiano.';

  @override
  String get newRoutine => 'Nuova routine';

  @override
  String get buildRoutine => 'Crea la mia routine';

  @override
  String get buildRoutineDetail =>
      'Qualche domanda, poi una routine costruita sulle tue risposte.';

  @override
  String get createManually => 'Crea a mano';

  @override
  String get createManuallyDetail => 'Parti da una routine vuota.';

  @override
  String get routineName => 'Nome della routine';

  @override
  String get create => 'Crea';

  @override
  String get renameRoutine => 'Rinomina routine';

  @override
  String get deleteRoutineTitle => 'Eliminare la routine?';

  @override
  String deleteRoutineMessage(String name) {
    return '\"$name\" verrà tolta dalle tue routine.';
  }

  @override
  String get routines => 'Routine salvate';

  @override
  String get somethingWrong => 'Qualcosa è andato storto';

  @override
  String get noRoutines => 'Ancora nessuna routine';

  @override
  String get noRoutinesDetail =>
      'Crea una routine per organizzare il tuo tempo di studio.';

  @override
  String get addRoutine => 'Routine';

  @override
  String get needHelp => 'Ti serve aiuto per creare una routine?';

  @override
  String get needHelpDetail =>
      'Rispondi a qualche domanda e ricevi una routine pensata per ciò che vuoi davvero suonare.';

  @override
  String get noSections => 'Ancora nessuna sezione';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sezioni',
      one: '$n sezione',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Inizia a studiare';

  @override
  String get rename => 'Rinomina';

  @override
  String get delete => 'Elimina';

  @override
  String get discard => 'Scarta';

  @override
  String get keepEditing => 'Continua a modificare';

  @override
  String get discardTyped => 'Scartare ciò che hai scritto?';

  @override
  String get cancel => 'Annulla';

  @override
  String get addSection => 'Aggiungi sezione';

  @override
  String placementAddTo(String name) {
    return 'Aggiungi a \"$name\"';
  }

  @override
  String get placementAddToDetail => 'Mantiene la sezione esistente';

  @override
  String placementBoth(String section, String exercise) {
    return 'Sezione: $section, esercizio: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Crea un\'altra sezione \"$name\"';
  }

  @override
  String get placementBothDetail => 'Mantiene la categoria come sezione';

  @override
  String placementTopic(String name) {
    return 'Usa \"$name\" come sezione';
  }

  @override
  String get placementTopicDetail => 'L\'argomento diventa la sezione';

  @override
  String get howLong => 'Quanto dura?';

  @override
  String get minutes => 'Minuti';

  @override
  String get add => 'Aggiungi';

  @override
  String get renameSection => 'Rinomina sezione';

  @override
  String get sectionName => 'Nome della sezione';

  @override
  String get sectionLength => 'Durata della sezione';

  @override
  String get deleteSectionTitle => 'Eliminare la sezione?';

  @override
  String deleteSectionMessage(String name) {
    return '\"$name\" e i suoi esercizi verranno tolti da questa routine.';
  }

  @override
  String removedName(String name) {
    return 'Tolto: $name';
  }

  @override
  String get undo => 'Ripristina';

  @override
  String get addExercise => 'Aggiungi esercizio';

  @override
  String get routineMissing => 'Routine non trovata';

  @override
  String get routineMissingDetail =>
      'Forse è stata eliminata da un\'altra schermata.';

  @override
  String get noSectionsDetail =>
      'Aggiungi una sezione per iniziare a dare forma a questa routine.';

  @override
  String get addSectionShort => 'Sezione';

  @override
  String totalTime(String time) {
    return 'Totale $time';
  }

  @override
  String get changeLength => 'Cambia durata';

  @override
  String get noExercises =>
      'Nessun esercizio: questa sezione segue solo il suo tempo.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Progressione';

  @override
  String get slotHelp =>
      'Queste impostazioni valgono solo per questo punto della routine. Lascia vuoto un campo per usare il valore dell\'esercizio.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Non impostato';

  @override
  String defaultValue(String value) {
    return 'Predefinito: $value';
  }

  @override
  String get focusMinutes => 'Obiettivo di focus (minuti)';

  @override
  String get optional => 'Facoltativo';

  @override
  String get tuning => 'Accordatura';

  @override
  String get tempoProgression => 'Progressione del tempo';

  @override
  String get tempoProgressionDetail =>
      'Alza il tempo con tentativi puliti ripetuti';

  @override
  String get startBpm => 'BPM iniziali';

  @override
  String get increaseBy => 'Aumenta di';

  @override
  String get afterClean => 'Dopo questo numero di tentativi puliti';

  @override
  String get save => 'Salva';

  @override
  String get yourExercises => 'I tuoi esercizi';

  @override
  String get recentExercises => 'Esercizi recenti';

  @override
  String recentIn(String name) {
    return 'Recenti in $name';
  }

  @override
  String get allCategories => 'Tutte le categorie';

  @override
  String get searchHint => 'Cerca o scrivi qualsiasi cosa…';

  @override
  String createNamed(String name) {
    return 'Crea \"$name\"';
  }

  @override
  String useAsSection(String name) {
    return 'Usa $name come sezione';
  }

  @override
  String get nothingMatches =>
      'Nessun risultato. Scrivi un nome per crearne uno tuo.';

  @override
  String recommendedFor(String name) {
    return 'Consigliato per $name';
  }

  @override
  String get recommended => 'Consigliato';

  @override
  String get fromOther => 'Dal resto del tuo studio';

  @override
  String get showLess => 'Mostra meno';

  @override
  String showAll(int n) {
    return 'Mostra tutti ($n)';
  }

  @override
  String get back => 'Indietro';

  @override
  String questionOf(int n, int total) {
    return 'Domanda $n di $total';
  }

  @override
  String get seeDna => 'Vedi il mio Guitar DNA';

  @override
  String get q1 =>
      'Tra tre anni, cosa vuoi che si dica del tuo modo di suonare?';

  @override
  String get q1Detail =>
      'Scegli ciò che ti fa venire voglia di prendere la chitarra.';

  @override
  String get q2 => 'Che chitarra suoni?';

  @override
  String get q2Detail =>
      'Esclude ciò che la tua chitarra o la tua mano non possono fare. Puoi saltare.';

  @override
  String get q2With => 'Con cosa suoni?';

  @override
  String get q7 => 'Cosa suoni già in modo pulito?';

  @override
  String get q7Detail =>
      'Spunta tutto ciò che vale per te. Decide il tempo iniziale. Puoi saltare.';

  @override
  String get noneYet => 'Ancora niente di tutto questo';

  @override
  String get q3 => 'Quali chitarristi ti fanno venire voglia di studiare?';

  @override
  String q3Detail(int n) {
    return 'Fino a $n. Non è nella lista? Scrivi un nome qualsiasi. Puoi anche saltare.';
  }

  @override
  String get searchName => 'Cerca o scrivi un nome';

  @override
  String addNamed(String name) {
    return 'Aggiungi \"$name\"';
  }

  @override
  String get chosen => 'Scelti';

  @override
  String noneBuiltIn(String name) {
    return 'Nella lista non c\'è nessuno con questo nome. Aggiungi \"$name\" e dicci perché ti ispira.';
  }

  @override
  String get q4 => 'Cosa ti colpisce di loro?';

  @override
  String get q4Skipped =>
      'Non hai scelto chitarristi, quindi qui non c\'è nulla da dire. Continua.';

  @override
  String get q4Detail =>
      'Questo conta più del nome. Scegli tutto ciò che si adatta.';

  @override
  String get q4None => 'Scegline almeno uno, altrimenti la routine non cambia.';

  @override
  String get q5 => 'Quanto dura una sessione realistica?';

  @override
  String get q5Detail =>
      'Meglio sinceri che ambiziosi. Una routine che finisci vale più di una che abbandoni.';

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ore',
      one: '$n ora',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Giorni alla settimana';

  @override
  String get q6 => 'A che punto sei?';

  @override
  String get q6Detail => 'Non è un livello. È solo come ti senti adesso.';

  @override
  String get q8 => 'Cosa ti infastidisce di più nel tuo modo di suonare?';

  @override
  String get q8Detail => 'Una sola risposta. Questa pesa molto.';

  @override
  String get q9 => 'Quali mondi musicali ti attirano?';

  @override
  String get q9Detail =>
      'Quanti ne vuoi, o nessuno. Sono attrazioni, non etichette: qui nulla decide che cosa \"sei\".';

  @override
  String get q10 =>
      'Se potessi sistemare una cosa in una notte, quale sarebbe?';

  @override
  String get q10Detail =>
      'La risposta che pesa di più in tutto il questionario.';

  @override
  String get feelNotes => 'Stai ancora cercando dove sono le note.';

  @override
  String get feelShapes =>
      'Conosci le diteggiature, ma non diventano ancora musica.';

  @override
  String get feelHands => 'Le mani funzionano. Le frasi non cantano ancora.';

  @override
  String get feelRepeat => 'Ogni assolo finisce per somigliare al precedente.';

  @override
  String get feelStuck => 'Studi e niente sembra muoversi.';

  @override
  String get yourDna => 'Il tuo Guitar DNA';

  @override
  String get fineTuneOptional => 'Messa a punto (facoltativa)';

  @override
  String get changeMyAnswers => 'Cambia le mie risposte';

  @override
  String answerGuitar(String value) {
    return 'Chitarra: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Suona con: $value';
  }

  @override
  String answerWay(String value) {
    return 'Come studi: $value';
  }

  @override
  String answerProblem(String value) {
    return 'Cosa va storto: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'In programma: $value';
  }

  @override
  String answerSong(String name) {
    return 'Brano: $name';
  }

  @override
  String get answerBreak => 'Mani: Ripresa dopo una pausa';

  @override
  String get answerStretches => 'Mani: Niente estensioni ampie';

  @override
  String get yourPath => 'Il tuo percorso di studio';

  @override
  String shapedBy(String names) {
    return 'Ispirato da $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '$minutes minuto',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni alla settimana',
      one: '$days giorno alla settimana',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Scartare le modifiche?';

  @override
  String get fineTune => 'Messa a punto';

  @override
  String get wayQuestion => 'Come vuoi studiare?';

  @override
  String get wayDetail =>
      'In questa pagina è tutto facoltativo. Cambia le routine nuove, non quelle salvate.';

  @override
  String get wayMix => 'Mescola tu per me';

  @override
  String get problemQuestion => 'Cosa va storto di solito?';

  @override
  String get comingUpQuestion => 'Hai qualcosa in programma?';

  @override
  String get songQuestion => 'Quale brano stai imparando?';

  @override
  String get songName => 'Nome del brano';

  @override
  String get handsQuestion => 'Come stanno le tue mani?';

  @override
  String get handsBreak => 'Riprendo dopo una pausa';

  @override
  String get handsStretches => 'Le estensioni ampie mi danno fastidio';

  @override
  String get handsPain =>
      'Se suonare fa male, fermati e chiedi a un medico o a un insegnante.';

  @override
  String get resetDnaTitle => 'Azzerare Guitar DNA?';

  @override
  String get resetDnaMessage =>
      'Le tue risposte verranno dimenticate. Le routine salvate e tutta la cronologia restano come sono.';

  @override
  String get reset => 'Azzera';

  @override
  String get dnaUnanswered => 'Non hai risposto alle domande di Guitar DNA.';

  @override
  String get dnaOptional =>
      'Facoltativo. L\'app funziona allo stesso modo anche senza.';

  @override
  String get answerQuestions => 'Rispondi alle domande';

  @override
  String get viewDna => 'Vedi il mio DNA';

  @override
  String get changeAnswers => 'Cambia le mie risposte';

  @override
  String get anotherRoutine => 'Genera un\'altra routine';

  @override
  String get name => 'Nome';

  @override
  String get nameRequired => 'Dai un nome alla routine';

  @override
  String get changeSection => 'Cambia sezione';

  @override
  String whyNamed(String name) {
    return 'Perché $name?';
  }

  @override
  String get addedYourself => 'Hai aggiunto tu questa sezione.';

  @override
  String get close => 'Chiudi';

  @override
  String get discardRoutine => 'Scartare questa routine?';

  @override
  String get yourRoutine => 'La tua routine';

  @override
  String get regenerate => 'Genera di nuovo';

  @override
  String get nothingLeft => 'Non è rimasto nulla';

  @override
  String get nothingLeftDetail =>
      'Aggiungi una sezione, o genera di nuovo dalle tue risposte.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minuti',
      one: '$n minuto',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minuti',
      one: '$n minuto',
    );
    return '$_temp0 · avevi detto $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Riordina $name';
  }

  @override
  String get changeTopics => 'Cambia argomenti';

  @override
  String get whyThis => 'Perché questo?';

  @override
  String get remove => 'Togli';

  @override
  String get noTopics => 'Nessun argomento scelto';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get saveRoutine => 'Salva routine';

  @override
  String get shorter => 'Più breve';

  @override
  String get longer => 'Più lunga';

  @override
  String get set => 'Imposta';

  @override
  String get topics => 'Argomenti';

  @override
  String get done => 'Fatto';

  @override
  String dnaSpoken(String levels) {
    return 'Il tuo Guitar DNA. $levels';
  }

  @override
  String get history => 'Cronologia';

  @override
  String get historyLoading => 'Caricamento cronologia…';

  @override
  String get historyUnavailable => 'Cronologia non disponibile';

  @override
  String get noSessions => 'Ancora nessuna sessione';

  @override
  String get noSessionsDetail =>
      'Finisci una sessione dalla scheda Studio e apparirà qui.';

  @override
  String get olderSessions => 'Mostra sessioni precedenti';

  @override
  String get sectionPractice => 'studio della sezione';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tentativi',
      one: '$n tentativo',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n min in pausa';
  }

  @override
  String get sessionNote => 'Nota della sessione';

  @override
  String get sessionNoteAsk => 'Com\'è andata la sessione?';

  @override
  String get detailAsk => 'Cosa hai studiato?';

  @override
  String get observation => 'Osservazione';

  @override
  String get observationAsk => 'Cosa hai notato?';

  @override
  String get deleteObservation => 'Eliminare l\'osservazione?';

  @override
  String get deleteObservationDetail =>
      'L\'osservazione viene tolta dal riepilogo. Ciò che hai studiato non cambia.';

  @override
  String get sessionReview => 'Riepilogo della sessione';

  @override
  String get sessionMissing => 'Sessione non trovata';

  @override
  String get sessionMissingDetail => 'Questa sessione non è più disponibile.';

  @override
  String get sections => 'Sezioni';

  @override
  String get nextTime => 'La prossima volta';

  @override
  String get notes => 'Note';

  @override
  String get observations => 'Osservazioni';

  @override
  String get addObservation => 'Aggiungi osservazione';

  @override
  String overBy(String time) {
    return '$time in più';
  }

  @override
  String get sectionPracticeOnly => 'Studio della sezione, nessun tentativo';

  @override
  String targetShort(String value) {
    return 'obiettivo $value';
  }

  @override
  String get addDetail => 'Aggiungi dettagli';

  @override
  String get editDetail => 'Modifica dettagli';

  @override
  String get observe => 'Osserva';

  @override
  String atTarget(int bpm) {
    return 'Obiettivo raggiunto: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Pronto per passare a $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n su $total puliti a $bpm BPM';
  }

  @override
  String get placementOnly => 'solo in questo punto';

  @override
  String get addSessionNote => 'Aggiungi una nota su questa sessione';

  @override
  String get discardSession => 'Scartare questa sessione?';

  @override
  String get discardSessionDetail =>
      'Ciò che hai studiato non apparirà nella cronologia. Non si può annullare.';

  @override
  String get interrupted => 'La tua sessione è stata interrotta';

  @override
  String get interruptedNotSaved =>
      'Impossibile salvare questa sessione. È ancora qui.';

  @override
  String get saveAndFinish => 'Salva e termina';

  @override
  String get interruptedLast => 'La tua ultima sessione è stata interrotta';

  @override
  String get interruptedUnreadable =>
      'Exercio non è riuscito a leggere ciò che ne era stato salvato, quindi non può continuare. La cronologia non è cambiata.';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'Questa sessione è durata a lungo';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name era prevista per $planned ed è durata $actual.';
  }

  @override
  String get usePlanned => 'Usa il tempo previsto';

  @override
  String get keepFull => 'Tieni tutto il tempo';

  @override
  String get addSectionFirst => 'Aggiungi una sezione prima di studiare.';

  @override
  String get endSessionTitle => 'Terminare questa sessione?';

  @override
  String get endSessionDetail =>
      'Tutto ciò che hai studiato finora viene salvato nella cronologia. La sessione non si può riprendere.';

  @override
  String get endSession => 'Termina sessione';

  @override
  String get sessionNotSaved => 'Impossibile salvare questa sessione.';

  @override
  String get pausedBig => 'IN PAUSA';

  @override
  String get breakNote =>
      'È ora di una pausa di cinque minuti. Fermati e riposa le mani.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Tempo della sezione $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over oltre l\'obiettivo di $time';
  }

  @override
  String ofTarget(String time) {
    return 'obiettivo $time';
  }

  @override
  String focusNamed(String name) {
    return 'Focus: $name';
  }

  @override
  String get sessionProgress => 'Avanzamento della sessione';

  @override
  String percentSpoken(int n) {
    return '$n per cento';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Sezione $n di $total';
  }

  @override
  String nextNamed(String name) {
    return 'Poi: $name';
  }

  @override
  String get nothingLost =>
      'Non è andato perso nulla: il tuo studio è ancora qui. Riprova.';

  @override
  String get retryEnding => 'Riprova a terminare';

  @override
  String get finishingSession => 'Chiusura della sessione…';

  @override
  String get justPlay => 'Suona e basta. Premi Avanti quando vuoi proseguire.';

  @override
  String get exercises => 'Esercizi';

  @override
  String get startFocus => 'Avvia focus';

  @override
  String selectedNamed(String name) {
    return '$name, selezionato';
  }

  @override
  String targetReached(int bpm) {
    return 'Obiettivo raggiunto: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total puliti a $bpm · poi $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total puliti a $bpm BPM';
  }

  @override
  String get tempoDown => 'Riduci il tempo dell\'esercizio';

  @override
  String get exerciseTempo => 'Tempo dell\'esercizio';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm battiti al minuto',
      one: '$bpm battito al minuto',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Aumenta il tempo dell\'esercizio';

  @override
  String targetTime(String time) {
    return 'obiettivo $time';
  }

  @override
  String get finishFocus => 'Termina focus';

  @override
  String get howDidThatGo => 'Com\'è andata?';

  @override
  String get clean => 'Pulito';

  @override
  String get shaky => 'Incerto';

  @override
  String get failed => 'Fallito';

  @override
  String get skip => 'Salta';

  @override
  String get quality => 'Qualità';

  @override
  String get fatigue => 'Stanchezza';

  @override
  String get previous => 'Precedente';

  @override
  String get resume => 'Riprendi';

  @override
  String get pause => 'Pausa';

  @override
  String get next => 'Avanti';

  @override
  String get finishing => 'Chiusura…';

  @override
  String get retryEnd => 'Riprova a terminare';

  @override
  String get beforeStart => 'Prima di iniziare';

  @override
  String plannedTime(String time) {
    return '$time previsti';
  }

  @override
  String get advanceAuto => 'Le sezioni avanzano da sole';

  @override
  String get advanceManual => 'Le sezioni le fai avanzare tu';

  @override
  String get startSession => 'Avvia sessione';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n esercizi',
      one: '$n esercizio',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Sessione completata';

  @override
  String get practised => 'Studiato';

  @override
  String get paused => 'In pausa';

  @override
  String visitedOf(int n, int total) {
    return '$n di $total';
  }

  @override
  String get exerciseAttempts => 'Tentativi degli esercizi';

  @override
  String get current => 'Attuale';

  @override
  String get target => 'Obiettivo';

  @override
  String get difficulty => 'Difficoltà';

  @override
  String cleanCount(int n) {
    return '$n puliti';
  }

  @override
  String get tempoHistory => 'Storico del tempo';

  @override
  String get noTempo => 'Ancora nessun tempo registrato';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tentativi',
      one: '$n tentativo',
    );
    return '$_temp0, da $from a $to BPM';
  }

  @override
  String get metronome => 'Metronomo';

  @override
  String get starting => 'Avvio…';

  @override
  String get couldntStart => 'Avvio non riuscito';

  @override
  String get metronomeTempo => 'Tempo del metronomo';

  @override
  String get lockedFocus => 'Bloccato durante il focus';

  @override
  String get metronomeDown => 'Riduci il tempo del metronomo';

  @override
  String get metronomeUp => 'Aumenta il tempo del metronomo';

  @override
  String useBpm(int bpm) {
    return 'Usa $bpm BPM';
  }

  @override
  String get off => 'Disattivato';

  @override
  String get language => 'Lingua';

  @override
  String get languagePhone => 'Come il telefono';

  @override
  String get languageNote =>
      'Qualcosa suona male? Diccelo con \"Segnala un problema\" qui sotto.';

  @override
  String typeWord(String word) {
    return 'Scrivi $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Scrivi $word per confermare';
  }

  @override
  String get deleteWord => 'ELIMINA';

  @override
  String get updateToOpen => 'Aggiorna l\'app per aprirli.';

  @override
  String hours(int n) {
    return '$n h';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ore',
      one: '$n ora',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minuti',
      one: '$n minuto',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n secondi',
      one: '$n secondo',
    );
    return '$_temp0';
  }

  @override
  String get buildUp =>
      'Arrivaci per gradi. Aggiungi circa 10 minuti al giorno.';

  @override
  String get dayOff => 'Tieni un giorno libero alla settimana.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Un percorso di studio equilibrato.';

  @override
  String pathSummary(String names) {
    return 'Questo percorso punta su: $names.';
  }

  @override
  String todayAt(String time) {
    return 'oggi alle $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'ieri alle $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day alle $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Parte da $bpm BPM';
  }

  @override
  String get sessions => 'Sessioni';

  @override
  String get attempts => 'Tentativi';

  @override
  String get playing => 'In riproduzione';

  @override
  String get stop => 'Ferma';

  @override
  String get focus => 'Focus';
}
