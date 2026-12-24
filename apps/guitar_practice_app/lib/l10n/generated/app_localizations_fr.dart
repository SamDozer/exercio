// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get failTitle => 'Exercio n\'a pas pu ouvrir vos données de travail';

  @override
  String get failRetry => 'Réessayer';

  @override
  String get failSaveCopy => 'Enregistrer une copie de mes données';

  @override
  String get reportBug => 'Signaler un problème';

  @override
  String get failCopied => 'Une copie de vos données a été enregistrée.';

  @override
  String get failAction => 'Cela n\'a pas marché. Rien n\'a été modifié.';

  @override
  String get browserFailed => 'Impossible d\'ouvrir le navigateur.';

  @override
  String get failCopyNote =>
      'L\'importation ne peut pas lire cette copie. Elle garde vos données à l\'abri pour qu\'on puisse les récupérer à la main. Ne la joignez pas à un signalement : ils sont publics et la copie contient vos notes.';

  @override
  String get failNothingDeleted => 'Rien n\'a été supprimé.';

  @override
  String get failDontUninstall =>
      'Merci de ne pas désinstaller l\'appli : cela effacerait les données.';

  @override
  String get systemFailed => 'Un problème est survenu. Rien n\'a été modifié.';

  @override
  String get exported => 'Vos données ont été exportées.';

  @override
  String get imported => 'Vos données ont été importées.';

  @override
  String get importTitle => 'Tout remplacer ?';

  @override
  String get importMessage =>
      'La sauvegarde remplacera les routines, l\'historique et les réglages de ce téléphone. C\'est irréversible.';

  @override
  String get importConfirm => 'Remplacer';

  @override
  String get wipeTitle => 'Tout supprimer ?';

  @override
  String get wipeMessage =>
      'Cela efface toutes les routines, tous les exercices, séances et réglages de ce téléphone. C\'est irréversible. Exportez d\'abord vos données si vous pensez en avoir besoin.';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get areYouSure => 'Vous confirmez ?';

  @override
  String get deleteEverything => 'Tout supprimer';

  @override
  String get wiped => 'Tout a été supprimé.';

  @override
  String get about => 'À propos';

  @override
  String get whatsNew => 'Nouveautés';

  @override
  String get enjoying => 'L\'appli vous plaît ?';

  @override
  String get exportData => 'Exporter les données';

  @override
  String get importData => 'Importer des données';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get aboutText =>
      'Travail de la guitare, sans connexion. Gratuit et open source, sans compte et sans publicité.';

  @override
  String get sourceCode => 'Code source';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get licences => 'Licences open source';

  @override
  String get settings => 'Réglages';

  @override
  String get settingsLoading => 'Chargement des réglages…';

  @override
  String get theme => 'Thème';

  @override
  String get practiceFields => 'Données affichées';

  @override
  String get metronomeSound => 'Son du métronome';

  @override
  String get practice => 'Travail';

  @override
  String get system => 'Système';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'BPM cible';

  @override
  String get currentBpm => 'BPM actuel';

  @override
  String get progressGraph => 'Graphique de progression';

  @override
  String get streak => 'Série';

  @override
  String get exerciseInfo => 'Infos de l\'exercice';

  @override
  String get techniquesTrained => 'Techniques travaillées';

  @override
  String get afterPractice => 'Après la séance';

  @override
  String get fatigueRating => 'Niveau de fatigue';

  @override
  String get qualityScore => 'Note de qualité';

  @override
  String get outcomeRating => 'Propre / Fragile / Raté';

  @override
  String get outcomeNote =>
      'La progression du tempo s\'appuie sur les notes Propre / Fragile / Raté. Si c\'est désactivé, les essais restent sans note et le tempo n\'avance pas.';

  @override
  String get hidingNote =>
      'Masquer une donnée n\'efface jamais ce que vous avez déjà enregistré.';

  @override
  String get preview => 'Écouter';

  @override
  String get packNote => 'Prend effet au prochain démarrage du métronome.';

  @override
  String get sectionCompletion => 'Fin de section';

  @override
  String get manual => 'Manuel';

  @override
  String get manualDetail =>
      'Le signal sonne, le temps continue et vous appuyez sur Suivant.';

  @override
  String get autoAdvance => 'Avance automatique';

  @override
  String get autoAdvanceDetail =>
      'Passe à la suite à l\'objectif, mais n\'interrompt jamais un essai en cours.';

  @override
  String get on => 'Activé';

  @override
  String get needsPermission => 'Autorisation requise';

  @override
  String get notAvailable => 'Non disponible sur cet appareil';

  @override
  String get backgroundCues => 'Signaux en arrière-plan';

  @override
  String get backgroundCuesOn =>
      'Les sons de fin de section et de focus se font entendre même écran verrouillé.';

  @override
  String get backgroundCuesOff =>
      'Autorisez les alarmes précises pour que les sons de fin de section et de focus se fassent entendre écran verrouillé. Sinon, l\'écran verrouillé peut rester silencieux, sauf si le métronome tourne. Le travail fonctionne dans les deux cas.';

  @override
  String get backgroundCuesEnable => 'Activer les signaux en arrière-plan';

  @override
  String get suggestBreaks => 'Proposer des pauses';

  @override
  String get suggestBreaksDetail =>
      'Une ligne discrète après 45 minutes sans repos, ou 25 si vous avez parlé de vos mains à Guitar DNA. Elle n\'arrête jamais le temps.';

  @override
  String get keepAwake => 'Garder l\'écran allumé pendant le travail';

  @override
  String get keepAwakeDetail =>
      'Seulement pendant une séance. Le temps et le son ne changent pas.';

  @override
  String get newRoutine => 'Nouvelle routine';

  @override
  String get buildRoutine => 'Créer ma routine';

  @override
  String get buildRoutineDetail =>
      'Quelques questions, puis une routine bâtie sur vos réponses.';

  @override
  String get createManually => 'Créer à la main';

  @override
  String get createManuallyDetail => 'Partir d\'une routine vide.';

  @override
  String get routineName => 'Nom de la routine';

  @override
  String get create => 'Créer';

  @override
  String get renameRoutine => 'Renommer la routine';

  @override
  String get deleteRoutineTitle => 'Supprimer la routine ?';

  @override
  String deleteRoutineMessage(String name) {
    return '« $name » sera retirée de vos routines.';
  }

  @override
  String get routines => 'Routines';

  @override
  String get somethingWrong => 'Un problème est survenu';

  @override
  String get noRoutines => 'Pas encore de routine';

  @override
  String get noRoutinesDetail =>
      'Créez une routine pour répartir votre temps de travail.';

  @override
  String get addRoutine => 'Routine';

  @override
  String get needHelp => 'Besoin d\'aide pour créer une routine ?';

  @override
  String get needHelpDetail =>
      'Répondez à quelques questions et recevez une routine pensée pour ce que vous voulez vraiment jouer.';

  @override
  String get noSections => 'Pas encore de section';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sections',
      one: '$n section',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Commencer';

  @override
  String get rename => 'Renommer';

  @override
  String get delete => 'Supprimer';

  @override
  String get discard => 'Abandonner';

  @override
  String get keepEditing => 'Continuer à modifier';

  @override
  String get discardTyped => 'Abandonner votre saisie ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get addSection => 'Ajouter une section';

  @override
  String placementAddTo(String name) {
    return 'Ajouter à « $name »';
  }

  @override
  String get placementAddToDetail => 'Garde votre section actuelle';

  @override
  String placementBoth(String section, String exercise) {
    return 'Section : $section, exercice : $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Créer une autre section « $name »';
  }

  @override
  String get placementBothDetail => 'Garde la catégorie comme section';

  @override
  String placementTopic(String name) {
    return 'Utiliser « $name » comme section';
  }

  @override
  String get placementTopicDetail => 'Le sujet devient la section';

  @override
  String get howLong => 'Combien de temps ?';

  @override
  String get minutes => 'Minutes';

  @override
  String get add => 'Ajouter';

  @override
  String get renameSection => 'Renommer la section';

  @override
  String get sectionName => 'Nom de la section';

  @override
  String get sectionLength => 'Durée de la section';

  @override
  String get deleteSectionTitle => 'Supprimer la section ?';

  @override
  String deleteSectionMessage(String name) {
    return '« $name » et ses exercices seront retirés de cette routine.';
  }

  @override
  String removedName(String name) {
    return '$name : retiré';
  }

  @override
  String get undo => 'Rétablir';

  @override
  String get addExercise => 'Ajouter un exercice';

  @override
  String get routineMissing => 'Routine introuvable';

  @override
  String get routineMissingDetail =>
      'Elle a peut-être été supprimée sur un autre écran.';

  @override
  String get noSectionsDetail =>
      'Ajoutez une section pour commencer à construire cette routine.';

  @override
  String get addSectionShort => 'Section';

  @override
  String totalTime(String time) {
    return 'Total $time';
  }

  @override
  String get changeLength => 'Changer la durée';

  @override
  String get noExercises =>
      'Pas d\'exercice : cette section suit seulement son temps.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Progression';

  @override
  String get slotHelp =>
      'Ces réglages ne valent que pour cet emplacement. Laissez un champ vide pour garder la valeur de l\'exercice.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Non défini';

  @override
  String defaultValue(String value) {
    return 'Par défaut : $value';
  }

  @override
  String get focusMinutes => 'Objectif de focus (minutes)';

  @override
  String get optional => 'Facultatif';

  @override
  String get tuning => 'Accordage';

  @override
  String get tempoProgression => 'Progression du tempo';

  @override
  String get tempoProgressionDetail =>
      'Montez le tempo à force d\'essais propres';

  @override
  String get startBpm => 'BPM de départ';

  @override
  String get increaseBy => 'Augmenter de';

  @override
  String get afterClean => 'Après ce nombre d\'essais propres';

  @override
  String get save => 'Enregistrer';

  @override
  String get yourExercises => 'Vos exercices';

  @override
  String get recentExercises => 'Exercices récents';

  @override
  String recentIn(String name) {
    return 'Récents dans $name';
  }

  @override
  String get allCategories => 'Toutes les catégories';

  @override
  String get searchHint => 'Cherchez ou écrivez ce que vous voulez…';

  @override
  String createNamed(String name) {
    return 'Créer « $name »';
  }

  @override
  String useAsSection(String name) {
    return 'Utiliser $name comme section';
  }

  @override
  String get nothingMatches =>
      'Aucun résultat. Écrivez un nom pour créer le vôtre.';

  @override
  String recommendedFor(String name) {
    return 'Recommandé pour $name';
  }

  @override
  String get recommended => 'Recommandé';

  @override
  String get fromOther => 'De vos autres séances';

  @override
  String get showLess => 'Afficher moins';

  @override
  String showAll(int n) {
    return 'Tout afficher ($n)';
  }

  @override
  String get back => 'Retour';

  @override
  String questionOf(int n, int total) {
    return 'Question $n sur $total';
  }

  @override
  String get seeDna => 'Voir mon Guitar DNA';

  @override
  String get q1 => 'Dans trois ans, que voulez-vous qu\'on dise de votre jeu ?';

  @override
  String get q1Detail =>
      'Choisissez ce qui vous donne envie de prendre la guitare.';

  @override
  String get q2 => 'Quelle guitare jouez-vous ?';

  @override
  String get q2Detail =>
      'Écarte ce que votre guitare ou votre main ne peut pas faire. Vous pouvez passer.';

  @override
  String get q2With => 'Avec quoi jouez-vous ?';

  @override
  String get q7 => 'Que jouez-vous déjà proprement ?';

  @override
  String get q7Detail =>
      'Cochez tout ce qui convient. Cela fixe le tempo de départ. Vous pouvez passer.';

  @override
  String get noneYet => 'Rien de tout cela pour l\'instant';

  @override
  String get q3 => 'Quels guitaristes vous donnent envie de travailler ?';

  @override
  String q3Detail(int n) {
    return 'Jusqu\'à $n. Absent de la liste ? Écrivez n\'importe quel nom. Vous pouvez aussi passer.';
  }

  @override
  String get searchName => 'Chercher ou écrire un nom';

  @override
  String addNamed(String name) {
    return 'Ajouter « $name »';
  }

  @override
  String get chosen => 'Choisis';

  @override
  String noneBuiltIn(String name) {
    return 'Personne de ce nom dans la liste. Ajoutez « $name » et dites-nous ce qui vous inspire.';
  }

  @override
  String get q4 => 'Qu\'est-ce qui vous plaît chez eux ?';

  @override
  String get q4Skipped =>
      'Vous n\'avez pas choisi de guitariste, il n\'y a donc rien à dire ici. Continuez.';

  @override
  String get q4Detail =>
      'Cela compte plus que le nom. Choisissez tout ce qui convient.';

  @override
  String get q4None =>
      'Choisissez au moins une réponse, sinon votre routine ne changera pas.';

  @override
  String get q5 => 'Combien dure une séance réaliste ?';

  @override
  String get q5Detail =>
      'Mieux vaut être honnête qu\'ambitieux. Une routine terminée vaut mieux qu\'une routine abandonnée.';

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n heures',
      one: '$n heure',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Jours par semaine';

  @override
  String get q6 => 'Où en êtes-vous ?';

  @override
  String get q6Detail => 'Pas un niveau. Juste votre ressenti du moment.';

  @override
  String get q8 => 'Qu\'est-ce qui vous agace le plus dans votre jeu ?';

  @override
  String get q8Detail => 'Une seule réponse. Elle compte beaucoup.';

  @override
  String get q9 => 'Quels univers musicaux vous attirent ?';

  @override
  String get q9Detail =>
      'Autant que vous voulez, ou aucun. Ce sont des attirances, pas des étiquettes : rien ici ne décide de ce que vous « êtes ».';

  @override
  String get q10 =>
      'Si vous pouviez corriger une chose du jour au lendemain, ce serait quoi ?';

  @override
  String get q10Detail =>
      'La réponse qui pèse le plus de tout le questionnaire.';

  @override
  String get feelNotes => 'Vous cherchez encore où sont les notes.';

  @override
  String get feelShapes =>
      'Vous connaissez les positions, mais elles ne deviennent pas encore de la musique.';

  @override
  String get feelHands =>
      'Les mains suivent. Les phrases ne chantent pas encore.';

  @override
  String get feelRepeat => 'Chaque solo finit par ressembler au précédent.';

  @override
  String get feelStuck => 'Vous travaillez, et rien ne semble bouger.';

  @override
  String get yourDna => 'Votre Guitar DNA';

  @override
  String get fineTuneOptional => 'Affiner (facultatif)';

  @override
  String get changeMyAnswers => 'Modifier mes réponses';

  @override
  String answerGuitar(String value) {
    return 'Guitare : $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Joue avec : $value';
  }

  @override
  String answerWay(String value) {
    return 'Votre façon de travailler : $value';
  }

  @override
  String answerProblem(String value) {
    return 'Ce qui coince : $value';
  }

  @override
  String answerComingUp(String value) {
    return 'À venir : $value';
  }

  @override
  String answerSong(String name) {
    return 'Morceau : $name';
  }

  @override
  String get answerBreak => 'Mains : Reprise après une pause';

  @override
  String get answerStretches => 'Mains : Pas de grands écarts';

  @override
  String get yourPath => 'Votre parcours de travail';

  @override
  String shapedBy(String names) {
    return 'Inspiré par $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours par semaine',
      one: '$days jour par semaine',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Abandonner les modifications ?';

  @override
  String get fineTune => 'Affiner';

  @override
  String get wayQuestion => 'Comment voulez-vous travailler ?';

  @override
  String get wayDetail =>
      'Tout est facultatif sur cette page. Cela change les nouvelles routines, pas celles enregistrées.';

  @override
  String get wayMix => 'Varier pour moi';

  @override
  String get problemQuestion => 'Qu\'est-ce qui coince d\'habitude ?';

  @override
  String get comingUpQuestion => 'Quelque chose de prévu ?';

  @override
  String get songQuestion => 'Quel morceau apprenez-vous ?';

  @override
  String get songName => 'Nom du morceau';

  @override
  String get handsQuestion => 'Comment vont vos mains ?';

  @override
  String get handsBreak => 'Je reprends après une pause';

  @override
  String get handsStretches => 'Les grands écarts me gênent';

  @override
  String get handsPain =>
      'Si jouer fait mal, arrêtez et demandez à un médecin ou à un professeur.';

  @override
  String get resetDnaTitle => 'Réinitialiser Guitar DNA ?';

  @override
  String get resetDnaMessage =>
      'Vos réponses seront oubliées. Les routines enregistrées et tout l\'historique restent tels quels.';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get dnaUnanswered =>
      'Vous n\'avez pas répondu aux questions de Guitar DNA.';

  @override
  String get dnaOptional =>
      'Facultatif. L\'appli fonctionne exactement pareil sans.';

  @override
  String get answerQuestions => 'Répondre aux questions';

  @override
  String get viewDna => 'Voir mon DNA';

  @override
  String get changeAnswers => 'Modifier mes réponses';

  @override
  String get anotherRoutine => 'Générer une autre routine';

  @override
  String get name => 'Nom';

  @override
  String get nameRequired => 'Donnez un nom à la routine';

  @override
  String get changeSection => 'Changer de section';

  @override
  String whyNamed(String name) {
    return 'Pourquoi $name ?';
  }

  @override
  String get addedYourself => 'Vous avez ajouté cette section vous-même.';

  @override
  String get close => 'Fermer';

  @override
  String get discardRoutine => 'Abandonner cette routine ?';

  @override
  String get yourRoutine => 'Votre routine';

  @override
  String get regenerate => 'Générer à nouveau';

  @override
  String get nothingLeft => 'Il ne reste rien';

  @override
  String get nothingLeftDetail =>
      'Ajoutez une section, ou générez à nouveau à partir de vos réponses.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '$n minute',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '$n minute',
    );
    return '$_temp0 · vous aviez dit $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Déplacer $name';
  }

  @override
  String get changeTopics => 'Changer les sujets';

  @override
  String get whyThis => 'Pourquoi ceci ?';

  @override
  String get remove => 'Retirer';

  @override
  String get noTopics => 'Aucun sujet choisi';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get saveRoutine => 'Enregistrer la routine';

  @override
  String get shorter => 'Plus court';

  @override
  String get longer => 'Plus long';

  @override
  String get set => 'Appliquer';

  @override
  String get topics => 'Sujets';

  @override
  String get done => 'Terminé';

  @override
  String dnaSpoken(String levels) {
    return 'Votre Guitar DNA. $levels';
  }

  @override
  String get history => 'Historique';

  @override
  String get historyLoading => 'Chargement de l\'historique…';

  @override
  String get historyUnavailable => 'L\'historique est indisponible';

  @override
  String get noSessions => 'Pas encore de séance';

  @override
  String get noSessionsDetail =>
      'Terminez une séance depuis l\'onglet Travail et elle apparaîtra ici.';

  @override
  String get olderSessions => 'Afficher les séances plus anciennes';

  @override
  String get sectionPractice => 'travail de section';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n essais',
      one: '$n essai',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n min de pause';
  }

  @override
  String get sessionNote => 'Note de séance';

  @override
  String get sessionNoteAsk => 'Comment s\'est passée la séance ?';

  @override
  String get detailAsk => 'Qu\'avez-vous travaillé ?';

  @override
  String get observation => 'Observation';

  @override
  String get observationAsk => 'Qu\'avez-vous remarqué ?';

  @override
  String get deleteObservation => 'Supprimer l\'observation ?';

  @override
  String get deleteObservationDetail =>
      'L\'observation est retirée du bilan. Rien de ce que vous avez travaillé ne change.';

  @override
  String get sessionReview => 'Bilan de la séance';

  @override
  String get sessionMissing => 'Séance introuvable';

  @override
  String get sessionMissingDetail => 'Cette séance n\'est plus disponible.';

  @override
  String get sections => 'Sections';

  @override
  String get nextTime => 'La prochaine fois';

  @override
  String get notes => 'Notes';

  @override
  String get observations => 'Observations';

  @override
  String get addObservation => 'Ajouter une observation';

  @override
  String overBy(String time) {
    return '$time de plus';
  }

  @override
  String get sectionPracticeOnly =>
      'Travail de section, sans essai d\'exercice';

  @override
  String targetShort(String value) {
    return 'cible $value';
  }

  @override
  String get addDetail => 'Ajouter un détail';

  @override
  String get editDetail => 'Modifier le détail';

  @override
  String get observe => 'Observer';

  @override
  String atTarget(int bpm) {
    return 'Objectif atteint : $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Prêt à passer à $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n sur $total propres à $bpm BPM';
  }

  @override
  String get placementOnly => 'cet emplacement seulement';

  @override
  String get addSessionNote => 'Ajoutez une note sur cette séance';

  @override
  String get discardSession => 'Abandonner cette séance ?';

  @override
  String get discardSessionDetail =>
      'Son contenu n\'apparaîtra pas dans l\'historique. C\'est irréversible.';

  @override
  String get interrupted => 'Votre séance a été interrompue';

  @override
  String get interruptedNotSaved =>
      'Impossible d\'enregistrer cette séance. Elle est toujours là.';

  @override
  String get saveAndFinish => 'Enregistrer et terminer';

  @override
  String get interruptedLast => 'Votre dernière séance a été interrompue';

  @override
  String get interruptedUnreadable =>
      'Exercio n\'a pas pu lire ce qui en était enregistré, elle ne peut donc pas reprendre. Votre historique n\'est pas touché.';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'Cette séance a débordé';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name était prévue pour $planned et a duré $actual.';
  }

  @override
  String get usePlanned => 'Garder le temps prévu';

  @override
  String get keepFull => 'Garder tout le temps';

  @override
  String get addSectionFirst => 'Ajoutez une section avant de travailler.';

  @override
  String get endSessionTitle => 'Terminer cette séance ?';

  @override
  String get endSessionDetail =>
      'Tout ce que vous avez travaillé est enregistré dans l\'historique. La séance ne pourra pas reprendre.';

  @override
  String get endSession => 'Terminer la séance';

  @override
  String get sessionNotSaved => 'Impossible d\'enregistrer cette séance.';

  @override
  String get pausedBig => 'EN PAUSE';

  @override
  String get breakNote =>
      'C\'est l\'heure d\'une pause de cinq minutes. Mettez en pause et reposez vos mains.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Temps de la section $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over au-delà de $time';
  }

  @override
  String ofTarget(String time) {
    return 'objectif $time';
  }

  @override
  String focusNamed(String name) {
    return 'Focus : $name';
  }

  @override
  String get sessionProgress => 'Progression de la séance';

  @override
  String percentSpoken(int n) {
    return '$n pour cent';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Section $n sur $total';
  }

  @override
  String nextNamed(String name) {
    return 'Ensuite : $name';
  }

  @override
  String get nothingLost =>
      'Rien n\'est perdu : votre travail est toujours là. Réessayez.';

  @override
  String get retryEnding => 'Réessayer de terminer';

  @override
  String get finishingSession => 'Fin de la séance…';

  @override
  String get justPlay =>
      'Jouez, tout simplement. Appuyez sur Suivant quand vous voulez continuer.';

  @override
  String get exercises => 'Exercices';

  @override
  String get startFocus => 'Démarrer le focus';

  @override
  String selectedNamed(String name) {
    return '$name, sélectionné';
  }

  @override
  String targetReached(int bpm) {
    return 'Objectif atteint : $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total propres à $bpm · ensuite $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total propres à $bpm BPM';
  }

  @override
  String get tempoDown => 'Baisser le tempo de l\'exercice';

  @override
  String get exerciseTempo => 'Tempo de l\'exercice';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm battements par minute',
      one: '$bpm battement par minute',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Augmenter le tempo de l\'exercice';

  @override
  String targetTime(String time) {
    return 'objectif $time';
  }

  @override
  String get finishFocus => 'Terminer le focus';

  @override
  String get howDidThatGo => 'C\'était comment ?';

  @override
  String get clean => 'Propre';

  @override
  String get shaky => 'Fragile';

  @override
  String get failed => 'Raté';

  @override
  String get skip => 'Passer';

  @override
  String get quality => 'Qualité';

  @override
  String get fatigue => 'Fatigue';

  @override
  String get previous => 'Précédent';

  @override
  String get resume => 'Reprendre';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Suivant';

  @override
  String get finishing => 'Fin en cours…';

  @override
  String get retryEnd => 'Réessayer de terminer';

  @override
  String get beforeStart => 'Avant de commencer';

  @override
  String plannedTime(String time) {
    return '$time prévues';
  }

  @override
  String get advanceAuto => 'Les sections s\'enchaînent toutes seules';

  @override
  String get advanceManual => 'Vous passez les sections vous-même';

  @override
  String get startSession => 'Démarrer la séance';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercices',
      one: '$n exercice',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Séance terminée';

  @override
  String get practised => 'Travaillé';

  @override
  String get paused => 'En pause';

  @override
  String visitedOf(int n, int total) {
    return '$n sur $total';
  }

  @override
  String get exerciseAttempts => 'Essais d\'exercices';

  @override
  String get current => 'Actuel';

  @override
  String get target => 'Cible';

  @override
  String get difficulty => 'Difficulté';

  @override
  String cleanCount(int n) {
    return '$n propres';
  }

  @override
  String get tempoHistory => 'Historique du tempo';

  @override
  String get noTempo => 'Aucun tempo enregistré';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n essais',
      one: '$n essai',
    );
    return '$_temp0, de $from à $to BPM';
  }

  @override
  String get metronome => 'Métronome';

  @override
  String get starting => 'Démarrage…';

  @override
  String get couldntStart => 'Démarrage impossible';

  @override
  String get metronomeTempo => 'Tempo du métronome';

  @override
  String get lockedFocus => 'Verrouillé pendant le focus';

  @override
  String get metronomeDown => 'Baisser le tempo du métronome';

  @override
  String get metronomeUp => 'Augmenter le tempo du métronome';

  @override
  String useBpm(int bpm) {
    return 'Utiliser $bpm BPM';
  }

  @override
  String get off => 'Désactivé';

  @override
  String get language => 'Langue';

  @override
  String get languagePhone => 'Celle du téléphone';

  @override
  String get languageNote =>
      'Quelque chose sonne faux ? Dites-le-nous avec « Signaler un problème » plus bas.';

  @override
  String typeWord(String word) {
    return 'Écrivez $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Écrivez $word pour confirmer';
  }

  @override
  String get deleteWord => 'SUPPRIMER';

  @override
  String get updateToOpen => 'Mettez l\'appli à jour pour les ouvrir.';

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
      other: '$n heures',
      one: '$n heure',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '$n minute',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n secondes',
      one: '$n seconde',
    );
    return '$_temp0';
  }

  @override
  String get buildUp =>
      'Arrivez-y petit à petit. Ajoutez environ 10 minutes par jour.';

  @override
  String get dayOff => 'Gardez un jour de repos par semaine.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Un parcours de travail équilibré.';

  @override
  String pathSummary(String names) {
    return 'Ce parcours met l\'accent sur : $names.';
  }

  @override
  String todayAt(String time) {
    return 'aujourd\'hui à $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'hier à $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day à $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Commence à $bpm BPM';
  }

  @override
  String get sessions => 'Séances';

  @override
  String get attempts => 'Essais';

  @override
  String get playing => 'En cours';

  @override
  String get stop => 'Arrêter';

  @override
  String get focus => 'Focus';
}
