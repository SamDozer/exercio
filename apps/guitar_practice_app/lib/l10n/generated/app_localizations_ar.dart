// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get failTitle => '‏Exercio ماقدرش يفتح بيانات تمرينك';

  @override
  String get failRetry => 'حاول تاني';

  @override
  String get failSaveCopy => 'احفظ نسخة من بياناتي';

  @override
  String get reportBug => 'بلّغ عن مشكلة';

  @override
  String get failCopied => 'تم حفظ نسخة من بياناتك.';

  @override
  String get failAction => 'لم تتم العملية، ولم يتغيّر أي شيء.';

  @override
  String get browserFailed => 'تعذّر فتح المتصفح.';

  @override
  String get failCopyNote =>
      'الاستيراد مايقدرش يقرا النسخة دي. هي بتحافظ على بياناتك عشان يمكن استرجاعها يدويًا. ماترفقهاش ببلاغ عن مشكلة، لأن البلاغات علنية والنسخة فيها ملاحظاتك.';

  @override
  String get failNothingDeleted => 'لم يُحذف أي شيء.';

  @override
  String get failDontUninstall =>
      'من فضلك ماتحذفش التطبيق، لأن ده هيمسح البيانات.';

  @override
  String get systemFailed => 'حصل خطأ، ولم يتغيّر أي شيء.';

  @override
  String get exported => 'تم تصدير بياناتك.';

  @override
  String get imported => 'تم استيراد بياناتك.';

  @override
  String get importTitle => 'استبدال كل البيانات؟';

  @override
  String get importMessage =>
      'النسخة الاحتياطية هتحل محل الروتينات والسجل والإعدادات الموجودة على الموبايل ده. مش هينفع ترجع في الخطوة دي.';

  @override
  String get importConfirm => 'استبدال';

  @override
  String get wipeTitle => 'حذف كل البيانات؟';

  @override
  String get wipeMessage =>
      'ده هيمسح كل روتين وتمرين وجلسة وإعداد على الموبايل ده، ومش هينفع ترجع فيه. لو ممكن تحتاج بياناتك بعدين، صدّرها الأول.';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get areYouSure => 'متأكد؟';

  @override
  String get deleteEverything => 'حذف كل البيانات';

  @override
  String get wiped => 'تم حذف كل البيانات.';

  @override
  String get about => 'عن التطبيق';

  @override
  String get whatsNew => 'الجديد';

  @override
  String get enjoying => 'عاجبك التطبيق؟';

  @override
  String get exportData => 'تصدير البيانات';

  @override
  String get importData => 'استيراد البيانات';

  @override
  String versionLabel(String version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutText =>
      'تمرين جيتار يشتغل من غير إنترنت. مجاني ومفتوح المصدر، بدون حساب وبدون إعلانات.';

  @override
  String get sourceCode => 'الكود المصدري';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get licences => 'تراخيص المصادر المفتوحة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get settingsLoading => 'جارٍ تحميل الإعدادات…';

  @override
  String get theme => 'المظهر';

  @override
  String get practiceFields => 'بيانات التمرين';

  @override
  String get metronomeSound => 'صوت المترونوم';

  @override
  String get practice => 'التمرين';

  @override
  String get system => 'النظام';

  @override
  String get tempo => 'السرعة (التمبو)';

  @override
  String get targetBpm => 'السرعة المستهدفة BPM';

  @override
  String get currentBpm => 'السرعة الحالية BPM';

  @override
  String get progressGraph => 'رسم التقدّم';

  @override
  String get streak => 'المحاولات المتتالية';

  @override
  String get exerciseInfo => 'معلومات التمرين';

  @override
  String get techniquesTrained => 'التقنيات اللي بتتمرّن عليها';

  @override
  String get afterPractice => 'بعد التمرين';

  @override
  String get fatigueRating => 'تقييم الإرهاق';

  @override
  String get qualityScore => 'تقييم الجودة';

  @override
  String get outcomeRating => 'نظيف / مهزوز / لم ينجح';

  @override
  String get outcomeNote =>
      'زيادة السرعة بتعتمد على تقييم: نظيف / مهزوز / لم ينجح. لو الاختيار ده مقفول، المحاولات هتفضل من غير تقييم والسرعة مش هتزيد.';

  @override
  String get hidingNote => 'إخفاء أي بيان لا يحذف ما سجّلته قبل كده.';

  @override
  String get preview => 'استماع';

  @override
  String get packNote => 'يبدأ من المرة الجاية اللي تشغّل فيها المترونوم.';

  @override
  String get sectionCompletion => 'نهاية القسم';

  @override
  String get manual => 'يدوي';

  @override
  String get manualDetail =>
      'الصوت بينبّهك، والوقت بيكمّل، وانت تضغط «التالي».';

  @override
  String get autoAdvance => 'انتقال تلقائي';

  @override
  String get autoAdvanceDetail =>
      'بينتقل عند انتهاء الوقت، لكن مايقطعش محاولة شغّالة.';

  @override
  String get on => 'مفعّل';

  @override
  String get needsPermission => 'محتاج إذن';

  @override
  String get notAvailable => 'غير متاح على الجهاز ده';

  @override
  String get backgroundCues => 'تنبيهات في الخلفية';

  @override
  String get backgroundCuesOn =>
      'أصوات نهاية القسم والتركيز بتشتغل حتى والشاشة مقفولة.';

  @override
  String get backgroundCuesOff =>
      'اسمح بالتنبيهات الدقيقة عشان أصوات نهاية القسم والتركيز تشتغل والشاشة مقفولة. من غيرها ممكن مايطلعش صوت والشاشة مقفولة إلا لو المترونوم شغّال. التمرين نفسه بيشتغل في الحالتين.';

  @override
  String get backgroundCuesEnable => 'تفعيل التنبيهات في الخلفية';

  @override
  String get suggestBreaks => 'اقتراح فترات راحة';

  @override
  String get suggestBreaksDetail =>
      'سطر هادي بعد 45 دقيقة من غير راحة، أو 25 لو قلت لـ Guitar DNA إن إيدك محتاجة عناية. الوقت مابيقفش أبدًا.';

  @override
  String get keepAwake => 'إبقاء الشاشة مضاءة أثناء التمرين';

  @override
  String get keepAwakeDetail =>
      'أثناء الجلسة فقط. الوقت والصوت مابيتأثروش في الحالتين.';

  @override
  String get newRoutine => 'روتين جديد';

  @override
  String get buildRoutine => 'كوّن لي روتين';

  @override
  String get buildRoutineDetail => 'كام سؤال، وبعدها روتين مبني على إجاباتك.';

  @override
  String get createManually => 'إنشاء يدوي';

  @override
  String get createManuallyDetail => 'ابدأ من روتين فاضي.';

  @override
  String get routineName => 'اسم الروتين';

  @override
  String get create => 'إنشاء';

  @override
  String get renameRoutine => 'تغيير اسم الروتين';

  @override
  String get deleteRoutineTitle => 'حذف الروتين؟';

  @override
  String deleteRoutineMessage(String name) {
    return 'سيُحذف «$name» من روتيناتك.';
  }

  @override
  String get routines => 'الروتينات';

  @override
  String get somethingWrong => 'حصل خطأ';

  @override
  String get noRoutines => 'لا توجد روتينات بعد';

  @override
  String get noRoutinesDetail => 'اعمل روتين عشان تخطط لتقسيم وقت تمرينك.';

  @override
  String get addRoutine => 'روتين';

  @override
  String get needHelp => 'محتاج مساعدة في تكوين روتين؟';

  @override
  String get needHelpDetail =>
      'جاوب على كام سؤال وخد روتين مبني على اللي نفسك تعزفه فعلًا.';

  @override
  String get noSections => 'لا توجد أقسام بعد';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قسم',
      many: '$n قسمًا',
      few: '$n أقسام',
      two: 'قسمان',
      one: 'قسم واحد',
      zero: 'بدون أقسام',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'ابدأ التمرين';

  @override
  String get rename => 'تغيير الاسم';

  @override
  String get delete => 'حذف';

  @override
  String get discard => 'تجاهل';

  @override
  String get keepEditing => 'متابعة التعديل';

  @override
  String get discardTyped => 'تتجاهل اللي كتبته؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get addSection => 'إضافة قسم';

  @override
  String placementAddTo(String name) {
    return 'إضافة إلى «$name»';
  }

  @override
  String get placementAddToDetail => 'يحافظ على القسم الموجود';

  @override
  String placementBoth(String section, String exercise) {
    return 'القسم: $section، التمرين: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'إنشاء قسم «$name» آخر';
  }

  @override
  String get placementBothDetail => 'التصنيف يفضل هو القسم';

  @override
  String placementTopic(String name) {
    return 'استخدام «$name» كقسم';
  }

  @override
  String get placementTopicDetail => 'الموضوع نفسه يبقى هو القسم';

  @override
  String get howLong => 'المدة قد إيه؟';

  @override
  String get minutes => 'الدقائق';

  @override
  String get add => 'إضافة';

  @override
  String get renameSection => 'تغيير اسم القسم';

  @override
  String get sectionName => 'اسم القسم';

  @override
  String get sectionLength => 'مدة القسم';

  @override
  String get deleteSectionTitle => 'حذف القسم؟';

  @override
  String deleteSectionMessage(String name) {
    return 'سيُحذف «$name» وتمارينه من الروتين ده.';
  }

  @override
  String removedName(String name) {
    return 'تم حذف $name';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get addExercise => 'إضافة تمرين';

  @override
  String get routineMissing => 'الروتين غير موجود';

  @override
  String get routineMissingDetail => 'ممكن يكون اتحذف من شاشة تانية.';

  @override
  String get noSectionsDetail => 'أضف قسم عشان تبدأ تشكّل الروتين.';

  @override
  String get addSectionShort => 'قسم';

  @override
  String totalTime(String time) {
    return 'الإجمالي $time';
  }

  @override
  String get changeLength => 'تغيير المدة';

  @override
  String get noExercises => 'بدون تمارين، القسم ده بيمشي بالوقت بس.';

  @override
  String bpmValue(int bpm) {
    return '‎$bpm BPM‏';
  }

  @override
  String get progression => 'التدرّج';

  @override
  String get slotHelp =>
      'الإعدادات هنا تخص المكان ده بس. سيب الخانة فاضية عشان تستخدم إعداد التمرين الأساسي.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'غير محدد';

  @override
  String defaultValue(String value) {
    return 'الأساسي $value';
  }

  @override
  String get focusMinutes => 'مدة التركيز (بالدقائق)';

  @override
  String get optional => 'اختياري';

  @override
  String get tuning => 'الدوزان';

  @override
  String get tempoProgression => 'التدرّج في السرعة';

  @override
  String get tempoProgressionDetail =>
      'زوّد السرعة بالتدريج مع تكرار المحاولات النظيفة';

  @override
  String get startBpm => 'سرعة البداية BPM';

  @override
  String get increaseBy => 'الزيادة';

  @override
  String get afterClean => 'بعد عدد المحاولات النظيفة ده';

  @override
  String get save => 'حفظ';

  @override
  String get yourExercises => 'تمارينك';

  @override
  String get recentExercises => 'آخر التمارين';

  @override
  String recentIn(String name) {
    return 'الأحدث في $name';
  }

  @override
  String get allCategories => 'كل التصنيفات';

  @override
  String get searchHint => 'ابحث أو اكتب أي حاجة…';

  @override
  String createNamed(String name) {
    return 'إنشاء «$name»';
  }

  @override
  String useAsSection(String name) {
    return 'استخدام $name كقسم';
  }

  @override
  String get nothingMatches => 'مفيش نتائج. اكتب اسم وأنشئ تمرينك.';

  @override
  String recommendedFor(String name) {
    return 'مقترح لـ $name';
  }

  @override
  String get recommended => 'مقترح';

  @override
  String get fromOther => 'من تمارينك التانية';

  @override
  String get showLess => 'عرض أقل';

  @override
  String showAll(int n) {
    return 'عرض الكل $n';
  }

  @override
  String get back => 'رجوع';

  @override
  String questionOf(int n, int total) {
    return 'سؤال $n من $total';
  }

  @override
  String get seeDna => 'اعرض Guitar DNA بتاعي';

  @override
  String get q1 => 'بعد تلات سنين، تحب الناس تقول إيه عن عزفك؟';

  @override
  String get q1Detail => 'اختار اللي يخلّيك عايز تمسك الجيتار حالًا.';

  @override
  String get q2 => 'بتعزف على أي جيتار؟';

  @override
  String get q2Detail =>
      'بيستبعد اللي جيتارك أو إيدك مايقدروش عليه. ممكن تتخطى السؤال.';

  @override
  String get q2With => 'بتعزف بإيه؟';

  @override
  String get q7 => 'إيه اللي بتعزفه نظيف دلوقتي؟';

  @override
  String get q7Detail =>
      'علّم على كل اللي ينطبق. ده بيحدد سرعة البداية. ممكن تتخطى السؤال.';

  @override
  String get noneYet => 'ولا واحدة لسه';

  @override
  String get q3 => 'مين العازفين اللي بيشجعوك تتمرّن؟';

  @override
  String q3Detail(int n) {
    return 'لحد $n. مش في القائمة؟ اكتب أي اسم. ممكن كمان تتخطى السؤال.';
  }

  @override
  String get searchName => 'ابحث أو اكتب اسم';

  @override
  String addNamed(String name) {
    return 'إضافة «$name»';
  }

  @override
  String get chosen => 'المختارون';

  @override
  String noneBuiltIn(String name) {
    return 'الاسم ده مش موجود في القائمة. أضف «$name» وقول لنا بيلهمك ليه.';
  }

  @override
  String get q4 => 'إيه اللي بيعجبك فيهم؟';

  @override
  String get q4Skipped => 'تخطيت اختيار العازفين، فمفيش حاجة هنا. كمّل.';

  @override
  String get q4Detail => 'ده أهم من الاسم نفسه. اختار أي حاجة مناسبة.';

  @override
  String get q4None =>
      'اختار حاجة واحدة على الأقل، وإلا مش هيأثروا على الروتين.';

  @override
  String get q5 => 'مدة الجلسة الواقعية قد إيه؟';

  @override
  String get q5Detail =>
      'الصراحة أحسن من الطموح الزايد. روتين تكمّله أفضل من روتين تسيبه.';

  @override
  String minutesShort(int n) {
    return '$n د';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ساعة',
      many: '$n ساعة',
      few: '$n ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '0 ساعة',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'أيام في الأسبوع';

  @override
  String get q6 => 'انت فين دلوقتي؟';

  @override
  String get q6Detail => 'ده مش مستوى، ده إحساسك الحالي بس.';

  @override
  String get q8 => 'إيه أكتر حاجة بتضايقك في عزفك؟';

  @override
  String get q8Detail => 'إجابة واحدة، وتأثيرها كبير.';

  @override
  String get q9 => 'أي عوالم موسيقية بتشدّك؟';

  @override
  String get q9Detail =>
      'اختار اللي تحبه، أو ولا واحد. دي ميول مش تصنيفات، ومفيش هنا حاجة تحدد «انت إيه».';

  @override
  String get q10 => 'لو تقدر تصلّح حاجة واحدة بين يوم وليلة، تبقى إيه؟';

  @override
  String get q10Detail => 'أقوى إجابة تأثيرًا في الأسئلة كلها.';

  @override
  String get feelNotes => 'لسه بتكتشف أماكن النغمات.';

  @override
  String get feelShapes => 'عارف الأشكال، بس لسه ماربطتهاش بالموسيقى.';

  @override
  String get feelHands => 'إيدك شغّالة، بس الجُمل لسه مابتغنّيش.';

  @override
  String get feelRepeat => 'كل سولو بيطلع شبه اللي قبله.';

  @override
  String get feelStuck => 'بتتمرّن، ومفيش حاجة بتتحرك.';

  @override
  String get yourDna => 'Guitar DNA بتاعك';

  @override
  String get fineTuneOptional => 'ضبط أدق (اختياري)';

  @override
  String get changeMyAnswers => 'تغيير إجاباتي';

  @override
  String answerGuitar(String value) {
    return 'الجيتار: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'بتعزف بـ: $value';
  }

  @override
  String answerWay(String value) {
    return 'طريقة تمرينك: $value';
  }

  @override
  String answerProblem(String value) {
    return 'المشكلة المعتادة: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'قريبًا: $value';
  }

  @override
  String answerSong(String name) {
    return 'أغنية: $name';
  }

  @override
  String get answerBreak => 'الإيدين: راجع بعد انقطاع';

  @override
  String get answerStretches => 'الإيدين: بدون فتحات واسعة';

  @override
  String get yourPath => 'مسار تمرينك';

  @override
  String shapedBy(String names) {
    return 'متأثر بـ $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '0 دقيقة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم في الأسبوع',
      many: '$days يومًا في الأسبوع',
      few: '$days أيام في الأسبوع',
      two: 'يومان في الأسبوع',
      one: 'يوم واحد في الأسبوع',
      zero: '0 يوم في الأسبوع',
    );
    return '$_temp0، $_temp1';
  }

  @override
  String get discardChanges => 'تجاهل التعديلات؟';

  @override
  String get fineTune => 'ضبط أدق';

  @override
  String get wayQuestion => 'تحب تتمرّن إزاي؟';

  @override
  String get wayDetail =>
      'كل حاجة في الصفحة دي اختيارية، وبتغيّر الروتينات الجديدة مش المحفوظة.';

  @override
  String get wayMix => 'نوّع لي';

  @override
  String get problemQuestion => 'إيه المشكلة اللي بتقابلك عادةً؟';

  @override
  String get comingUpQuestion => 'عندك حاجة قريبة؟';

  @override
  String get songQuestion => 'بتتعلم أغنية إيه؟';

  @override
  String get songName => 'اسم الأغنية';

  @override
  String get handsQuestion => 'إيدك أخبارها إيه؟';

  @override
  String get handsBreak => 'راجع بعد فترة انقطاع';

  @override
  String get handsStretches => 'الفتحات الواسعة بتتعبني';

  @override
  String get handsPain => 'لو العزف بيوجعك، وقّف واسأل دكتور أو مدرّس.';

  @override
  String get resetDnaTitle => 'إعادة ضبط Guitar DNA؟';

  @override
  String get resetDnaMessage =>
      'إجاباتك هتتمسح. الروتينات المحفوظة وكل اللي في السجل هيفضلوا زي ما هم.';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get dnaUnanswered => 'لسه ماجاوبتش على أسئلة Guitar DNA.';

  @override
  String get dnaOptional => 'اختياري. التطبيق بيشتغل بنفس الشكل من غيره.';

  @override
  String get answerQuestions => 'جاوب على الأسئلة';

  @override
  String get viewDna => 'عرض الـ DNA بتاعي';

  @override
  String get changeAnswers => 'تغيير إجاباتي';

  @override
  String get anotherRoutine => 'تكوين روتين تاني';

  @override
  String get name => 'الاسم';

  @override
  String get nameRequired => 'اكتب اسم للروتين';

  @override
  String get changeSection => 'تغيير القسم';

  @override
  String whyNamed(String name) {
    return 'ليه $name؟';
  }

  @override
  String get addedYourself => 'انت اللي أضفت القسم ده.';

  @override
  String get close => 'إغلاق';

  @override
  String get discardRoutine => 'تجاهل الروتين ده؟';

  @override
  String get yourRoutine => 'روتينك';

  @override
  String get regenerate => 'تكوين من جديد';

  @override
  String get nothingLeft => 'مفيش حاجة باقية';

  @override
  String get nothingLeftDetail =>
      'أضف قسم، أو كوّن الروتين من جديد من إجاباتك.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      many: '$n دقيقة',
      few: '$n دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '0 دقيقة',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      many: '$n دقيقة',
      few: '$n دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '0 دقيقة',
    );
    return '$_temp0 · انت قلت $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'تغيير ترتيب $name';
  }

  @override
  String get changeTopics => 'تغيير الموضوعات';

  @override
  String get whyThis => 'ليه ده؟';

  @override
  String get remove => 'حذف';

  @override
  String get noTopics => 'لم تُختر موضوعات';

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get saveRoutine => 'حفظ الروتين';

  @override
  String get shorter => 'أقصر';

  @override
  String get longer => 'أطول';

  @override
  String get set => 'تأكيد';

  @override
  String get topics => 'الموضوعات';

  @override
  String get done => 'تم';

  @override
  String dnaSpoken(String levels) {
    return 'Guitar DNA بتاعك. $levels';
  }

  @override
  String get history => 'السجل';

  @override
  String get historyLoading => 'جارٍ تحميل السجل…';

  @override
  String get historyUnavailable => 'السجل غير متاح';

  @override
  String get noSessions => 'لا توجد جلسات بعد';

  @override
  String get noSessionsDetail => 'كمّل جلسة من تبويب «التمرين» وهتظهر هنا.';

  @override
  String get olderSessions => 'عرض جلسات أقدم';

  @override
  String get sectionPractice => 'تمرين على القسم';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n محاولة',
      many: '$n محاولة',
      few: '$n محاولات',
      two: 'محاولتان',
      one: 'محاولة واحدة',
      zero: 'بدون محاولات',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n د توقف مؤقت';
  }

  @override
  String get sessionNote => 'ملاحظة الجلسة';

  @override
  String get sessionNoteAsk => 'الجلسة كانت عاملة إزاي؟';

  @override
  String get detailAsk => 'اتمرّنت على إيه؟';

  @override
  String get observation => 'ملاحظة';

  @override
  String get observationAsk => 'لاحظت إيه؟';

  @override
  String get deleteObservation => 'حذف الملاحظة؟';

  @override
  String get deleteObservationDetail =>
      'الملاحظة هتتشال من المراجعة، ومفيش حاجة من تمرينك هتتأثر.';

  @override
  String get sessionReview => 'مراجعة الجلسة';

  @override
  String get sessionMissing => 'الجلسة غير موجودة';

  @override
  String get sessionMissingDetail => 'الجلسة دي لم تعد متاحة.';

  @override
  String get sections => 'الأقسام';

  @override
  String get nextTime => 'المرة الجاية';

  @override
  String get notes => 'الملاحظات';

  @override
  String get observations => 'ملاحظات العزف';

  @override
  String get addObservation => 'إضافة ملاحظة';

  @override
  String overBy(String time) {
    return 'زيادة $time';
  }

  @override
  String get sectionPracticeOnly => 'تمرين على القسم، بدون محاولات';

  @override
  String targetShort(String value) {
    return 'الهدف $value';
  }

  @override
  String get addDetail => 'إضافة تفاصيل';

  @override
  String get editDetail => 'تعديل التفاصيل';

  @override
  String get observe => 'سجّل ملاحظة';

  @override
  String atTarget(int bpm) {
    return 'وصلت للهدف: ‎$bpm BPM‏';
  }

  @override
  String readyFor(int bpm) {
    return 'جاهز تنتقل إلى ‎$bpm BPM‏';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n من $total نظيفة على ‎$bpm BPM‏';
  }

  @override
  String get placementOnly => 'المكان ده بس';

  @override
  String get addSessionNote => 'أضف ملاحظة عن الجلسة دي';

  @override
  String get discardSession => 'تجاهل الجلسة دي؟';

  @override
  String get discardSessionDetail =>
      'التمرين اللي فيها مش هيظهر في السجل، ومش هينفع ترجع في الخطوة دي.';

  @override
  String get interrupted => 'جلستك اتقطعت';

  @override
  String get interruptedNotSaved => 'تعذّر حفظ الجلسة دي. لسه موجودة هنا.';

  @override
  String get saveAndFinish => 'حفظ وإنهاء';

  @override
  String get interruptedLast => 'آخر جلسة ليك اتقطعت';

  @override
  String get interruptedUnreadable =>
      '‏Exercio ماقدرش يقرا اللي اتحفظ منها، فمش هينفع تكمّلها. سجلّك لم يتأثر.';

  @override
  String get ok => 'تمام';

  @override
  String get ranLong => 'الجلسة دي طوّلت';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name كان مخطط له $planned واستمر $actual.';
  }

  @override
  String get usePlanned => 'استخدم الوقت المخطط';

  @override
  String get keepFull => 'احتفظ بالوقت كله';

  @override
  String get addSectionFirst => 'أضف قسم قبل ما تتمرّن.';

  @override
  String get endSessionTitle => 'إنهاء الجلسة؟';

  @override
  String get endSessionDetail =>
      'كل اللي اتمرّنته لحد دلوقتي هيتحفظ في السجل. مش هينفع تكمّل الجلسة بعد كده.';

  @override
  String get endSession => 'إنهاء الجلسة';

  @override
  String get sessionNotSaved => 'تعذّر حفظ الجلسة دي.';

  @override
  String get pausedBig => 'متوقف مؤقتًا';

  @override
  String get breakNote => 'وقت راحة خمس دقايق. وقّف مؤقتًا وريّح إيدك.';

  @override
  String sectionTimeSpoken(String time) {
    return 'وقت القسم $time';
  }

  @override
  String overTarget(String over, String time) {
    return 'زيادة $over عن هدف $time';
  }

  @override
  String ofTarget(String time) {
    return 'الهدف $time';
  }

  @override
  String focusNamed(String name) {
    return 'تركيز: $name';
  }

  @override
  String get sessionProgress => 'تقدّم الجلسة';

  @override
  String percentSpoken(int n) {
    return '$n في المية';
  }

  @override
  String sectionOf(int n, int total) {
    return 'قسم $n من $total';
  }

  @override
  String nextNamed(String name) {
    return 'التالي: $name';
  }

  @override
  String get nothingLost => 'مفيش حاجة ضاعت، تمرينك لسه موجود. حاول تاني.';

  @override
  String get retryEnding => 'إعادة محاولة الإنهاء';

  @override
  String get finishingSession => 'جارٍ إنهاء الجلسة…';

  @override
  String get justPlay => 'اعزف وبس. اضغط «التالي» لما تبقى جاهز.';

  @override
  String get exercises => 'التمارين';

  @override
  String get startFocus => 'ابدأ التركيز';

  @override
  String selectedNamed(String name) {
    return '$name، مختار';
  }

  @override
  String targetReached(int bpm) {
    return 'وصلت للهدف: ‎$bpm BPM‏';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total نظيفة على $bpm · التالي ‎$next BPM‏';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total نظيفة على ‎$bpm BPM‏';
  }

  @override
  String get tempoDown => 'تقليل سرعة التمرين';

  @override
  String get exerciseTempo => 'سرعة التمرين';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm نبضة في الدقيقة',
      many: '$bpm نبضة في الدقيقة',
      few: '$bpm نبضات في الدقيقة',
      two: 'نبضتان في الدقيقة',
      one: 'نبضة واحدة في الدقيقة',
      zero: '0 نبضة في الدقيقة',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'زيادة سرعة التمرين';

  @override
  String targetTime(String time) {
    return 'الهدف $time';
  }

  @override
  String get finishFocus => 'إنهاء التركيز';

  @override
  String get howDidThatGo => 'كانت عاملة إزاي؟';

  @override
  String get clean => 'نظيف';

  @override
  String get shaky => 'مهزوز';

  @override
  String get failed => 'لم ينجح';

  @override
  String get skip => 'تخطّي';

  @override
  String get quality => 'الجودة';

  @override
  String get fatigue => 'الإرهاق';

  @override
  String get previous => 'السابق';

  @override
  String get resume => 'استكمال';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get next => 'التالي';

  @override
  String get finishing => 'جارٍ الإنهاء…';

  @override
  String get retryEnd => 'إعادة محاولة الإنهاء';

  @override
  String get beforeStart => 'قبل ما تبدأ';

  @override
  String plannedTime(String time) {
    return 'المخطط $time';
  }

  @override
  String get advanceAuto => 'الأقسام بتنتقل تلقائيًا';

  @override
  String get advanceManual => 'انت اللي بتنتقل بين الأقسام';

  @override
  String get startSession => 'ابدأ الجلسة';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمرين',
      many: '$n تمرينًا',
      few: '$n تمارين',
      two: 'تمرينان',
      one: 'تمرين واحد',
      zero: 'بدون تمارين',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'اكتملت الجلسة';

  @override
  String get practised => 'مدة التمرين';

  @override
  String get paused => 'مدة التوقف';

  @override
  String visitedOf(int n, int total) {
    return '$n من $total';
  }

  @override
  String get exerciseAttempts => 'محاولات التمارين';

  @override
  String get current => 'الحالي';

  @override
  String get target => 'الهدف';

  @override
  String get difficulty => 'الصعوبة';

  @override
  String cleanCount(int n) {
    return '$n نظيفة';
  }

  @override
  String get tempoHistory => 'سجل السرعة';

  @override
  String get noTempo => 'لم تُسجّل سرعة بعد';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n محاولة',
      many: '$n محاولة',
      few: '$n محاولات',
      two: 'محاولتان',
      one: 'محاولة واحدة',
      zero: 'بدون محاولات',
    );
    return '$_temp0، من $from إلى ‎$to BPM‏';
  }

  @override
  String get metronome => 'المترونوم';

  @override
  String get starting => 'جارٍ البدء…';

  @override
  String get couldntStart => 'تعذّر البدء';

  @override
  String get metronomeTempo => 'سرعة المترونوم';

  @override
  String get lockedFocus => 'مقفول أثناء التركيز';

  @override
  String get metronomeDown => 'تقليل سرعة المترونوم';

  @override
  String get metronomeUp => 'زيادة سرعة المترونوم';

  @override
  String useBpm(int bpm) {
    return 'استخدم ‎$bpm BPM‏';
  }

  @override
  String get off => 'متوقف';

  @override
  String get language => 'اللغة';

  @override
  String get languagePhone => 'نفس لغة الموبايل';

  @override
  String get languageNote =>
      'في حاجة مكتوبة غلط؟ قول لنا من «بلّغ عن مشكلة» تحت.';

  @override
  String typeWord(String word) {
    return 'اكتب $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'اكتب $word للتأكيد';
  }

  @override
  String get deleteWord => 'حذف';

  @override
  String get updateToOpen => 'حدّث التطبيق عشان تفتحها.';

  @override
  String hours(int n) {
    return '$n س';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h س $m د';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ساعة',
      many: '$n ساعة',
      few: '$n ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '0 ساعة',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      many: '$n دقيقة',
      few: '$n دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '0 دقيقة',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ثانية',
      many: '$n ثانية',
      few: '$n ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: '0 ثانية',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => 'وصّل للمدة دي بالتدريج. زوّد حوالي 10 دقايق في اليوم.';

  @override
  String get dayOff => 'خلّي يوم راحة في الأسبوع.';

  @override
  String get listComma => '، ';

  @override
  String get pathBalanced => 'مسار تمرين متوازن.';

  @override
  String pathSummary(String names) {
    return 'المسار ده بيركّز على: $names.';
  }

  @override
  String todayAt(String time) {
    return 'النهارده $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'امبارح $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day، $time';
  }

  @override
  String startsAt(int bpm) {
    return 'البداية من ‎$bpm BPM‏';
  }

  @override
  String get sessions => 'الجلسات';

  @override
  String get attempts => 'المحاولات';

  @override
  String get playing => 'شغّال';

  @override
  String get stop => 'إيقاف';

  @override
  String get focus => 'تركيز';
}
