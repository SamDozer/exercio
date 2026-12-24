// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get failTitle => 'Exercio आपका अभ्यास डेटा नहीं खोल सका';

  @override
  String get failRetry => 'फिर कोशिश करें';

  @override
  String get failSaveCopy => 'मेरे डेटा की कॉपी सहेजें';

  @override
  String get reportBug => 'गड़बड़ी की सूचना दें';

  @override
  String get failCopied => 'आपके डेटा की एक कॉपी सहेज ली गई।';

  @override
  String get failAction => 'यह नहीं हो पाया। कुछ नहीं बदला।';

  @override
  String get browserFailed => 'ब्राउज़र नहीं खुला।';

  @override
  String get failCopyNote =>
      'इम्पोर्ट इस कॉपी को नहीं पढ़ सकता। यह आपका डेटा सुरक्षित रखती है ताकि उसे हाथ से वापस लाया जा सके। इसे गड़बड़ी की सूचना के साथ न जोड़ें: सूचनाएँ सार्वजनिक होती हैं और कॉपी में आपके नोट्स हैं।';

  @override
  String get failNothingDeleted => 'कुछ भी मिटाया नहीं गया है।';

  @override
  String get failDontUninstall =>
      'कृपया ऐप न हटाएँ। ऐसा करने से डेटा मिट जाएगा।';

  @override
  String get systemFailed => 'कुछ गड़बड़ हुई। कुछ नहीं बदला।';

  @override
  String get exported => 'आपका डेटा एक्सपोर्ट हो गया।';

  @override
  String get imported => 'आपका डेटा इम्पोर्ट हो गया।';

  @override
  String get importTitle => 'सब कुछ बदल दें?';

  @override
  String get importMessage =>
      'इस फ़ोन की रूटीन, इतिहास और सेटिंग्स की जगह बैकअप आ जाएगा। इसे वापस नहीं लिया जा सकता।';

  @override
  String get importConfirm => 'बदलें';

  @override
  String get wipeTitle => 'सब कुछ मिटा दें?';

  @override
  String get wipeMessage =>
      'इससे इस फ़ोन की हर रूटीन, अभ्यास, सत्र और सेटिंग मिट जाएगी। इसे वापस नहीं लिया जा सकता। बाद में ज़रूरत हो सकती है तो पहले डेटा एक्सपोर्ट करें।';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get areYouSure => 'क्या आप पक्का चाहते हैं?';

  @override
  String get deleteEverything => 'सब कुछ मिटाएँ';

  @override
  String get wiped => 'सब कुछ मिटा दिया गया।';

  @override
  String get about => 'ऐप के बारे में';

  @override
  String get whatsNew => 'नया क्या है';

  @override
  String get enjoying => 'ऐप पसंद आ रहा है?';

  @override
  String get exportData => 'डेटा एक्सपोर्ट करें';

  @override
  String get importData => 'डेटा इम्पोर्ट करें';

  @override
  String versionLabel(String version) {
    return 'संस्करण $version';
  }

  @override
  String get aboutText =>
      'गिटार का अभ्यास, बिना इंटरनेट के। मुफ़्त और ओपन सोर्स, न खाता, न विज्ञापन।';

  @override
  String get sourceCode => 'सोर्स कोड';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get licences => 'ओपन सोर्स लाइसेंस';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get settingsLoading => 'सेटिंग्स लोड हो रही हैं…';

  @override
  String get theme => 'थीम';

  @override
  String get practiceFields => 'अभ्यास की जानकारी';

  @override
  String get metronomeSound => 'मेट्रोनोम की आवाज़';

  @override
  String get practice => 'अभ्यास';

  @override
  String get system => 'सिस्टम';

  @override
  String get tempo => 'टेम्पो';

  @override
  String get targetBpm => 'लक्ष्य BPM';

  @override
  String get currentBpm => 'मौजूदा BPM';

  @override
  String get progressGraph => 'प्रगति ग्राफ़';

  @override
  String get streak => 'लगातार साफ़';

  @override
  String get exerciseInfo => 'अभ्यास का विवरण';

  @override
  String get techniquesTrained => 'सीखी जा रही तकनीकें';

  @override
  String get afterPractice => 'अभ्यास के बाद';

  @override
  String get fatigueRating => 'थकान का अंक';

  @override
  String get qualityScore => 'गुणवत्ता का अंक';

  @override
  String get outcomeRating => 'साफ़ / डगमग / नहीं हुआ';

  @override
  String get outcomeNote =>
      'टेम्पो साफ़ / डगमग / नहीं हुआ के आकलन से बढ़ता है। इसे बंद करने पर कोशिशों का आकलन नहीं होगा और टेम्पो नहीं बढ़ेगा।';

  @override
  String get hidingNote =>
      'किसी जानकारी को छिपाने से पहले दर्ज की हुई चीज़ें नहीं मिटतीं।';

  @override
  String get preview => 'सुनें';

  @override
  String get packNote => 'मेट्रोनोम अगली बार शुरू होने पर लागू होगा।';

  @override
  String get sectionCompletion => 'भाग पूरा होने पर';

  @override
  String get manual => 'खुद';

  @override
  String get manualDetail =>
      'संकेत बजता है, समय चलता रहता है और आप अगला दबाते हैं।';

  @override
  String get autoAdvance => 'अपने आप आगे';

  @override
  String get autoAdvanceDetail =>
      'लक्ष्य पर आगे बढ़ता है, पर चल रही कोशिश को कभी नहीं रोकता।';

  @override
  String get on => 'चालू';

  @override
  String get needsPermission => 'अनुमति चाहिए';

  @override
  String get notAvailable => 'इस डिवाइस पर उपलब्ध नहीं';

  @override
  String get backgroundCues => 'बैकग्राउंड में संकेत';

  @override
  String get backgroundCuesOn =>
      'भाग और फ़ोकस के लक्ष्य की आवाज़ स्क्रीन लॉक होने पर भी बजती है।';

  @override
  String get backgroundCuesOff =>
      'सटीक अलार्म की अनुमति दें, ताकि भाग और फ़ोकस के लक्ष्य की आवाज़ स्क्रीन लॉक होने पर भी बजे। इसके बिना, मेट्रोनोम बंद हो तो लॉक स्क्रीन पर आवाज़ नहीं भी आ सकती। अभ्यास दोनों तरह से चलता है।';

  @override
  String get backgroundCuesEnable => 'बैकग्राउंड में संकेत चालू करें';

  @override
  String get suggestBreaks => 'आराम का सुझाव';

  @override
  String get suggestBreaksDetail =>
      'बिना आराम के 45 मिनट बाद एक शांत पंक्ति, या 25 मिनट बाद अगर आपने Guitar DNA को अपने हाथों के बारे में बताया है। यह समय कभी नहीं रोकती।';

  @override
  String get keepAwake => 'अभ्यास के दौरान स्क्रीन चालू रखें';

  @override
  String get keepAwakeDetail =>
      'सिर्फ़ सत्र चलने के दौरान। समय और आवाज़ पर कोई असर नहीं।';

  @override
  String get newRoutine => 'नई रूटीन';

  @override
  String get buildRoutine => 'मेरी रूटीन बनाएँ';

  @override
  String get buildRoutineDetail => 'कुछ सवाल, फिर आपके जवाबों से बनी रूटीन।';

  @override
  String get createManually => 'खुद बनाएँ';

  @override
  String get createManuallyDetail => 'खाली रूटीन से शुरू करें।';

  @override
  String get routineName => 'रूटीन का नाम';

  @override
  String get create => 'बनाएँ';

  @override
  String get renameRoutine => 'रूटीन का नाम बदलें';

  @override
  String get deleteRoutineTitle => 'रूटीन मिटाएँ?';

  @override
  String deleteRoutineMessage(String name) {
    return '\"$name\" आपकी रूटीन से हट जाएगी।';
  }

  @override
  String get routines => 'रूटीन सूची';

  @override
  String get somethingWrong => 'कुछ गड़बड़ हुई';

  @override
  String get noRoutines => 'अभी कोई रूटीन नहीं';

  @override
  String get noRoutinesDetail => 'अभ्यास का समय बाँटने के लिए एक रूटीन बनाएँ।';

  @override
  String get addRoutine => 'रूटीन';

  @override
  String get needHelp => 'रूटीन बनाने में मदद चाहिए?';

  @override
  String get needHelpDetail =>
      'कुछ सवालों के जवाब दें और वैसी रूटीन पाएँ जो आप सच में बजाना चाहते हैं।';

  @override
  String get noSections => 'अभी कोई भाग नहीं';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n भाग',
      one: '$n भाग',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'अभ्यास शुरू करें';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get discard => 'छोड़ दें';

  @override
  String get keepEditing => 'बदलाव जारी रखें';

  @override
  String get discardTyped => 'लिखा हुआ छोड़ दें?';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get addSection => 'भाग जोड़ें';

  @override
  String placementAddTo(String name) {
    return '\"$name\" में जोड़ें';
  }

  @override
  String get placementAddToDetail => 'आपका मौजूदा भाग बना रहेगा';

  @override
  String placementBoth(String section, String exercise) {
    return 'भाग: $section, अभ्यास: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'एक और \"$name\" भाग बनाएँ';
  }

  @override
  String get placementBothDetail => 'श्रेणी ही भाग रहेगी';

  @override
  String placementTopic(String name) {
    return '\"$name\" को भाग बनाएँ';
  }

  @override
  String get placementTopicDetail => 'विषय खुद भाग बन जाएगा';

  @override
  String get howLong => 'कितना समय?';

  @override
  String get minutes => 'मिनट';

  @override
  String get add => 'जोड़ें';

  @override
  String get renameSection => 'भाग का नाम बदलें';

  @override
  String get sectionName => 'भाग का नाम';

  @override
  String get sectionLength => 'भाग की अवधि';

  @override
  String get deleteSectionTitle => 'भाग मिटाएँ?';

  @override
  String deleteSectionMessage(String name) {
    return '\"$name\" और उसके अभ्यास इस रूटीन से हट जाएँगे।';
  }

  @override
  String removedName(String name) {
    return '$name हटाया गया';
  }

  @override
  String get undo => 'वापस लाएँ';

  @override
  String get addExercise => 'अभ्यास जोड़ें';

  @override
  String get routineMissing => 'रूटीन नहीं मिली';

  @override
  String get routineMissingDetail =>
      'शायद इसे किसी और स्क्रीन से मिटा दिया गया।';

  @override
  String get noSectionsDetail => 'इस रूटीन को आकार देने के लिए एक भाग जोड़ें।';

  @override
  String get addSectionShort => 'भाग';

  @override
  String totalTime(String time) {
    return 'कुल $time';
  }

  @override
  String get changeLength => 'अवधि बदलें';

  @override
  String get noExercises =>
      'कोई अभ्यास नहीं, यह भाग सिर्फ़ अपने समय से चलता है।';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'बढ़त';

  @override
  String get slotHelp =>
      'यहाँ की सेटिंग्स सिर्फ़ इसी जगह के लिए हैं। अभ्यास का अपना मान रखने के लिए खाना खाली छोड़ें।';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'तय नहीं';

  @override
  String defaultValue(String value) {
    return 'डिफ़ॉल्ट: $value';
  }

  @override
  String get focusMinutes => 'फ़ोकस का लक्ष्य (मिनट)';

  @override
  String get optional => 'वैकल्पिक';

  @override
  String get tuning => 'ट्यूनिंग';

  @override
  String get tempoProgression => 'टेम्पो की बढ़त';

  @override
  String get tempoProgressionDetail => 'बार-बार साफ़ कोशिशों से टेम्पो बढ़ाएँ';

  @override
  String get startBpm => 'शुरुआती BPM';

  @override
  String get increaseBy => 'इतना बढ़ाएँ';

  @override
  String get afterClean => 'इतनी साफ़ कोशिशों के बाद';

  @override
  String get save => 'सहेजें';

  @override
  String get yourExercises => 'आपके अभ्यास';

  @override
  String get recentExercises => 'हाल के अभ्यास';

  @override
  String recentIn(String name) {
    return '$name में हाल के';
  }

  @override
  String get allCategories => 'सभी श्रेणियाँ';

  @override
  String get searchHint => 'खोजें या कुछ भी लिखें…';

  @override
  String createNamed(String name) {
    return '\"$name\" बनाएँ';
  }

  @override
  String useAsSection(String name) {
    return '$name को भाग बनाएँ';
  }

  @override
  String get nothingMatches => 'कुछ नहीं मिला। अपना बनाने के लिए नाम लिखें।';

  @override
  String recommendedFor(String name) {
    return '$name के लिए सुझाव';
  }

  @override
  String get recommended => 'सुझाव';

  @override
  String get fromOther => 'आपके दूसरे अभ्यास से';

  @override
  String get showLess => 'कम दिखाएँ';

  @override
  String showAll(int n) {
    return 'सभी $n दिखाएँ';
  }

  @override
  String get back => 'वापस';

  @override
  String questionOf(int n, int total) {
    return 'सवाल $n / $total';
  }

  @override
  String get seeDna => 'मेरा Guitar DNA देखें';

  @override
  String get q1 =>
      'तीन साल बाद आप अपने बजाने के बारे में लोगों से क्या सुनना चाहेंगे?';

  @override
  String get q1Detail => 'वही चुनें जिससे गिटार उठाने का मन करे।';

  @override
  String get q2 => 'आप कौन सा गिटार बजाते हैं?';

  @override
  String get q2Detail =>
      'जो आपके गिटार या हाथ से नहीं हो सकता, वह छोड़ दिया जाता है। इसे छोड़ सकते हैं।';

  @override
  String get q2With => 'आप किससे बजाते हैं?';

  @override
  String get q7 => 'आप अभी क्या साफ़ बजा लेते हैं?';

  @override
  String get q7Detail =>
      'जो भी सही हो उस पर निशान लगाएँ। इससे शुरुआती टेम्पो तय होता है। इसे छोड़ सकते हैं।';

  @override
  String get noneYet => 'अभी इनमें से कुछ नहीं';

  @override
  String get q3 => 'किन गिटारवादकों को सुनकर अभ्यास का मन करता है?';

  @override
  String q3Detail(int n) {
    return 'ज़्यादा से ज़्यादा $n। सूची में नहीं? कोई भी नाम लिखें। इसे छोड़ भी सकते हैं।';
  }

  @override
  String get searchName => 'नाम खोजें या लिखें';

  @override
  String addNamed(String name) {
    return '\"$name\" जोड़ें';
  }

  @override
  String get chosen => 'चुने हुए';

  @override
  String noneBuiltIn(String name) {
    return 'सूची में इस नाम का कोई नहीं है। \"$name\" जोड़ें और बताएँ कि वे आपको क्यों प्रेरित करते हैं।';
  }

  @override
  String get q4 => 'उनमें आपको क्या पसंद है?';

  @override
  String get q4Skipped =>
      'आपने गिटारवादक नहीं चुने, इसलिए यहाँ कुछ बताना नहीं है। आगे बढ़ें।';

  @override
  String get q4Detail =>
      'यह नाम से ज़्यादा मायने रखता है। जो भी सही लगे चुनें।';

  @override
  String get q4None => 'कम से कम एक चुनें, नहीं तो आपकी रूटीन नहीं बदलेगी।';

  @override
  String get q5 => 'सच में कितना लंबा सत्र हो पाता है?';

  @override
  String get q5Detail =>
      'बड़े इरादे से सच्चाई बेहतर है। पूरी की गई रूटीन, अधूरी छोड़ी गई से ज़्यादा काम की है।';

  @override
  String minutesShort(int n) {
    return '$n मि';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n घंटे',
      one: '$n घंटा',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'हफ़्ते में दिन';

  @override
  String get q6 => 'आप अभी कहाँ हैं?';

  @override
  String get q6Detail => 'यह स्तर नहीं है। बस अभी कैसा लगता है।';

  @override
  String get q8 => 'अपने बजाने में आपको सबसे ज़्यादा क्या खटकता है?';

  @override
  String get q8Detail => 'एक जवाब। इसका असर बड़ा है।';

  @override
  String get q9 => 'संगीत की कौन सी दुनिया आपको खींचती है?';

  @override
  String get q9Detail =>
      'जितने चाहें चुनें, या कोई नहीं। ये पसंद हैं, ठप्पे नहीं: यहाँ कुछ भी तय नहीं करता कि आप \"क्या हैं\"।';

  @override
  String get q10 => 'अगर रातोंरात एक चीज़ ठीक हो सके, तो वह क्या होगी?';

  @override
  String get q10Detail => 'पूरी सूची का सबसे असरदार जवाब।';

  @override
  String get feelNotes => 'आप अभी सुरों की जगह ढूँढ रहे हैं।';

  @override
  String get feelShapes => 'आकृतियाँ आती हैं, पर वे अभी संगीत से नहीं जुड़तीं।';

  @override
  String get feelHands => 'हाथ चलते हैं। वाक्य अभी गाते नहीं।';

  @override
  String get feelRepeat => 'हर सोलो पिछले जैसा ही निकलता है।';

  @override
  String get feelStuck => 'आप अभ्यास करते हैं, पर कुछ आगे बढ़ता नहीं लगता।';

  @override
  String get yourDna => 'आपका Guitar DNA';

  @override
  String get fineTuneOptional => 'बारीक बदलाव (वैकल्पिक)';

  @override
  String get changeMyAnswers => 'मेरे जवाब बदलें';

  @override
  String answerGuitar(String value) {
    return 'गिटार: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'किससे बजाते हैं: $value';
  }

  @override
  String answerWay(String value) {
    return 'आपका अभ्यास का तरीका: $value';
  }

  @override
  String answerProblem(String value) {
    return 'क्या गड़बड़ होती है: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'आगे क्या है: $value';
  }

  @override
  String answerSong(String name) {
    return 'गाना: $name';
  }

  @override
  String get answerBreak => 'हाथ: अंतराल के बाद वापसी';

  @override
  String get answerStretches => 'हाथ: चौड़े फैलाव नहीं';

  @override
  String get yourPath => 'आपके अभ्यास की राह';

  @override
  String shapedBy(String names) {
    return 'प्रेरणा: $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '$minutes मिनट',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'हफ़्ते में $days दिन',
      one: 'हफ़्ते में $days दिन',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'बदलाव छोड़ दें?';

  @override
  String get fineTune => 'बारीक बदलाव';

  @override
  String get wayQuestion => 'आप कैसे अभ्यास करना चाहते हैं?';

  @override
  String get wayDetail =>
      'इस पेज पर सब वैकल्पिक है। यह नई रूटीन बदलता है, सहेजी हुई नहीं।';

  @override
  String get wayMix => 'मेरे लिए मिला-जुला रखें';

  @override
  String get problemQuestion => 'आम तौर पर क्या गड़बड़ होती है?';

  @override
  String get comingUpQuestion => 'आगे कुछ होने वाला है?';

  @override
  String get songQuestion => 'आप कौन सा गाना सीख रहे हैं?';

  @override
  String get songName => 'गाने का नाम';

  @override
  String get handsQuestion => 'आपके हाथ कैसे हैं?';

  @override
  String get handsBreak => 'मैं अंतराल के बाद लौट रहा/रही हूँ';

  @override
  String get handsStretches => 'चौड़े फैलाव से मुझे दिक्कत होती है';

  @override
  String get handsPain =>
      'बजाने में दर्द हो तो रुकें और डॉक्टर या शिक्षक से पूछें।';

  @override
  String get resetDnaTitle => 'Guitar DNA रीसेट करें?';

  @override
  String get resetDnaMessage =>
      'आपके जवाब भुला दिए जाएँगे। सहेजी हुई रूटीन और पूरा इतिहास जैसा है वैसा ही रहेगा।';

  @override
  String get reset => 'रीसेट करें';

  @override
  String get dnaUnanswered => 'आपने Guitar DNA के सवालों के जवाब नहीं दिए हैं।';

  @override
  String get dnaOptional => 'वैकल्पिक। ऐप इसके बिना भी ठीक वैसे ही चलता है।';

  @override
  String get answerQuestions => 'सवालों के जवाब दें';

  @override
  String get viewDna => 'मेरा DNA देखें';

  @override
  String get changeAnswers => 'मेरे जवाब बदलें';

  @override
  String get anotherRoutine => 'एक और रूटीन बनाएँ';

  @override
  String get name => 'नाम';

  @override
  String get nameRequired => 'रूटीन को नाम दें';

  @override
  String get changeSection => 'भाग बदलें';

  @override
  String whyNamed(String name) {
    return '$name क्यों?';
  }

  @override
  String get addedYourself => 'यह भाग आपने खुद जोड़ा है।';

  @override
  String get close => 'बंद करें';

  @override
  String get discardRoutine => 'यह रूटीन छोड़ दें?';

  @override
  String get yourRoutine => 'आपकी रूटीन';

  @override
  String get regenerate => 'फिर से बनाएँ';

  @override
  String get nothingLeft => 'कुछ नहीं बचा';

  @override
  String get nothingLeftDetail => 'एक भाग जोड़ें, या अपने जवाबों से फिर बनाएँ।';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मिनट',
      one: '$n मिनट',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मिनट',
      one: '$n मिनट',
    );
    return '$_temp0 · आपने $asked कहा था';
  }

  @override
  String reorderNamed(String name) {
    return '$name का क्रम बदलें';
  }

  @override
  String get changeTopics => 'विषय बदलें';

  @override
  String get whyThis => 'यह क्यों?';

  @override
  String get remove => 'हटाएँ';

  @override
  String get noTopics => 'कोई विषय नहीं चुना';

  @override
  String get saving => 'सहेज रहे हैं…';

  @override
  String get saveRoutine => 'रूटीन सहेजें';

  @override
  String get shorter => 'छोटा';

  @override
  String get longer => 'लंबा';

  @override
  String get set => 'लागू करें';

  @override
  String get topics => 'विषय';

  @override
  String get done => 'हो गया';

  @override
  String dnaSpoken(String levels) {
    return 'आपका Guitar DNA। $levels';
  }

  @override
  String get history => 'इतिहास';

  @override
  String get historyLoading => 'इतिहास लोड हो रहा है…';

  @override
  String get historyUnavailable => 'इतिहास उपलब्ध नहीं है';

  @override
  String get noSessions => 'अभी कोई सत्र नहीं';

  @override
  String get noSessionsDetail =>
      'अभ्यास टैब से एक सत्र पूरा करें, वह यहाँ दिखेगा।';

  @override
  String get olderSessions => 'पुराने सत्र दिखाएँ';

  @override
  String get sectionPractice => 'भाग का अभ्यास';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कोशिशें',
      one: '$n कोशिश',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n मि रुका रहा';
  }

  @override
  String get sessionNote => 'सत्र का नोट';

  @override
  String get sessionNoteAsk => 'सत्र कैसा रहा?';

  @override
  String get detailAsk => 'आपने क्या अभ्यास किया?';

  @override
  String get observation => 'अवलोकन';

  @override
  String get observationAsk => 'आपने क्या देखा?';

  @override
  String get deleteObservation => 'अवलोकन मिटाएँ?';

  @override
  String get deleteObservationDetail =>
      'अवलोकन समीक्षा से हट जाएगा। आपके अभ्यास पर कोई असर नहीं होगा।';

  @override
  String get sessionReview => 'सत्र की समीक्षा';

  @override
  String get sessionMissing => 'सत्र नहीं मिला';

  @override
  String get sessionMissingDetail => 'यह सत्र अब उपलब्ध नहीं है।';

  @override
  String get sections => 'भाग सूची';

  @override
  String get nextTime => 'अगली बार';

  @override
  String get notes => 'नोट्स';

  @override
  String get observations => 'अवलोकन सूची';

  @override
  String get addObservation => 'अवलोकन जोड़ें';

  @override
  String overBy(String time) {
    return '$time ज़्यादा';
  }

  @override
  String get sectionPracticeOnly => 'भाग का अभ्यास, कोई कोशिश नहीं';

  @override
  String targetShort(String value) {
    return 'लक्ष्य $value';
  }

  @override
  String get addDetail => 'विवरण जोड़ें';

  @override
  String get editDetail => 'विवरण बदलें';

  @override
  String get observe => 'दर्ज करें';

  @override
  String atTarget(int bpm) {
    return 'लक्ष्य पर: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return '$bpm BPM पर जाने के लिए तैयार';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$bpm BPM पर $total में से $n साफ़';
  }

  @override
  String get placementOnly => 'सिर्फ़ इस जगह';

  @override
  String get addSessionNote => 'इस सत्र के बारे में नोट लिखें';

  @override
  String get discardSession => 'यह सत्र छोड़ दें?';

  @override
  String get discardSessionDetail =>
      'इसका अभ्यास इतिहास में नहीं दिखेगा। इसे वापस नहीं लिया जा सकता।';

  @override
  String get interrupted => 'आपका सत्र बीच में रुक गया';

  @override
  String get interruptedNotSaved =>
      'यह सत्र सहेजा नहीं जा सका। यह अभी भी यहीं है।';

  @override
  String get saveAndFinish => 'सहेजें और खत्म करें';

  @override
  String get interruptedLast => 'आपका पिछला सत्र बीच में रुक गया';

  @override
  String get interruptedUnreadable =>
      'Exercio उसका सहेजा हिस्सा नहीं पढ़ सका, इसलिए उसे जारी नहीं रखा जा सकता। आपके इतिहास पर असर नहीं पड़ा।';

  @override
  String get ok => 'ठीक है';

  @override
  String get ranLong => 'यह सत्र लंबा चला';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name के लिए $planned तय था और यह $actual चला।';
  }

  @override
  String get usePlanned => 'तय समय रखें';

  @override
  String get keepFull => 'पूरा समय रखें';

  @override
  String get addSectionFirst => 'अभ्यास से पहले एक भाग जोड़ें।';

  @override
  String get endSessionTitle => 'यह सत्र खत्म करें?';

  @override
  String get endSessionDetail =>
      'अब तक का सारा अभ्यास इतिहास में सहेजा जाएगा। सत्र दोबारा शुरू नहीं किया जा सकता।';

  @override
  String get endSession => 'सत्र खत्म करें';

  @override
  String get sessionNotSaved => 'यह सत्र सहेजा नहीं जा सका।';

  @override
  String get pausedBig => 'रुका हुआ';

  @override
  String get breakNote =>
      'पाँच मिनट के आराम का समय। रोकें और हाथों को आराम दें।';

  @override
  String sectionTimeSpoken(String time) {
    return 'भाग का समय $time';
  }

  @override
  String overTarget(String over, String time) {
    return '$time के लक्ष्य से $over ज़्यादा';
  }

  @override
  String ofTarget(String time) {
    return 'लक्ष्य $time';
  }

  @override
  String focusNamed(String name) {
    return 'फ़ोकस: $name';
  }

  @override
  String get sessionProgress => 'सत्र की प्रगति';

  @override
  String percentSpoken(int n) {
    return '$n प्रतिशत';
  }

  @override
  String sectionOf(int n, int total) {
    return 'भाग $n / $total';
  }

  @override
  String nextNamed(String name) {
    return 'अगला: $name';
  }

  @override
  String get nothingLost =>
      'कुछ नहीं खोया, आपका अभ्यास अभी भी यहीं है। फिर कोशिश करें।';

  @override
  String get retryEnding => 'फिर से खत्म करने की कोशिश करें';

  @override
  String get finishingSession => 'सत्र खत्म हो रहा है…';

  @override
  String get justPlay => 'बस बजाइए। आगे बढ़ना हो तो अगला दबाएँ।';

  @override
  String get exercises => 'अभ्यास सूची';

  @override
  String get startFocus => 'फ़ोकस शुरू करें';

  @override
  String selectedNamed(String name) {
    return '$name, चुना हुआ';
  }

  @override
  String targetReached(int bpm) {
    return 'लक्ष्य पूरा: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$bpm पर $n/$total साफ़ · अगला $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$bpm BPM पर $n/$total साफ़';
  }

  @override
  String get tempoDown => 'अभ्यास का टेम्पो घटाएँ';

  @override
  String get exerciseTempo => 'अभ्यास का टेम्पो';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm बीट प्रति मिनट',
      one: '$bpm बीट प्रति मिनट',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'अभ्यास का टेम्पो बढ़ाएँ';

  @override
  String targetTime(String time) {
    return 'लक्ष्य $time';
  }

  @override
  String get finishFocus => 'फ़ोकस खत्म करें';

  @override
  String get howDidThatGo => 'कैसा रहा?';

  @override
  String get clean => 'साफ़';

  @override
  String get shaky => 'डगमग';

  @override
  String get failed => 'नहीं हुआ';

  @override
  String get skip => 'छोड़ें';

  @override
  String get quality => 'गुणवत्ता';

  @override
  String get fatigue => 'थकान';

  @override
  String get previous => 'पिछला';

  @override
  String get resume => 'फिर शुरू करें';

  @override
  String get pause => 'रोकें';

  @override
  String get next => 'अगला';

  @override
  String get finishing => 'खत्म हो रहा है…';

  @override
  String get retryEnd => 'फिर से खत्म करने की कोशिश करें';

  @override
  String get beforeStart => 'शुरू करने से पहले';

  @override
  String plannedTime(String time) {
    return 'तय समय $time';
  }

  @override
  String get advanceAuto => 'भाग अपने आप आगे बढ़ते हैं';

  @override
  String get advanceManual => 'भाग आप खुद आगे बढ़ाते हैं';

  @override
  String get startSession => 'सत्र शुरू करें';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n अभ्यास',
      one: '$n अभ्यास',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'सत्र पूरा हुआ';

  @override
  String get practised => 'अभ्यास किया';

  @override
  String get paused => 'रुका समय';

  @override
  String visitedOf(int n, int total) {
    return '$total में से $n';
  }

  @override
  String get exerciseAttempts => 'अभ्यास की कोशिशें';

  @override
  String get current => 'मौजूदा';

  @override
  String get target => 'लक्ष्य';

  @override
  String get difficulty => 'कठिनाई';

  @override
  String cleanCount(int n) {
    return '$n साफ़';
  }

  @override
  String get tempoHistory => 'टेम्पो का इतिहास';

  @override
  String get noTempo => 'अभी कोई टेम्पो दर्ज नहीं';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कोशिशें',
      one: '$n कोशिश',
    );
    return '$_temp0, $from से $to BPM';
  }

  @override
  String get metronome => 'मेट्रोनोम';

  @override
  String get starting => 'शुरू हो रहा है…';

  @override
  String get couldntStart => 'शुरू नहीं हो सका';

  @override
  String get metronomeTempo => 'मेट्रोनोम का टेम्पो';

  @override
  String get lockedFocus => 'फ़ोकस के दौरान लॉक';

  @override
  String get metronomeDown => 'मेट्रोनोम का टेम्पो घटाएँ';

  @override
  String get metronomeUp => 'मेट्रोनोम का टेम्पो बढ़ाएँ';

  @override
  String useBpm(int bpm) {
    return '$bpm BPM रखें';
  }

  @override
  String get off => 'बंद';

  @override
  String get language => 'भाषा';

  @override
  String get languagePhone => 'फ़ोन जैसी';

  @override
  String get languageNote =>
      'कुछ गलत लिखा है? नीचे \"गड़बड़ी की सूचना दें\" से हमें बताएँ।';

  @override
  String typeWord(String word) {
    return '$word लिखें';
  }

  @override
  String typeWordConfirm(String word) {
    return 'पुष्टि के लिए $word लिखें';
  }

  @override
  String get deleteWord => 'मिटाएँ';

  @override
  String get updateToOpen => 'इसे खोलने के लिए ऐप अपडेट करें।';

  @override
  String hours(int n) {
    return '$n घं';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h घं $m मि';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n घंटे',
      one: '$n घंटा',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मिनट',
      one: '$n मिनट',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेकंड',
      one: '$n सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => 'धीरे-धीरे यहाँ तक पहुँचें। रोज़ लगभग 10 मिनट बढ़ाएँ।';

  @override
  String get dayOff => 'हफ़्ते में एक दिन छुट्टी रखें।';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'अभ्यास की एक संतुलित राह।';

  @override
  String pathSummary(String names) {
    return 'इस राह का ज़ोर: $names।';
  }

  @override
  String todayAt(String time) {
    return 'आज $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'कल $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String startsAt(int bpm) {
    return '$bpm BPM से शुरुआत';
  }

  @override
  String get sessions => 'सत्र';

  @override
  String get attempts => 'कोशिशें';

  @override
  String get playing => 'बज रहा है';

  @override
  String get stop => 'बंद करें';

  @override
  String get focus => 'फ़ोकस';
}
