// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get failTitle => 'Exercio couldn\'t open your practice data';

  @override
  String get failRetry => 'Try again';

  @override
  String get failSaveCopy => 'Save a copy of my data';

  @override
  String get reportBug => 'Report a bug';

  @override
  String get failCopied => 'A copy of your data was saved.';

  @override
  String get failAction => 'That didn\'t work. Nothing was changed.';

  @override
  String get browserFailed => 'Couldn\'t open the browser.';

  @override
  String get failCopyNote =>
      'Import can\'t read this copy. It keeps your data safe so it can be recovered by hand. Don\'t attach it to a bug report: reports are public, and the copy contains your notes.';

  @override
  String get failNothingDeleted => 'Nothing has been deleted.';

  @override
  String get failDontUninstall =>
      'Please don\'t uninstall the app. That would erase it.';

  @override
  String get systemFailed => 'Something went wrong. Nothing was changed.';

  @override
  String get exported => 'Your data was exported.';

  @override
  String get imported => 'Your data was imported.';

  @override
  String get importTitle => 'Replace everything?';

  @override
  String get importMessage =>
      'Your routines, history and settings on this phone will be replaced by the backup. This can\'t be undone.';

  @override
  String get importConfirm => 'Replace';

  @override
  String get wipeTitle => 'Delete everything?';

  @override
  String get wipeMessage =>
      'This erases every routine, exercise, session and setting on this phone. It can\'t be undone. Export your data first if you might want it back.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get deleteEverything => 'Delete everything';

  @override
  String get wiped => 'Everything was deleted.';

  @override
  String get about => 'About';

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get enjoying => 'Enjoying the app?';

  @override
  String get exportData => 'Export data';

  @override
  String get importData => 'Import data';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get aboutText =>
      'Guitar practice that works offline. Free and open source, with no account and no ads.';

  @override
  String get sourceCode => 'Source code';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get licences => 'Open-source licences';

  @override
  String get settings => 'Settings';

  @override
  String get settingsLoading => 'Loading settings…';

  @override
  String get theme => 'Theme';

  @override
  String get practiceFields => 'Practice fields';

  @override
  String get metronomeSound => 'Metronome sound';

  @override
  String get practice => 'Practice';

  @override
  String get system => 'System';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'Target BPM';

  @override
  String get currentBpm => 'Current BPM';

  @override
  String get progressGraph => 'Progress graph';

  @override
  String get streak => 'Streak';

  @override
  String get exerciseInfo => 'Exercise info';

  @override
  String get techniquesTrained => 'Techniques trained';

  @override
  String get afterPractice => 'After practice';

  @override
  String get fatigueRating => 'Fatigue rating';

  @override
  String get qualityScore => 'Quality score';

  @override
  String get outcomeRating => 'Clean / Shaky / Failed';

  @override
  String get outcomeNote =>
      'Tempo progression uses Clean / Shaky / Failed ratings. With this off, attempts stay unrated and tempo will not advance.';

  @override
  String get hidingNote =>
      'Hiding a field never deletes what you have already recorded.';

  @override
  String get preview => 'Preview';

  @override
  String get packNote => 'Takes effect the next time the metronome starts.';

  @override
  String get sectionCompletion => 'Section completion';

  @override
  String get manual => 'Manual';

  @override
  String get manualDetail =>
      'The cue sounds, the timer keeps running, and you press Next.';

  @override
  String get autoAdvance => 'Auto-advance';

  @override
  String get autoAdvanceDetail =>
      'Moves on at the target — but never interrupts an attempt in progress.';

  @override
  String get on => 'On';

  @override
  String get needsPermission => 'Needs permission';

  @override
  String get notAvailable => 'Not available on this device';

  @override
  String get backgroundCues => 'Background target cues';

  @override
  String get backgroundCuesOn =>
      'Section and focus target sounds play even when the screen is locked.';

  @override
  String get backgroundCuesOff =>
      'Allow precise practice alerts so section and focus target sounds can play while the screen is locked. Without this, a locked screen may stay silent unless the metronome is running. Practice itself works either way.';

  @override
  String get backgroundCuesEnable => 'Enable background target cues';

  @override
  String get suggestBreaks => 'Suggest breaks';

  @override
  String get suggestBreaksDetail =>
      'One quiet line after 45 minutes without a rest, or 25 if you told Guitar DNA about your hands. It never stops the timer.';

  @override
  String get keepAwake => 'Keep screen awake during practice';

  @override
  String get keepAwakeDetail =>
      'Only while a session is running. Timing and audio are unaffected either way.';

  @override
  String get newRoutine => 'New routine';

  @override
  String get buildRoutine => 'Build my routine';

  @override
  String get buildRoutineDetail =>
      'A few questions, then a routine shaped around your answers.';

  @override
  String get createManually => 'Create manually';

  @override
  String get createManuallyDetail => 'Start from an empty routine.';

  @override
  String get routineName => 'Routine name';

  @override
  String get create => 'Create';

  @override
  String get renameRoutine => 'Rename routine';

  @override
  String get deleteRoutineTitle => 'Delete routine?';

  @override
  String deleteRoutineMessage(String name) {
    return '\"$name\" will be removed from your routines.';
  }

  @override
  String get routines => 'Routines';

  @override
  String get somethingWrong => 'Something went wrong';

  @override
  String get noRoutines => 'No routines yet';

  @override
  String get noRoutinesDetail =>
      'Create a routine to plan how your practice time is divided.';

  @override
  String get addRoutine => 'Routine';

  @override
  String get needHelp => 'Need help building a routine?';

  @override
  String get needHelpDetail =>
      'Answer a few questions and get a routine shaped around what you actually want to play.';

  @override
  String get noSections => 'No sections yet';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sections',
      one: '1 section',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Start practice';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get discard => 'Discard';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get discardTyped => 'Discard what you typed?';

  @override
  String get cancel => 'Cancel';

  @override
  String get addSection => 'Add section';

  @override
  String placementAddTo(String name) {
    return 'Add to \"$name\"';
  }

  @override
  String get placementAddToDetail => 'Keeps your existing section';

  @override
  String placementBoth(String section, String exercise) {
    return 'Section: $section, exercise: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Create another \"$name\" section';
  }

  @override
  String get placementBothDetail => 'Keeps the category as the section';

  @override
  String placementTopic(String name) {
    return 'Use \"$name\" as the section';
  }

  @override
  String get placementTopicDetail => 'The topic becomes the section itself';

  @override
  String get howLong => 'How long?';

  @override
  String get minutes => 'Minutes';

  @override
  String get add => 'Add';

  @override
  String get renameSection => 'Rename section';

  @override
  String get sectionName => 'Section name';

  @override
  String get sectionLength => 'Section length';

  @override
  String get deleteSectionTitle => 'Delete section?';

  @override
  String deleteSectionMessage(String name) {
    return '\"$name\" and its exercises will be removed from this routine.';
  }

  @override
  String removedName(String name) {
    return 'Removed $name';
  }

  @override
  String get undo => 'Undo';

  @override
  String get addExercise => 'Add exercise';

  @override
  String get routineMissing => 'Routine not found';

  @override
  String get routineMissingDetail =>
      'It may have been deleted on another screen.';

  @override
  String get noSectionsDetail => 'Add a section to start shaping this routine.';

  @override
  String get addSectionShort => 'Section';

  @override
  String totalTime(String time) {
    return 'Total $time';
  }

  @override
  String get changeLength => 'Change length';

  @override
  String get noExercises =>
      'No exercises — this section runs on its timer alone.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Progression';

  @override
  String get slotHelp =>
      'Settings here apply to this placement only. Leave a field empty to use the exercise default.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Not set';

  @override
  String defaultValue(String value) {
    return 'Default $value';
  }

  @override
  String get focusMinutes => 'Focus target (minutes)';

  @override
  String get optional => 'Optional';

  @override
  String get tuning => 'Tuning';

  @override
  String get tempoProgression => 'Tempo progression';

  @override
  String get tempoProgressionDetail =>
      'Work a tempo up over repeated clean attempts';

  @override
  String get startBpm => 'Start BPM';

  @override
  String get increaseBy => 'Increase by';

  @override
  String get afterClean => 'After this many clean attempts';

  @override
  String get save => 'Save';

  @override
  String get yourExercises => 'Your exercises';

  @override
  String get recentExercises => 'Recent exercises';

  @override
  String recentIn(String name) {
    return 'Recent in $name';
  }

  @override
  String get allCategories => 'All categories';

  @override
  String get searchHint => 'Search or type anything…';

  @override
  String createNamed(String name) {
    return 'Create \"$name\"';
  }

  @override
  String useAsSection(String name) {
    return 'Use $name as section';
  }

  @override
  String get nothingMatches =>
      'Nothing matches. Type a name to create your own.';

  @override
  String recommendedFor(String name) {
    return 'Recommended for $name';
  }

  @override
  String get recommended => 'Recommended';

  @override
  String get fromOther => 'From your other practice';

  @override
  String get showLess => 'Show less';

  @override
  String showAll(int n) {
    return 'Show all $n';
  }

  @override
  String get back => 'Back';

  @override
  String questionOf(int n, int total) {
    return 'Question $n of $total';
  }

  @override
  String get seeDna => 'See my Guitar DNA';

  @override
  String get q1 =>
      'In three years, what do you want people to say about your playing?';

  @override
  String get q1Detail =>
      'Pick the one that makes you want to pick up the guitar.';

  @override
  String get q2 => 'Which guitar do you play?';

  @override
  String get q2Detail =>
      'Leaves out what your guitar or hand can\'t do. You can skip this.';

  @override
  String get q2With => 'What do you play with?';

  @override
  String get q7 => 'What can you already play cleanly?';

  @override
  String get q7Detail =>
      'Tick all that apply. It sets the starting tempo. You can skip this.';

  @override
  String get noneYet => 'None of these yet';

  @override
  String get q3 => 'Which guitarists make you want to practise?';

  @override
  String q3Detail(int n) {
    return 'Up to $n. Not on the list? Type any name. You can also skip this.';
  }

  @override
  String get searchName => 'Search or type a name';

  @override
  String addNamed(String name) {
    return 'Add \"$name\"';
  }

  @override
  String get chosen => 'Chosen';

  @override
  String noneBuiltIn(String name) {
    return 'No one by that name is built in — add \"$name\" and tell us why they inspire you.';
  }

  @override
  String get q4 => 'What is it about them?';

  @override
  String get q4Skipped =>
      'You skipped choosing guitarists, so there is nothing to say here. Continue.';

  @override
  String get q4Detail =>
      'This matters more than the name. Pick anything that fits.';

  @override
  String get q4None => 'Pick at least one, or they won\'t change your routine.';

  @override
  String get q5 => 'How long is a realistic session?';

  @override
  String get q5Detail =>
      'Honest beats ambitious. A routine you finish is worth more than one you abandon.';

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Days per week';

  @override
  String get q6 => 'Where are you right now?';

  @override
  String get q6Detail => 'Not a level. Just what it currently feels like.';

  @override
  String get q8 => 'What annoys you most about your own playing?';

  @override
  String get q8Detail => 'One answer. This one counts for a lot.';

  @override
  String get q9 => 'Which musical worlds pull at you?';

  @override
  String get q9Detail =>
      'Pick as many as you like, or none. These are pulls, not labels — nothing here decides what you \"are\".';

  @override
  String get q10 => 'If you could fix one thing overnight, what would it be?';

  @override
  String get q10Detail =>
      'The strongest single signal in the whole questionnaire.';

  @override
  String get feelNotes => 'You are still working out where the notes are.';

  @override
  String get feelShapes =>
      'You know shapes, but they do not connect to music yet.';

  @override
  String get feelHands => 'Your hands work. The phrases do not sing yet.';

  @override
  String get feelRepeat => 'Every solo comes out sounding like the last one.';

  @override
  String get feelStuck => 'You practise, and nothing seems to move.';

  @override
  String get yourDna => 'Your Guitar DNA';

  @override
  String get fineTuneOptional => 'Fine-tune (optional)';

  @override
  String get changeMyAnswers => 'Change my answers';

  @override
  String answerGuitar(String value) {
    return 'Guitar: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Played with: $value';
  }

  @override
  String answerWay(String value) {
    return 'How you practise: $value';
  }

  @override
  String answerProblem(String value) {
    return 'What goes wrong: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'Coming up: $value';
  }

  @override
  String answerSong(String name) {
    return 'Song: $name';
  }

  @override
  String get answerBreak => 'Hands: Back after a break';

  @override
  String get answerStretches => 'Hands: No wide stretches';

  @override
  String get yourPath => 'Your practice path';

  @override
  String shapedBy(String names) {
    return 'Shaped by $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days a week',
      one: '1 day a week',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Discard your changes?';

  @override
  String get fineTune => 'Fine-tune';

  @override
  String get wayQuestion => 'How do you want to practise?';

  @override
  String get wayDetail =>
      'Everything on this page is optional. It changes new routines, not saved ones.';

  @override
  String get wayMix => 'Mix it for me';

  @override
  String get problemQuestion => 'What usually goes wrong?';

  @override
  String get comingUpQuestion => 'Is anything coming up?';

  @override
  String get songQuestion => 'Which song are you learning?';

  @override
  String get songName => 'Song name';

  @override
  String get handsQuestion => 'How are your hands?';

  @override
  String get handsBreak => 'I\'m back after a break';

  @override
  String get handsStretches => 'Wide stretches bother me';

  @override
  String get handsPain =>
      'If playing hurts, stop and ask a doctor or a teacher.';

  @override
  String get resetDnaTitle => 'Reset Guitar DNA?';

  @override
  String get resetDnaMessage =>
      'Your answers will be forgotten. Routines you have already saved and everything in History stay exactly as they are.';

  @override
  String get reset => 'Reset';

  @override
  String get dnaUnanswered => 'You have not answered the Guitar DNA questions.';

  @override
  String get dnaOptional =>
      'Optional. The app works exactly the same without it.';

  @override
  String get answerQuestions => 'Answer the questions';

  @override
  String get viewDna => 'View my DNA';

  @override
  String get changeAnswers => 'Change answers';

  @override
  String get anotherRoutine => 'Generate another routine';

  @override
  String get name => 'Name';

  @override
  String get nameRequired => 'Give the routine a name';

  @override
  String get changeSection => 'Change section';

  @override
  String whyNamed(String name) {
    return 'Why $name?';
  }

  @override
  String get addedYourself => 'You added this section yourself.';

  @override
  String get close => 'Close';

  @override
  String get discardRoutine => 'Discard this routine?';

  @override
  String get yourRoutine => 'Your routine';

  @override
  String get regenerate => 'Regenerate';

  @override
  String get nothingLeft => 'Nothing left';

  @override
  String get nothingLeftDetail =>
      'Add a section, or regenerate to start again from your answers.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '1 minute',
    );
    return '$_temp0 · you said $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Reorder $name';
  }

  @override
  String get changeTopics => 'Change topics';

  @override
  String get whyThis => 'Why this?';

  @override
  String get remove => 'Remove';

  @override
  String get noTopics => 'No topics chosen';

  @override
  String get saving => 'Saving…';

  @override
  String get saveRoutine => 'Save routine';

  @override
  String get shorter => 'Shorter';

  @override
  String get longer => 'Longer';

  @override
  String get set => 'Set';

  @override
  String get topics => 'Topics';

  @override
  String get done => 'Done';

  @override
  String dnaSpoken(String levels) {
    return 'Your Guitar DNA. $levels';
  }

  @override
  String get history => 'History';

  @override
  String get historyLoading => 'Loading history…';

  @override
  String get historyUnavailable => 'History is unavailable';

  @override
  String get noSessions => 'No sessions yet';

  @override
  String get noSessionsDetail =>
      'Finish a session from the Practice tab and it will appear here.';

  @override
  String get olderSessions => 'Show older sessions';

  @override
  String get sectionPractice => 'section practice';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n attempts',
      one: '1 attempt',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n min paused';
  }

  @override
  String get sessionNote => 'Session note';

  @override
  String get sessionNoteAsk => 'How did the session go?';

  @override
  String get detailAsk => 'What did you practise?';

  @override
  String get observation => 'Observation';

  @override
  String get observationAsk => 'What did you notice?';

  @override
  String get deleteObservation => 'Delete observation?';

  @override
  String get deleteObservationDetail =>
      'The observation is removed from review. Nothing you practised is affected.';

  @override
  String get sessionReview => 'Session review';

  @override
  String get sessionMissing => 'Session not found';

  @override
  String get sessionMissingDetail => 'This session is no longer available.';

  @override
  String get sections => 'Sections';

  @override
  String get nextTime => 'Next time';

  @override
  String get notes => 'Notes';

  @override
  String get observations => 'Observations';

  @override
  String get addObservation => 'Add observation';

  @override
  String overBy(String time) {
    return 'over by $time';
  }

  @override
  String get sectionPracticeOnly => 'Section practice — no exercise attempts';

  @override
  String targetShort(String value) {
    return 'target $value';
  }

  @override
  String get addDetail => 'Add detail';

  @override
  String get editDetail => 'Edit detail';

  @override
  String get observe => 'Observe';

  @override
  String atTarget(int bpm) {
    return 'At target — $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Ready to move to $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n of $total clean at $bpm BPM';
  }

  @override
  String get placementOnly => 'this placement only';

  @override
  String get addSessionNote => 'Add a note about this session';

  @override
  String get discardSession => 'Discard this session?';

  @override
  String get discardSessionDetail =>
      'The practice in it will not appear in History. This can\'t be undone.';

  @override
  String get interrupted => 'Your session was interrupted';

  @override
  String get interruptedNotSaved =>
      'This session couldn\'t be saved. It is still here.';

  @override
  String get saveAndFinish => 'Save and finish';

  @override
  String get interruptedLast => 'Your last session was interrupted';

  @override
  String get interruptedUnreadable =>
      'Exercio couldn\'t read what was saved of it, so it can\'t be continued. Your history is not affected.';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'This session ran long';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name was planned for $planned and ran for $actual.';
  }

  @override
  String get usePlanned => 'Use planned time';

  @override
  String get keepFull => 'Keep full time';

  @override
  String get addSectionFirst => 'Add a section before practising.';

  @override
  String get endSessionTitle => 'End this session?';

  @override
  String get endSessionDetail =>
      'Everything practised so far is saved to history. The session cannot be resumed.';

  @override
  String get endSession => 'End session';

  @override
  String get sessionNotSaved => 'This session couldn\'t be saved.';

  @override
  String get pausedBig => 'PAUSED';

  @override
  String get breakNote =>
      'Time for a five-minute break. Pause and rest your hands.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Section time $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over over $time target';
  }

  @override
  String ofTarget(String time) {
    return '$time target';
  }

  @override
  String focusNamed(String name) {
    return '$name focus';
  }

  @override
  String get sessionProgress => 'Session progress';

  @override
  String percentSpoken(int n) {
    return '$n percent';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Section $n of $total';
  }

  @override
  String nextNamed(String name) {
    return 'Next: $name';
  }

  @override
  String get nothingLost =>
      'Nothing was lost — your practice is still here. Try again.';

  @override
  String get retryEnding => 'Retry ending session';

  @override
  String get finishingSession => 'Finishing session…';

  @override
  String get justPlay => 'Just play. Use Next when you are ready to move on.';

  @override
  String get exercises => 'Exercises';

  @override
  String get startFocus => 'Start Focus';

  @override
  String selectedNamed(String name) {
    return '$name, selected';
  }

  @override
  String targetReached(int bpm) {
    return 'Target reached — $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total clean at $bpm · next $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total clean at $bpm BPM';
  }

  @override
  String get tempoDown => 'Decrease exercise tempo';

  @override
  String get exerciseTempo => 'Exercise tempo';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm beats per minute',
      one: '1 beat per minute',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Increase exercise tempo';

  @override
  String targetTime(String time) {
    return 'target $time';
  }

  @override
  String get finishFocus => 'Finish Focus';

  @override
  String get howDidThatGo => 'How did that go?';

  @override
  String get clean => 'Clean';

  @override
  String get shaky => 'Shaky';

  @override
  String get failed => 'Failed';

  @override
  String get skip => 'Skip';

  @override
  String get quality => 'Quality';

  @override
  String get fatigue => 'Fatigue';

  @override
  String get previous => 'Previous';

  @override
  String get resume => 'Resume';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Next';

  @override
  String get finishing => 'Finishing…';

  @override
  String get retryEnd => 'Retry end session';

  @override
  String get beforeStart => 'Before you start';

  @override
  String plannedTime(String time) {
    return '$time planned';
  }

  @override
  String get advanceAuto => 'Sections advance automatically';

  @override
  String get advanceManual => 'You advance sections yourself';

  @override
  String get startSession => 'Start session';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercises',
      one: '1 exercise',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Session complete';

  @override
  String get practised => 'Practised';

  @override
  String get paused => 'Paused';

  @override
  String visitedOf(int n, int total) {
    return '$n of $total';
  }

  @override
  String get exerciseAttempts => 'Exercise attempts';

  @override
  String get current => 'Current';

  @override
  String get target => 'Target';

  @override
  String get difficulty => 'Difficulty';

  @override
  String cleanCount(int n) {
    return '$n clean';
  }

  @override
  String get tempoHistory => 'Tempo history';

  @override
  String get noTempo => 'No tempo recorded yet';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n attempts',
      one: '1 attempt',
    );
    return '$_temp0, $from to $to BPM';
  }

  @override
  String get metronome => 'Metronome';

  @override
  String get starting => 'Starting…';

  @override
  String get couldntStart => 'Couldn\'t start';

  @override
  String get metronomeTempo => 'Metronome tempo';

  @override
  String get lockedFocus => 'Locked during focus';

  @override
  String get metronomeDown => 'Decrease metronome tempo';

  @override
  String get metronomeUp => 'Increase metronome tempo';

  @override
  String useBpm(int bpm) {
    return 'Use $bpm BPM';
  }

  @override
  String get off => 'Off';

  @override
  String get language => 'Language';

  @override
  String get languagePhone => 'Same as phone';

  @override
  String get languageNote =>
      'Does something read wrong? Tell us with \"Report a bug\" below.';

  @override
  String typeWord(String word) {
    return 'Type $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get deleteWord => 'DELETE';

  @override
  String get updateToOpen => 'Update the app to open it.';

  @override
  String hours(int n) {
    return '${n}h';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => 'Build up to this. Add about 10 minutes a day.';

  @override
  String get dayOff => 'Keep one day a week off.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'A balanced practice path.';

  @override
  String pathSummary(String names) {
    return 'This path focuses on: $names.';
  }

  @override
  String todayAt(String time) {
    return 'today at $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'yesterday at $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day at $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Starts at $bpm BPM';
  }

  @override
  String get playing => 'Playing';

  @override
  String get stop => 'Stop';

  @override
  String get focus => 'Focus';

  @override
  String get new1 =>
      'Exercio now speaks 15 languages, with right-to-left layouts for Arabic and Persian.';

  @override
  String get new2 =>
      'It follows your phone. To choose another language, open Settings > Language.';

  @override
  String get new3 => 'Topic search works in your language and in English.';
}
