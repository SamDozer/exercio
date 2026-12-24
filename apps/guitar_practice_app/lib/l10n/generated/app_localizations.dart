import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('de'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh')
  ];

  /// No description provided for @failTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercio couldn\'t open your practice data'**
  String get failTitle;

  /// No description provided for @failRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get failRetry;

  /// No description provided for @failSaveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save a copy of my data'**
  String get failSaveCopy;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get reportBug;

  /// No description provided for @failCopied.
  ///
  /// In en, this message translates to:
  /// **'A copy of your data was saved.'**
  String get failCopied;

  /// No description provided for @failAction.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Nothing was changed.'**
  String get failAction;

  /// No description provided for @browserFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser.'**
  String get browserFailed;

  /// No description provided for @failCopyNote.
  ///
  /// In en, this message translates to:
  /// **'Import can\'t read this copy. It keeps your data safe so it can be recovered by hand. Don\'t attach it to a bug report: reports are public, and the copy contains your notes.'**
  String get failCopyNote;

  /// No description provided for @failNothingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been deleted.'**
  String get failNothingDeleted;

  /// No description provided for @failDontUninstall.
  ///
  /// In en, this message translates to:
  /// **'Please don\'t uninstall the app. That would erase it.'**
  String get failDontUninstall;

  /// No description provided for @systemFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Nothing was changed.'**
  String get systemFailed;

  /// No description provided for @exported.
  ///
  /// In en, this message translates to:
  /// **'Your data was exported.'**
  String get exported;

  /// No description provided for @imported.
  ///
  /// In en, this message translates to:
  /// **'Your data was imported.'**
  String get imported;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace everything?'**
  String get importTitle;

  /// No description provided for @importMessage.
  ///
  /// In en, this message translates to:
  /// **'Your routines, history and settings on this phone will be replaced by the backup. This can\'t be undone.'**
  String get importMessage;

  /// No description provided for @importConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get importConfirm;

  /// No description provided for @wipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get wipeTitle;

  /// No description provided for @wipeMessage.
  ///
  /// In en, this message translates to:
  /// **'This erases every routine, exercise, session and setting on this phone. It can\'t be undone. Export your data first if you might want it back.'**
  String get wipeMessage;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @deleteEverything.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get deleteEverything;

  /// No description provided for @wiped.
  ///
  /// In en, this message translates to:
  /// **'Everything was deleted.'**
  String get wiped;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNew;

  /// No description provided for @enjoying.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the app?'**
  String get enjoying;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get exportData;

  /// No description provided for @importData.
  ///
  /// In en, this message translates to:
  /// **'Import data'**
  String get importData;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'Guitar practice that works offline. Free and open source, with no account and no ads.'**
  String get aboutText;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get sourceCode;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get licences;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading settings…'**
  String get settingsLoading;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @practiceFields.
  ///
  /// In en, this message translates to:
  /// **'Practice fields'**
  String get practiceFields;

  /// No description provided for @metronomeSound.
  ///
  /// In en, this message translates to:
  /// **'Metronome sound'**
  String get metronomeSound;

  /// No description provided for @practice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get practice;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @tempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get tempo;

  /// No description provided for @targetBpm.
  ///
  /// In en, this message translates to:
  /// **'Target BPM'**
  String get targetBpm;

  /// No description provided for @currentBpm.
  ///
  /// In en, this message translates to:
  /// **'Current BPM'**
  String get currentBpm;

  /// No description provided for @progressGraph.
  ///
  /// In en, this message translates to:
  /// **'Progress graph'**
  String get progressGraph;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @exerciseInfo.
  ///
  /// In en, this message translates to:
  /// **'Exercise info'**
  String get exerciseInfo;

  /// No description provided for @techniquesTrained.
  ///
  /// In en, this message translates to:
  /// **'Techniques trained'**
  String get techniquesTrained;

  /// No description provided for @afterPractice.
  ///
  /// In en, this message translates to:
  /// **'After practice'**
  String get afterPractice;

  /// No description provided for @fatigueRating.
  ///
  /// In en, this message translates to:
  /// **'Fatigue rating'**
  String get fatigueRating;

  /// No description provided for @qualityScore.
  ///
  /// In en, this message translates to:
  /// **'Quality score'**
  String get qualityScore;

  /// No description provided for @outcomeRating.
  ///
  /// In en, this message translates to:
  /// **'Clean / Shaky / Failed'**
  String get outcomeRating;

  /// No description provided for @outcomeNote.
  ///
  /// In en, this message translates to:
  /// **'Tempo progression uses Clean / Shaky / Failed ratings. With this off, attempts stay unrated and tempo will not advance.'**
  String get outcomeNote;

  /// No description provided for @hidingNote.
  ///
  /// In en, this message translates to:
  /// **'Hiding a field never deletes what you have already recorded.'**
  String get hidingNote;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @packNote.
  ///
  /// In en, this message translates to:
  /// **'Takes effect the next time the metronome starts.'**
  String get packNote;

  /// No description provided for @sectionCompletion.
  ///
  /// In en, this message translates to:
  /// **'Section completion'**
  String get sectionCompletion;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @manualDetail.
  ///
  /// In en, this message translates to:
  /// **'The cue sounds, the timer keeps running, and you press Next.'**
  String get manualDetail;

  /// No description provided for @autoAdvance.
  ///
  /// In en, this message translates to:
  /// **'Auto-advance'**
  String get autoAdvance;

  /// No description provided for @autoAdvanceDetail.
  ///
  /// In en, this message translates to:
  /// **'Moves on at the target — but never interrupts an attempt in progress.'**
  String get autoAdvanceDetail;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @needsPermission.
  ///
  /// In en, this message translates to:
  /// **'Needs permission'**
  String get needsPermission;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get notAvailable;

  /// No description provided for @backgroundCues.
  ///
  /// In en, this message translates to:
  /// **'Background target cues'**
  String get backgroundCues;

  /// No description provided for @backgroundCuesOn.
  ///
  /// In en, this message translates to:
  /// **'Section and focus target sounds play even when the screen is locked.'**
  String get backgroundCuesOn;

  /// No description provided for @backgroundCuesOff.
  ///
  /// In en, this message translates to:
  /// **'Allow precise practice alerts so section and focus target sounds can play while the screen is locked. Without this, a locked screen may stay silent unless the metronome is running. Practice itself works either way.'**
  String get backgroundCuesOff;

  /// No description provided for @backgroundCuesEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable background target cues'**
  String get backgroundCuesEnable;

  /// No description provided for @suggestBreaks.
  ///
  /// In en, this message translates to:
  /// **'Suggest breaks'**
  String get suggestBreaks;

  /// No description provided for @suggestBreaksDetail.
  ///
  /// In en, this message translates to:
  /// **'One quiet line after 45 minutes without a rest, or 25 if you told Guitar DNA about your hands. It never stops the timer.'**
  String get suggestBreaksDetail;

  /// No description provided for @keepAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep screen awake during practice'**
  String get keepAwake;

  /// No description provided for @keepAwakeDetail.
  ///
  /// In en, this message translates to:
  /// **'Only while a session is running. Timing and audio are unaffected either way.'**
  String get keepAwakeDetail;

  /// No description provided for @newRoutine.
  ///
  /// In en, this message translates to:
  /// **'New routine'**
  String get newRoutine;

  /// No description provided for @buildRoutine.
  ///
  /// In en, this message translates to:
  /// **'Build my routine'**
  String get buildRoutine;

  /// No description provided for @buildRoutineDetail.
  ///
  /// In en, this message translates to:
  /// **'A few questions, then a routine shaped around your answers.'**
  String get buildRoutineDetail;

  /// No description provided for @createManually.
  ///
  /// In en, this message translates to:
  /// **'Create manually'**
  String get createManually;

  /// No description provided for @createManuallyDetail.
  ///
  /// In en, this message translates to:
  /// **'Start from an empty routine.'**
  String get createManuallyDetail;

  /// No description provided for @routineName.
  ///
  /// In en, this message translates to:
  /// **'Routine name'**
  String get routineName;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @renameRoutine.
  ///
  /// In en, this message translates to:
  /// **'Rename routine'**
  String get renameRoutine;

  /// No description provided for @deleteRoutineTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete routine?'**
  String get deleteRoutineTitle;

  /// No description provided for @deleteRoutineMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from your routines.'**
  String deleteRoutineMessage(String name);

  /// No description provided for @routines.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get routines;

  /// No description provided for @somethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWrong;

  /// No description provided for @noRoutines.
  ///
  /// In en, this message translates to:
  /// **'No routines yet'**
  String get noRoutines;

  /// No description provided for @noRoutinesDetail.
  ///
  /// In en, this message translates to:
  /// **'Create a routine to plan how your practice time is divided.'**
  String get noRoutinesDetail;

  /// No description provided for @addRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get addRoutine;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help building a routine?'**
  String get needHelp;

  /// No description provided for @needHelpDetail.
  ///
  /// In en, this message translates to:
  /// **'Answer a few questions and get a routine shaped around what you actually want to play.'**
  String get needHelpDetail;

  /// No description provided for @noSections.
  ///
  /// In en, this message translates to:
  /// **'No sections yet'**
  String get noSections;

  /// No description provided for @sectionCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 section} other{{n} sections}}'**
  String sectionCount(int n);

  /// No description provided for @startPractice.
  ///
  /// In en, this message translates to:
  /// **'Start practice'**
  String get startPractice;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @discardTyped.
  ///
  /// In en, this message translates to:
  /// **'Discard what you typed?'**
  String get discardTyped;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @addSection.
  ///
  /// In en, this message translates to:
  /// **'Add section'**
  String get addSection;

  /// No description provided for @placementAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to \"{name}\"'**
  String placementAddTo(String name);

  /// No description provided for @placementAddToDetail.
  ///
  /// In en, this message translates to:
  /// **'Keeps your existing section'**
  String get placementAddToDetail;

  /// No description provided for @placementBoth.
  ///
  /// In en, this message translates to:
  /// **'Section: {section}, exercise: {exercise}'**
  String placementBoth(String section, String exercise);

  /// No description provided for @placementAnother.
  ///
  /// In en, this message translates to:
  /// **'Create another \"{name}\" section'**
  String placementAnother(String name);

  /// No description provided for @placementBothDetail.
  ///
  /// In en, this message translates to:
  /// **'Keeps the category as the section'**
  String get placementBothDetail;

  /// No description provided for @placementTopic.
  ///
  /// In en, this message translates to:
  /// **'Use \"{name}\" as the section'**
  String placementTopic(String name);

  /// No description provided for @placementTopicDetail.
  ///
  /// In en, this message translates to:
  /// **'The topic becomes the section itself'**
  String get placementTopicDetail;

  /// No description provided for @howLong.
  ///
  /// In en, this message translates to:
  /// **'How long?'**
  String get howLong;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @renameSection.
  ///
  /// In en, this message translates to:
  /// **'Rename section'**
  String get renameSection;

  /// No description provided for @sectionName.
  ///
  /// In en, this message translates to:
  /// **'Section name'**
  String get sectionName;

  /// No description provided for @sectionLength.
  ///
  /// In en, this message translates to:
  /// **'Section length'**
  String get sectionLength;

  /// No description provided for @deleteSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete section?'**
  String get deleteSectionTitle;

  /// No description provided for @deleteSectionMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" and its exercises will be removed from this routine.'**
  String deleteSectionMessage(String name);

  /// No description provided for @removedName.
  ///
  /// In en, this message translates to:
  /// **'Removed {name}'**
  String removedName(String name);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get addExercise;

  /// No description provided for @routineMissing.
  ///
  /// In en, this message translates to:
  /// **'Routine not found'**
  String get routineMissing;

  /// No description provided for @routineMissingDetail.
  ///
  /// In en, this message translates to:
  /// **'It may have been deleted on another screen.'**
  String get routineMissingDetail;

  /// No description provided for @noSectionsDetail.
  ///
  /// In en, this message translates to:
  /// **'Add a section to start shaping this routine.'**
  String get noSectionsDetail;

  /// No description provided for @addSectionShort.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get addSectionShort;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total {time}'**
  String totalTime(String time);

  /// No description provided for @changeLength.
  ///
  /// In en, this message translates to:
  /// **'Change length'**
  String get changeLength;

  /// No description provided for @noExercises.
  ///
  /// In en, this message translates to:
  /// **'No exercises — this section runs on its timer alone.'**
  String get noExercises;

  /// No description provided for @bpmValue.
  ///
  /// In en, this message translates to:
  /// **'{bpm} BPM'**
  String bpmValue(int bpm);

  /// No description provided for @progression.
  ///
  /// In en, this message translates to:
  /// **'Progression'**
  String get progression;

  /// No description provided for @slotHelp.
  ///
  /// In en, this message translates to:
  /// **'Settings here apply to this placement only. Leave a field empty to use the exercise default.'**
  String get slotHelp;

  /// No description provided for @bpm.
  ///
  /// In en, this message translates to:
  /// **'BPM'**
  String get bpm;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @defaultValue.
  ///
  /// In en, this message translates to:
  /// **'Default {value}'**
  String defaultValue(String value);

  /// No description provided for @focusMinutes.
  ///
  /// In en, this message translates to:
  /// **'Focus target (minutes)'**
  String get focusMinutes;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @tuning.
  ///
  /// In en, this message translates to:
  /// **'Tuning'**
  String get tuning;

  /// No description provided for @tempoProgression.
  ///
  /// In en, this message translates to:
  /// **'Tempo progression'**
  String get tempoProgression;

  /// No description provided for @tempoProgressionDetail.
  ///
  /// In en, this message translates to:
  /// **'Work a tempo up over repeated clean attempts'**
  String get tempoProgressionDetail;

  /// No description provided for @startBpm.
  ///
  /// In en, this message translates to:
  /// **'Start BPM'**
  String get startBpm;

  /// No description provided for @increaseBy.
  ///
  /// In en, this message translates to:
  /// **'Increase by'**
  String get increaseBy;

  /// No description provided for @afterClean.
  ///
  /// In en, this message translates to:
  /// **'After this many clean attempts'**
  String get afterClean;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @yourExercises.
  ///
  /// In en, this message translates to:
  /// **'Your exercises'**
  String get yourExercises;

  /// No description provided for @recentExercises.
  ///
  /// In en, this message translates to:
  /// **'Recent exercises'**
  String get recentExercises;

  /// No description provided for @recentIn.
  ///
  /// In en, this message translates to:
  /// **'Recent in {name}'**
  String recentIn(String name);

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search or type anything…'**
  String get searchHint;

  /// No description provided for @createNamed.
  ///
  /// In en, this message translates to:
  /// **'Create \"{name}\"'**
  String createNamed(String name);

  /// No description provided for @useAsSection.
  ///
  /// In en, this message translates to:
  /// **'Use {name} as section'**
  String useAsSection(String name);

  /// No description provided for @nothingMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches. Type a name to create your own.'**
  String get nothingMatches;

  /// No description provided for @recommendedFor.
  ///
  /// In en, this message translates to:
  /// **'Recommended for {name}'**
  String recommendedFor(String name);

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @fromOther.
  ///
  /// In en, this message translates to:
  /// **'From your other practice'**
  String get fromOther;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {n}'**
  String showAll(int n);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {n} of {total}'**
  String questionOf(int n, int total);

  /// No description provided for @seeDna.
  ///
  /// In en, this message translates to:
  /// **'See my Guitar DNA'**
  String get seeDna;

  /// No description provided for @q1.
  ///
  /// In en, this message translates to:
  /// **'In three years, what do you want people to say about your playing?'**
  String get q1;

  /// No description provided for @q1Detail.
  ///
  /// In en, this message translates to:
  /// **'Pick the one that makes you want to pick up the guitar.'**
  String get q1Detail;

  /// No description provided for @q2.
  ///
  /// In en, this message translates to:
  /// **'Which guitar do you play?'**
  String get q2;

  /// No description provided for @q2Detail.
  ///
  /// In en, this message translates to:
  /// **'Leaves out what your guitar or hand can\'t do. You can skip this.'**
  String get q2Detail;

  /// No description provided for @q2With.
  ///
  /// In en, this message translates to:
  /// **'What do you play with?'**
  String get q2With;

  /// No description provided for @q7.
  ///
  /// In en, this message translates to:
  /// **'What can you already play cleanly?'**
  String get q7;

  /// No description provided for @q7Detail.
  ///
  /// In en, this message translates to:
  /// **'Tick all that apply. It sets the starting tempo. You can skip this.'**
  String get q7Detail;

  /// No description provided for @noneYet.
  ///
  /// In en, this message translates to:
  /// **'None of these yet'**
  String get noneYet;

  /// No description provided for @q3.
  ///
  /// In en, this message translates to:
  /// **'Which guitarists make you want to practise?'**
  String get q3;

  /// No description provided for @q3Detail.
  ///
  /// In en, this message translates to:
  /// **'Up to {n}. Not on the list? Type any name. You can also skip this.'**
  String q3Detail(int n);

  /// No description provided for @searchName.
  ///
  /// In en, this message translates to:
  /// **'Search or type a name'**
  String get searchName;

  /// No description provided for @addNamed.
  ///
  /// In en, this message translates to:
  /// **'Add \"{name}\"'**
  String addNamed(String name);

  /// No description provided for @chosen.
  ///
  /// In en, this message translates to:
  /// **'Chosen'**
  String get chosen;

  /// No description provided for @noneBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'No one by that name is built in — add \"{name}\" and tell us why they inspire you.'**
  String noneBuiltIn(String name);

  /// No description provided for @q4.
  ///
  /// In en, this message translates to:
  /// **'What is it about them?'**
  String get q4;

  /// No description provided for @q4Skipped.
  ///
  /// In en, this message translates to:
  /// **'You skipped choosing guitarists, so there is nothing to say here. Continue.'**
  String get q4Skipped;

  /// No description provided for @q4Detail.
  ///
  /// In en, this message translates to:
  /// **'This matters more than the name. Pick anything that fits.'**
  String get q4Detail;

  /// No description provided for @q4None.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one, or they won\'t change your routine.'**
  String get q4None;

  /// No description provided for @q5.
  ///
  /// In en, this message translates to:
  /// **'How long is a realistic session?'**
  String get q5;

  /// No description provided for @q5Detail.
  ///
  /// In en, this message translates to:
  /// **'Honest beats ambitious. A routine you finish is worth more than one you abandon.'**
  String get q5Detail;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String minutesShort(int n);

  /// No description provided for @hoursLong.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hour} other{{n} hours}}'**
  String hoursLong(int n);

  /// No description provided for @daysPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Days per week'**
  String get daysPerWeek;

  /// No description provided for @q6.
  ///
  /// In en, this message translates to:
  /// **'Where are you right now?'**
  String get q6;

  /// No description provided for @q6Detail.
  ///
  /// In en, this message translates to:
  /// **'Not a level. Just what it currently feels like.'**
  String get q6Detail;

  /// No description provided for @q8.
  ///
  /// In en, this message translates to:
  /// **'What annoys you most about your own playing?'**
  String get q8;

  /// No description provided for @q8Detail.
  ///
  /// In en, this message translates to:
  /// **'One answer. This one counts for a lot.'**
  String get q8Detail;

  /// No description provided for @q9.
  ///
  /// In en, this message translates to:
  /// **'Which musical worlds pull at you?'**
  String get q9;

  /// No description provided for @q9Detail.
  ///
  /// In en, this message translates to:
  /// **'Pick as many as you like, or none. These are pulls, not labels — nothing here decides what you \"are\".'**
  String get q9Detail;

  /// No description provided for @q10.
  ///
  /// In en, this message translates to:
  /// **'If you could fix one thing overnight, what would it be?'**
  String get q10;

  /// No description provided for @q10Detail.
  ///
  /// In en, this message translates to:
  /// **'The strongest single signal in the whole questionnaire.'**
  String get q10Detail;

  /// No description provided for @feelNotes.
  ///
  /// In en, this message translates to:
  /// **'You are still working out where the notes are.'**
  String get feelNotes;

  /// No description provided for @feelShapes.
  ///
  /// In en, this message translates to:
  /// **'You know shapes, but they do not connect to music yet.'**
  String get feelShapes;

  /// No description provided for @feelHands.
  ///
  /// In en, this message translates to:
  /// **'Your hands work. The phrases do not sing yet.'**
  String get feelHands;

  /// No description provided for @feelRepeat.
  ///
  /// In en, this message translates to:
  /// **'Every solo comes out sounding like the last one.'**
  String get feelRepeat;

  /// No description provided for @feelStuck.
  ///
  /// In en, this message translates to:
  /// **'You practise, and nothing seems to move.'**
  String get feelStuck;

  /// No description provided for @yourDna.
  ///
  /// In en, this message translates to:
  /// **'Your Guitar DNA'**
  String get yourDna;

  /// No description provided for @fineTuneOptional.
  ///
  /// In en, this message translates to:
  /// **'Fine-tune (optional)'**
  String get fineTuneOptional;

  /// No description provided for @changeMyAnswers.
  ///
  /// In en, this message translates to:
  /// **'Change my answers'**
  String get changeMyAnswers;

  /// No description provided for @answerGuitar.
  ///
  /// In en, this message translates to:
  /// **'Guitar: {value}'**
  String answerGuitar(String value);

  /// No description provided for @answerPlayedWith.
  ///
  /// In en, this message translates to:
  /// **'Played with: {value}'**
  String answerPlayedWith(String value);

  /// No description provided for @answerWay.
  ///
  /// In en, this message translates to:
  /// **'How you practise: {value}'**
  String answerWay(String value);

  /// No description provided for @answerProblem.
  ///
  /// In en, this message translates to:
  /// **'What goes wrong: {value}'**
  String answerProblem(String value);

  /// No description provided for @answerComingUp.
  ///
  /// In en, this message translates to:
  /// **'Coming up: {value}'**
  String answerComingUp(String value);

  /// No description provided for @answerSong.
  ///
  /// In en, this message translates to:
  /// **'Song: {name}'**
  String answerSong(String name);

  /// No description provided for @answerBreak.
  ///
  /// In en, this message translates to:
  /// **'Hands: Back after a break'**
  String get answerBreak;

  /// No description provided for @answerStretches.
  ///
  /// In en, this message translates to:
  /// **'Hands: No wide stretches'**
  String get answerStretches;

  /// No description provided for @yourPath.
  ///
  /// In en, this message translates to:
  /// **'Your practice path'**
  String get yourPath;

  /// No description provided for @shapedBy.
  ///
  /// In en, this message translates to:
  /// **'Shaped by {names}'**
  String shapedBy(String names);

  /// No description provided for @minutesAndDays.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute} other{{minutes} minutes}}, {days, plural, =1{1 day a week} other{{days} days a week}}'**
  String minutesAndDays(int minutes, int days);

  /// No description provided for @discardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard your changes?'**
  String get discardChanges;

  /// No description provided for @fineTune.
  ///
  /// In en, this message translates to:
  /// **'Fine-tune'**
  String get fineTune;

  /// No description provided for @wayQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do you want to practise?'**
  String get wayQuestion;

  /// No description provided for @wayDetail.
  ///
  /// In en, this message translates to:
  /// **'Everything on this page is optional. It changes new routines, not saved ones.'**
  String get wayDetail;

  /// No description provided for @wayMix.
  ///
  /// In en, this message translates to:
  /// **'Mix it for me'**
  String get wayMix;

  /// No description provided for @problemQuestion.
  ///
  /// In en, this message translates to:
  /// **'What usually goes wrong?'**
  String get problemQuestion;

  /// No description provided for @comingUpQuestion.
  ///
  /// In en, this message translates to:
  /// **'Is anything coming up?'**
  String get comingUpQuestion;

  /// No description provided for @songQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which song are you learning?'**
  String get songQuestion;

  /// No description provided for @songName.
  ///
  /// In en, this message translates to:
  /// **'Song name'**
  String get songName;

  /// No description provided for @handsQuestion.
  ///
  /// In en, this message translates to:
  /// **'How are your hands?'**
  String get handsQuestion;

  /// No description provided for @handsBreak.
  ///
  /// In en, this message translates to:
  /// **'I\'m back after a break'**
  String get handsBreak;

  /// No description provided for @handsStretches.
  ///
  /// In en, this message translates to:
  /// **'Wide stretches bother me'**
  String get handsStretches;

  /// No description provided for @handsPain.
  ///
  /// In en, this message translates to:
  /// **'If playing hurts, stop and ask a doctor or a teacher.'**
  String get handsPain;

  /// No description provided for @resetDnaTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Guitar DNA?'**
  String get resetDnaTitle;

  /// No description provided for @resetDnaMessage.
  ///
  /// In en, this message translates to:
  /// **'Your answers will be forgotten. Routines you have already saved and everything in History stay exactly as they are.'**
  String get resetDnaMessage;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @dnaUnanswered.
  ///
  /// In en, this message translates to:
  /// **'You have not answered the Guitar DNA questions.'**
  String get dnaUnanswered;

  /// No description provided for @dnaOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional. The app works exactly the same without it.'**
  String get dnaOptional;

  /// No description provided for @answerQuestions.
  ///
  /// In en, this message translates to:
  /// **'Answer the questions'**
  String get answerQuestions;

  /// No description provided for @viewDna.
  ///
  /// In en, this message translates to:
  /// **'View my DNA'**
  String get viewDna;

  /// No description provided for @changeAnswers.
  ///
  /// In en, this message translates to:
  /// **'Change answers'**
  String get changeAnswers;

  /// No description provided for @anotherRoutine.
  ///
  /// In en, this message translates to:
  /// **'Generate another routine'**
  String get anotherRoutine;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the routine a name'**
  String get nameRequired;

  /// No description provided for @changeSection.
  ///
  /// In en, this message translates to:
  /// **'Change section'**
  String get changeSection;

  /// No description provided for @whyNamed.
  ///
  /// In en, this message translates to:
  /// **'Why {name}?'**
  String whyNamed(String name);

  /// No description provided for @addedYourself.
  ///
  /// In en, this message translates to:
  /// **'You added this section yourself.'**
  String get addedYourself;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @discardRoutine.
  ///
  /// In en, this message translates to:
  /// **'Discard this routine?'**
  String get discardRoutine;

  /// No description provided for @yourRoutine.
  ///
  /// In en, this message translates to:
  /// **'Your routine'**
  String get yourRoutine;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @nothingLeft.
  ///
  /// In en, this message translates to:
  /// **'Nothing left'**
  String get nothingLeft;

  /// No description provided for @nothingLeftDetail.
  ///
  /// In en, this message translates to:
  /// **'Add a section, or regenerate to start again from your answers.'**
  String get nothingLeftDetail;

  /// No description provided for @minutesLong.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 minute} other{{n} minutes}}'**
  String minutesLong(int n);

  /// No description provided for @minutesAsked.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 minute} other{{n} minutes}} · you said {asked}'**
  String minutesAsked(int n, int asked);

  /// No description provided for @reorderNamed.
  ///
  /// In en, this message translates to:
  /// **'Reorder {name}'**
  String reorderNamed(String name);

  /// No description provided for @changeTopics.
  ///
  /// In en, this message translates to:
  /// **'Change topics'**
  String get changeTopics;

  /// No description provided for @whyThis.
  ///
  /// In en, this message translates to:
  /// **'Why this?'**
  String get whyThis;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @noTopics.
  ///
  /// In en, this message translates to:
  /// **'No topics chosen'**
  String get noTopics;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @saveRoutine.
  ///
  /// In en, this message translates to:
  /// **'Save routine'**
  String get saveRoutine;

  /// No description provided for @shorter.
  ///
  /// In en, this message translates to:
  /// **'Shorter'**
  String get shorter;

  /// No description provided for @longer.
  ///
  /// In en, this message translates to:
  /// **'Longer'**
  String get longer;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @topics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topics;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @dnaSpoken.
  ///
  /// In en, this message translates to:
  /// **'Your Guitar DNA. {levels}'**
  String dnaSpoken(String levels);

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @historyLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading history…'**
  String get historyLoading;

  /// No description provided for @historyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'History is unavailable'**
  String get historyUnavailable;

  /// No description provided for @noSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get noSessions;

  /// No description provided for @noSessionsDetail.
  ///
  /// In en, this message translates to:
  /// **'Finish a session from the Practice tab and it will appear here.'**
  String get noSessionsDetail;

  /// No description provided for @olderSessions.
  ///
  /// In en, this message translates to:
  /// **'Show older sessions'**
  String get olderSessions;

  /// No description provided for @sectionPractice.
  ///
  /// In en, this message translates to:
  /// **'section practice'**
  String get sectionPractice;

  /// No description provided for @attemptCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 attempt} other{{n} attempts}}'**
  String attemptCount(int n);

  /// No description provided for @minutesPaused.
  ///
  /// In en, this message translates to:
  /// **'{n} min paused'**
  String minutesPaused(int n);

  /// No description provided for @sessionNote.
  ///
  /// In en, this message translates to:
  /// **'Session note'**
  String get sessionNote;

  /// No description provided for @sessionNoteAsk.
  ///
  /// In en, this message translates to:
  /// **'How did the session go?'**
  String get sessionNoteAsk;

  /// No description provided for @detailAsk.
  ///
  /// In en, this message translates to:
  /// **'What did you practise?'**
  String get detailAsk;

  /// No description provided for @observation.
  ///
  /// In en, this message translates to:
  /// **'Observation'**
  String get observation;

  /// No description provided for @observationAsk.
  ///
  /// In en, this message translates to:
  /// **'What did you notice?'**
  String get observationAsk;

  /// No description provided for @deleteObservation.
  ///
  /// In en, this message translates to:
  /// **'Delete observation?'**
  String get deleteObservation;

  /// No description provided for @deleteObservationDetail.
  ///
  /// In en, this message translates to:
  /// **'The observation is removed from review. Nothing you practised is affected.'**
  String get deleteObservationDetail;

  /// No description provided for @sessionReview.
  ///
  /// In en, this message translates to:
  /// **'Session review'**
  String get sessionReview;

  /// No description provided for @sessionMissing.
  ///
  /// In en, this message translates to:
  /// **'Session not found'**
  String get sessionMissing;

  /// No description provided for @sessionMissingDetail.
  ///
  /// In en, this message translates to:
  /// **'This session is no longer available.'**
  String get sessionMissingDetail;

  /// No description provided for @sections.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get sections;

  /// No description provided for @nextTime.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get nextTime;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @observations.
  ///
  /// In en, this message translates to:
  /// **'Observations'**
  String get observations;

  /// No description provided for @addObservation.
  ///
  /// In en, this message translates to:
  /// **'Add observation'**
  String get addObservation;

  /// No description provided for @overBy.
  ///
  /// In en, this message translates to:
  /// **'over by {time}'**
  String overBy(String time);

  /// No description provided for @sectionPracticeOnly.
  ///
  /// In en, this message translates to:
  /// **'Section practice — no exercise attempts'**
  String get sectionPracticeOnly;

  /// No description provided for @targetShort.
  ///
  /// In en, this message translates to:
  /// **'target {value}'**
  String targetShort(String value);

  /// No description provided for @addDetail.
  ///
  /// In en, this message translates to:
  /// **'Add detail'**
  String get addDetail;

  /// No description provided for @editDetail.
  ///
  /// In en, this message translates to:
  /// **'Edit detail'**
  String get editDetail;

  /// No description provided for @observe.
  ///
  /// In en, this message translates to:
  /// **'Observe'**
  String get observe;

  /// No description provided for @atTarget.
  ///
  /// In en, this message translates to:
  /// **'At target — {bpm} BPM'**
  String atTarget(int bpm);

  /// No description provided for @readyFor.
  ///
  /// In en, this message translates to:
  /// **'Ready to move to {bpm} BPM'**
  String readyFor(int bpm);

  /// No description provided for @cleanOf.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} clean at {bpm} BPM'**
  String cleanOf(int n, int total, int bpm);

  /// No description provided for @placementOnly.
  ///
  /// In en, this message translates to:
  /// **'this placement only'**
  String get placementOnly;

  /// No description provided for @addSessionNote.
  ///
  /// In en, this message translates to:
  /// **'Add a note about this session'**
  String get addSessionNote;

  /// No description provided for @discardSession.
  ///
  /// In en, this message translates to:
  /// **'Discard this session?'**
  String get discardSession;

  /// No description provided for @discardSessionDetail.
  ///
  /// In en, this message translates to:
  /// **'The practice in it will not appear in History. This can\'t be undone.'**
  String get discardSessionDetail;

  /// No description provided for @interrupted.
  ///
  /// In en, this message translates to:
  /// **'Your session was interrupted'**
  String get interrupted;

  /// No description provided for @interruptedNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This session couldn\'t be saved. It is still here.'**
  String get interruptedNotSaved;

  /// No description provided for @saveAndFinish.
  ///
  /// In en, this message translates to:
  /// **'Save and finish'**
  String get saveAndFinish;

  /// No description provided for @interruptedLast.
  ///
  /// In en, this message translates to:
  /// **'Your last session was interrupted'**
  String get interruptedLast;

  /// No description provided for @interruptedUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Exercio couldn\'t read what was saved of it, so it can\'t be continued. Your history is not affected.'**
  String get interruptedUnreadable;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @ranLong.
  ///
  /// In en, this message translates to:
  /// **'This session ran long'**
  String get ranLong;

  /// No description provided for @ranLongDetail.
  ///
  /// In en, this message translates to:
  /// **'{name} was planned for {planned} and ran for {actual}.'**
  String ranLongDetail(String name, String planned, String actual);

  /// No description provided for @usePlanned.
  ///
  /// In en, this message translates to:
  /// **'Use planned time'**
  String get usePlanned;

  /// No description provided for @keepFull.
  ///
  /// In en, this message translates to:
  /// **'Keep full time'**
  String get keepFull;

  /// No description provided for @addSectionFirst.
  ///
  /// In en, this message translates to:
  /// **'Add a section before practising.'**
  String get addSectionFirst;

  /// No description provided for @endSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'End this session?'**
  String get endSessionTitle;

  /// No description provided for @endSessionDetail.
  ///
  /// In en, this message translates to:
  /// **'Everything practised so far is saved to history. The session cannot be resumed.'**
  String get endSessionDetail;

  /// No description provided for @endSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get endSession;

  /// No description provided for @sessionNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This session couldn\'t be saved.'**
  String get sessionNotSaved;

  /// No description provided for @pausedBig.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get pausedBig;

  /// No description provided for @breakNote.
  ///
  /// In en, this message translates to:
  /// **'Time for a five-minute break. Pause and rest your hands.'**
  String get breakNote;

  /// No description provided for @sectionTimeSpoken.
  ///
  /// In en, this message translates to:
  /// **'Section time {time}'**
  String sectionTimeSpoken(String time);

  /// No description provided for @overTarget.
  ///
  /// In en, this message translates to:
  /// **'+{over} over {time} target'**
  String overTarget(String over, String time);

  /// No description provided for @ofTarget.
  ///
  /// In en, this message translates to:
  /// **'{time} target'**
  String ofTarget(String time);

  /// No description provided for @focusNamed.
  ///
  /// In en, this message translates to:
  /// **'{name} focus'**
  String focusNamed(String name);

  /// No description provided for @sessionProgress.
  ///
  /// In en, this message translates to:
  /// **'Session progress'**
  String get sessionProgress;

  /// No description provided for @percentSpoken.
  ///
  /// In en, this message translates to:
  /// **'{n} percent'**
  String percentSpoken(int n);

  /// No description provided for @sectionOf.
  ///
  /// In en, this message translates to:
  /// **'Section {n} of {total}'**
  String sectionOf(int n, int total);

  /// No description provided for @nextNamed.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String nextNamed(String name);

  /// No description provided for @nothingLost.
  ///
  /// In en, this message translates to:
  /// **'Nothing was lost — your practice is still here. Try again.'**
  String get nothingLost;

  /// No description provided for @retryEnding.
  ///
  /// In en, this message translates to:
  /// **'Retry ending session'**
  String get retryEnding;

  /// No description provided for @finishingSession.
  ///
  /// In en, this message translates to:
  /// **'Finishing session…'**
  String get finishingSession;

  /// No description provided for @justPlay.
  ///
  /// In en, this message translates to:
  /// **'Just play. Use Next when you are ready to move on.'**
  String get justPlay;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exercises;

  /// No description provided for @startFocus.
  ///
  /// In en, this message translates to:
  /// **'Start Focus'**
  String get startFocus;

  /// No description provided for @selectedNamed.
  ///
  /// In en, this message translates to:
  /// **'{name}, selected'**
  String selectedNamed(String name);

  /// No description provided for @targetReached.
  ///
  /// In en, this message translates to:
  /// **'Target reached — {bpm} BPM'**
  String targetReached(int bpm);

  /// No description provided for @cleanNext.
  ///
  /// In en, this message translates to:
  /// **'{n}/{total} clean at {bpm} · next {next} BPM'**
  String cleanNext(int n, int total, int bpm, int next);

  /// No description provided for @cleanAt.
  ///
  /// In en, this message translates to:
  /// **'{n}/{total} clean at {bpm} BPM'**
  String cleanAt(int n, int total, int bpm);

  /// No description provided for @tempoDown.
  ///
  /// In en, this message translates to:
  /// **'Decrease exercise tempo'**
  String get tempoDown;

  /// No description provided for @exerciseTempo.
  ///
  /// In en, this message translates to:
  /// **'Exercise tempo'**
  String get exerciseTempo;

  /// No description provided for @bpmSpoken.
  ///
  /// In en, this message translates to:
  /// **'{bpm, plural, =1{1 beat per minute} other{{bpm} beats per minute}}'**
  String bpmSpoken(int bpm);

  /// No description provided for @tempoUp.
  ///
  /// In en, this message translates to:
  /// **'Increase exercise tempo'**
  String get tempoUp;

  /// No description provided for @targetTime.
  ///
  /// In en, this message translates to:
  /// **'target {time}'**
  String targetTime(String time);

  /// No description provided for @finishFocus.
  ///
  /// In en, this message translates to:
  /// **'Finish Focus'**
  String get finishFocus;

  /// No description provided for @howDidThatGo.
  ///
  /// In en, this message translates to:
  /// **'How did that go?'**
  String get howDidThatGo;

  /// No description provided for @clean.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get clean;

  /// No description provided for @shaky.
  ///
  /// In en, this message translates to:
  /// **'Shaky'**
  String get shaky;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// No description provided for @fatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get fatigue;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @finishing.
  ///
  /// In en, this message translates to:
  /// **'Finishing…'**
  String get finishing;

  /// No description provided for @retryEnd.
  ///
  /// In en, this message translates to:
  /// **'Retry end session'**
  String get retryEnd;

  /// No description provided for @beforeStart.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get beforeStart;

  /// No description provided for @plannedTime.
  ///
  /// In en, this message translates to:
  /// **'{time} planned'**
  String plannedTime(String time);

  /// No description provided for @advanceAuto.
  ///
  /// In en, this message translates to:
  /// **'Sections advance automatically'**
  String get advanceAuto;

  /// No description provided for @advanceManual.
  ///
  /// In en, this message translates to:
  /// **'You advance sections yourself'**
  String get advanceManual;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start session'**
  String get startSession;

  /// No description provided for @exerciseCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 exercise} other{{n} exercises}}'**
  String exerciseCount(int n);

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get sessionComplete;

  /// No description provided for @practised.
  ///
  /// In en, this message translates to:
  /// **'Practised'**
  String get practised;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @visitedOf.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total}'**
  String visitedOf(int n, int total);

  /// No description provided for @exerciseAttempts.
  ///
  /// In en, this message translates to:
  /// **'Exercise attempts'**
  String get exerciseAttempts;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @cleanCount.
  ///
  /// In en, this message translates to:
  /// **'{n} clean'**
  String cleanCount(int n);

  /// No description provided for @tempoHistory.
  ///
  /// In en, this message translates to:
  /// **'Tempo history'**
  String get tempoHistory;

  /// No description provided for @noTempo.
  ///
  /// In en, this message translates to:
  /// **'No tempo recorded yet'**
  String get noTempo;

  /// No description provided for @tempoRange.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 attempt} other{{n} attempts}}, {from} to {to} BPM'**
  String tempoRange(int n, int from, int to);

  /// No description provided for @metronome.
  ///
  /// In en, this message translates to:
  /// **'Metronome'**
  String get metronome;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get starting;

  /// No description provided for @couldntStart.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start'**
  String get couldntStart;

  /// No description provided for @metronomeTempo.
  ///
  /// In en, this message translates to:
  /// **'Metronome tempo'**
  String get metronomeTempo;

  /// No description provided for @lockedFocus.
  ///
  /// In en, this message translates to:
  /// **'Locked during focus'**
  String get lockedFocus;

  /// No description provided for @metronomeDown.
  ///
  /// In en, this message translates to:
  /// **'Decrease metronome tempo'**
  String get metronomeDown;

  /// No description provided for @metronomeUp.
  ///
  /// In en, this message translates to:
  /// **'Increase metronome tempo'**
  String get metronomeUp;

  /// No description provided for @useBpm.
  ///
  /// In en, this message translates to:
  /// **'Use {bpm} BPM'**
  String useBpm(int bpm);

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languagePhone.
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get languagePhone;

  /// No description provided for @languageNote.
  ///
  /// In en, this message translates to:
  /// **'Does something read wrong? Tell us with \"Report a bug\" below.'**
  String get languageNote;

  /// No description provided for @typeWord.
  ///
  /// In en, this message translates to:
  /// **'Type {word}'**
  String typeWord(String word);

  /// No description provided for @typeWordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String typeWordConfirm(String word);

  /// No description provided for @deleteWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteWord;

  /// No description provided for @updateToOpen.
  ///
  /// In en, this message translates to:
  /// **'Update the app to open it.'**
  String get updateToOpen;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'{n}h'**
  String hours(int n);

  /// No description provided for @hoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String hoursMinutes(int h, int m);

  /// No description provided for @spokenHours.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hour} other{{n} hours}}'**
  String spokenHours(int n);

  /// No description provided for @spokenMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 minute} other{{n} minutes}}'**
  String spokenMinutes(int n);

  /// No description provided for @spokenSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 second} other{{n} seconds}}'**
  String spokenSeconds(int n);

  /// No description provided for @buildUp.
  ///
  /// In en, this message translates to:
  /// **'Build up to this. Add about 10 minutes a day.'**
  String get buildUp;

  /// No description provided for @dayOff.
  ///
  /// In en, this message translates to:
  /// **'Keep one day a week off.'**
  String get dayOff;

  /// No description provided for @listComma.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get listComma;

  /// No description provided for @pathBalanced.
  ///
  /// In en, this message translates to:
  /// **'A balanced practice path.'**
  String get pathBalanced;

  /// No description provided for @pathSummary.
  ///
  /// In en, this message translates to:
  /// **'This path focuses on: {names}.'**
  String pathSummary(String names);

  /// No description provided for @todayAt.
  ///
  /// In en, this message translates to:
  /// **'today at {time}'**
  String todayAt(String time);

  /// No description provided for @yesterdayAt.
  ///
  /// In en, this message translates to:
  /// **'yesterday at {time}'**
  String yesterdayAt(String time);

  /// No description provided for @dayAt.
  ///
  /// In en, this message translates to:
  /// **'{day} at {time}'**
  String dayAt(String day, String time);

  /// No description provided for @startsAt.
  ///
  /// In en, this message translates to:
  /// **'Starts at {bpm} BPM'**
  String startsAt(int bpm);

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @attempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get attempts;

  /// No description provided for @playing.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get playing;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @focus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focus;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'de',
        'en',
        'es',
        'fa',
        'fr',
        'hi',
        'id',
        'it',
        'ja',
        'ko',
        'pt',
        'ru',
        'tr',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
