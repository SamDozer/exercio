// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get failTitle => '‏Exercio نتوانست داده‌های تمرین شما را باز کند';

  @override
  String get failRetry => 'تلاش دوباره';

  @override
  String get failSaveCopy => 'ذخیرهٔ نسخه‌ای از داده‌هایم';

  @override
  String get reportBug => 'گزارش مشکل';

  @override
  String get failCopied => 'نسخه‌ای از داده‌های شما ذخیره شد.';

  @override
  String get failAction => 'انجام نشد. چیزی تغییر نکرد.';

  @override
  String get browserFailed => 'مرورگر باز نشد.';

  @override
  String get failCopyNote =>
      '«وارد کردن» نمی‌تواند این نسخه را بخواند. این نسخه داده‌های شما را حفظ می‌کند تا بتوان آن‌ها را دستی بازیابی کرد. آن را به گزارش مشکل پیوست نکنید: گزارش‌ها عمومی‌اند و این نسخه یادداشت‌های شما را دارد.';

  @override
  String get failNothingDeleted => 'چیزی حذف نشده است.';

  @override
  String get failDontUninstall =>
      'لطفاً برنامه را حذف نکنید. با این کار داده‌ها پاک می‌شوند.';

  @override
  String get systemFailed => 'مشکلی پیش آمد. چیزی تغییر نکرد.';

  @override
  String get exported => 'داده‌های شما صادر شد.';

  @override
  String get imported => 'داده‌های شما وارد شد.';

  @override
  String get importTitle => 'همه‌چیز جایگزین شود؟';

  @override
  String get importMessage =>
      'برنامه‌ها، تاریخچه و تنظیمات این گوشی با نسخهٔ پشتیبان جایگزین می‌شوند. این کار برگشت‌پذیر نیست.';

  @override
  String get importConfirm => 'جایگزینی';

  @override
  String get wipeTitle => 'همه‌چیز حذف شود؟';

  @override
  String get wipeMessage =>
      'همهٔ برنامه‌ها، تمرین‌ها، جلسه‌ها و تنظیمات این گوشی پاک می‌شوند. این کار برگشت‌پذیر نیست. اگر شاید بعداً لازمشان داشته باشید، اول داده‌ها را صادر کنید.';

  @override
  String get continueLabel => 'ادامه';

  @override
  String get areYouSure => 'مطمئن هستید؟';

  @override
  String get deleteEverything => 'حذف همه‌چیز';

  @override
  String get wiped => 'همه‌چیز حذف شد.';

  @override
  String get about => 'درباره';

  @override
  String get whatsNew => 'تازه‌ها';

  @override
  String get enjoying => 'از برنامه راضی هستید؟';

  @override
  String get exportData => 'صادر کردن داده‌ها';

  @override
  String get importData => 'وارد کردن داده‌ها';

  @override
  String versionLabel(String version) {
    return 'نسخهٔ $version';
  }

  @override
  String get aboutText =>
      'تمرین گیتار بدون نیاز به اینترنت. رایگان و متن‌باز، بدون حساب کاربری و بدون تبلیغات.';

  @override
  String get sourceCode => 'کد منبع';

  @override
  String get privacyPolicy => 'سیاست حریم خصوصی';

  @override
  String get licences => 'مجوزهای متن‌باز';

  @override
  String get settings => 'تنظیمات';

  @override
  String get settingsLoading => 'در حال بارگذاری تنظیمات…';

  @override
  String get theme => 'پوسته';

  @override
  String get practiceFields => 'اطلاعات تمرین';

  @override
  String get metronomeSound => 'صدای مترونوم';

  @override
  String get practice => 'تمرین';

  @override
  String get system => 'سیستم';

  @override
  String get tempo => 'سرعت (تمپو)';

  @override
  String get targetBpm => 'سرعت هدف BPM';

  @override
  String get currentBpm => 'سرعت فعلی BPM';

  @override
  String get progressGraph => 'نمودار پیشرفت';

  @override
  String get streak => 'اجراهای پیاپی';

  @override
  String get exerciseInfo => 'اطلاعات تمرین';

  @override
  String get techniquesTrained => 'تکنیک‌های تمرین‌شده';

  @override
  String get afterPractice => 'بعد از تمرین';

  @override
  String get fatigueRating => 'امتیاز خستگی';

  @override
  String get qualityScore => 'امتیاز کیفیت';

  @override
  String get outcomeRating => 'تمیز / لرزان / ناموفق';

  @override
  String get outcomeNote =>
      'افزایش سرعت بر پایهٔ امتیازهای تمیز / لرزان / ناموفق است. اگر خاموش باشد، اجراها بدون امتیاز می‌مانند و سرعت بالا نمی‌رود.';

  @override
  String get hidingNote =>
      'پنهان کردن یک بخش، چیزی را که قبلاً ثبت کرده‌اید حذف نمی‌کند.';

  @override
  String get preview => 'پیش‌شنیدن';

  @override
  String get packNote => 'از دفعهٔ بعدی که مترونوم روشن شود اعمال می‌شود.';

  @override
  String get sectionCompletion => 'پایان بخش';

  @override
  String get manual => 'دستی';

  @override
  String get manualDetail =>
      'صدا پخش می‌شود، زمان ادامه دارد و شما «بعدی» را می‌زنید.';

  @override
  String get autoAdvance => 'رفتن خودکار';

  @override
  String get autoAdvanceDetail =>
      'با رسیدن به زمان هدف جلو می‌رود، اما هرگز اجرای در حال انجام را قطع نمی‌کند.';

  @override
  String get on => 'روشن';

  @override
  String get needsPermission => 'نیاز به اجازه';

  @override
  String get notAvailable => 'روی این دستگاه در دسترس نیست';

  @override
  String get backgroundCues => 'اعلان صوتی در پس‌زمینه';

  @override
  String get backgroundCuesOn =>
      'صدای پایان بخش و تمرکز حتی با صفحهٔ قفل هم پخش می‌شود.';

  @override
  String get backgroundCuesOff =>
      'اجازهٔ هشدار دقیق بدهید تا صدای پایان بخش و تمرکز با صفحهٔ قفل هم پخش شود. بدون آن، ممکن است با صفحهٔ قفل صدایی نیاید، مگر مترونوم روشن باشد. خود تمرین در هر دو حالت کار می‌کند.';

  @override
  String get backgroundCuesEnable => 'روشن کردن اعلان در پس‌زمینه';

  @override
  String get suggestBreaks => 'پیشنهاد استراحت';

  @override
  String get suggestBreaksDetail =>
      'یک خط آرام بعد از 45 دقیقه بدون استراحت، یا 25 دقیقه اگر دربارهٔ دستانتان به Guitar DNA گفته باشید. زمان هرگز متوقف نمی‌شود.';

  @override
  String get keepAwake => 'روشن ماندن صفحه هنگام تمرین';

  @override
  String get keepAwakeDetail =>
      'فقط هنگام اجرای جلسه. زمان و صدا در هر دو حالت تغییری نمی‌کنند.';

  @override
  String get newRoutine => 'برنامهٔ جدید';

  @override
  String get buildRoutine => 'برنامه‌ام را بساز';

  @override
  String get buildRoutineDetail =>
      'چند سؤال، و بعد برنامه‌ای بر پایهٔ پاسخ‌های شما.';

  @override
  String get createManually => 'ساخت دستی';

  @override
  String get createManuallyDetail => 'از یک برنامهٔ خالی شروع کنید.';

  @override
  String get routineName => 'نام برنامه';

  @override
  String get create => 'ساختن';

  @override
  String get renameRoutine => 'تغییر نام برنامه';

  @override
  String get deleteRoutineTitle => 'برنامه حذف شود؟';

  @override
  String deleteRoutineMessage(String name) {
    return '«$name» از برنامه‌های شما حذف می‌شود.';
  }

  @override
  String get routines => 'برنامه‌ها';

  @override
  String get somethingWrong => 'مشکلی پیش آمد';

  @override
  String get noRoutines => 'هنوز برنامه‌ای نیست';

  @override
  String get noRoutinesDetail =>
      'برنامه‌ای بسازید تا زمان تمرینتان را تقسیم کنید.';

  @override
  String get addRoutine => 'برنامه';

  @override
  String get needHelp => 'برای ساختن برنامه کمک می‌خواهید؟';

  @override
  String get needHelpDetail =>
      'به چند سؤال جواب دهید و برنامه‌ای بگیرید که بر پایهٔ چیزی است که واقعاً می‌خواهید بنوازید.';

  @override
  String get noSections => 'هنوز بخشی نیست';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n بخش',
      one: '$n بخش',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'شروع تمرین';

  @override
  String get rename => 'تغییر نام';

  @override
  String get delete => 'حذف';

  @override
  String get discard => 'دور انداختن';

  @override
  String get keepEditing => 'ادامهٔ ویرایش';

  @override
  String get discardTyped => 'نوشته‌تان دور انداخته شود؟';

  @override
  String get cancel => 'لغو';

  @override
  String get addSection => 'افزودن بخش';

  @override
  String placementAddTo(String name) {
    return 'افزودن به «$name»';
  }

  @override
  String get placementAddToDetail => 'بخش موجود را نگه می‌دارد';

  @override
  String placementBoth(String section, String exercise) {
    return 'بخش: $section، تمرین: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'ساخت یک بخش «$name» دیگر';
  }

  @override
  String get placementBothDetail => 'دسته به‌عنوان بخش می‌ماند';

  @override
  String placementTopic(String name) {
    return 'استفاده از «$name» به‌عنوان بخش';
  }

  @override
  String get placementTopicDetail => 'خود موضوع، بخش می‌شود';

  @override
  String get howLong => 'چه مدت؟';

  @override
  String get minutes => 'دقیقه';

  @override
  String get add => 'افزودن';

  @override
  String get renameSection => 'تغییر نام بخش';

  @override
  String get sectionName => 'نام بخش';

  @override
  String get sectionLength => 'مدت بخش';

  @override
  String get deleteSectionTitle => 'بخش حذف شود؟';

  @override
  String deleteSectionMessage(String name) {
    return '«$name» و تمرین‌هایش از این برنامه حذف می‌شوند.';
  }

  @override
  String removedName(String name) {
    return '$name حذف شد';
  }

  @override
  String get undo => 'برگرداندن';

  @override
  String get addExercise => 'افزودن تمرین';

  @override
  String get routineMissing => 'برنامه پیدا نشد';

  @override
  String get routineMissingDetail => 'شاید در صفحهٔ دیگری حذف شده باشد.';

  @override
  String get noSectionsDetail => 'برای شروع، یک بخش اضافه کنید.';

  @override
  String get addSectionShort => 'بخش';

  @override
  String totalTime(String time) {
    return 'مجموع $time';
  }

  @override
  String get changeLength => 'تغییر مدت';

  @override
  String get noExercises => 'بدون تمرین؛ این بخش فقط با زمان پیش می‌رود.';

  @override
  String bpmValue(int bpm) {
    return '‎$bpm BPM‏';
  }

  @override
  String get progression => 'پیشرفت';

  @override
  String get slotHelp =>
      'تنظیمات اینجا فقط برای همین جایگاه است. برای استفاده از پیش‌فرض تمرین، خانه را خالی بگذارید.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'تعیین نشده';

  @override
  String defaultValue(String value) {
    return 'پیش‌فرض $value';
  }

  @override
  String get focusMinutes => 'زمان تمرکز (دقیقه)';

  @override
  String get optional => 'اختیاری';

  @override
  String get tuning => 'کوک';

  @override
  String get tempoProgression => 'افزایش تدریجی سرعت';

  @override
  String get tempoProgressionDetail =>
      'با تکرار اجراهای تمیز، سرعت را بالا ببرید';

  @override
  String get startBpm => 'سرعت شروع BPM';

  @override
  String get increaseBy => 'مقدار افزایش';

  @override
  String get afterClean => 'بعد از این تعداد اجرای تمیز';

  @override
  String get save => 'ذخیره';

  @override
  String get yourExercises => 'تمرین‌های شما';

  @override
  String get recentExercises => 'تمرین‌های اخیر';

  @override
  String recentIn(String name) {
    return 'اخیر در $name';
  }

  @override
  String get allCategories => 'همهٔ دسته‌ها';

  @override
  String get searchHint => 'جست‌وجو کنید یا چیزی بنویسید…';

  @override
  String createNamed(String name) {
    return 'ساخت «$name»';
  }

  @override
  String useAsSection(String name) {
    return 'استفاده از $name به‌عنوان بخش';
  }

  @override
  String get nothingMatches =>
      'چیزی پیدا نشد. نامی بنویسید تا تمرین خودتان را بسازید.';

  @override
  String recommendedFor(String name) {
    return 'پیشنهاد برای $name';
  }

  @override
  String get recommended => 'پیشنهادی';

  @override
  String get fromOther => 'از تمرین‌های دیگر شما';

  @override
  String get showLess => 'نمایش کمتر';

  @override
  String showAll(int n) {
    return 'نمایش همهٔ $n مورد';
  }

  @override
  String get back => 'بازگشت';

  @override
  String questionOf(int n, int total) {
    return 'سؤال $n از $total';
  }

  @override
  String get seeDna => 'دیدن Guitar DNA من';

  @override
  String get q1 =>
      'سه سال دیگر دوست دارید مردم دربارهٔ نوازندگی‌تان چه بگویند؟';

  @override
  String get q1Detail =>
      'آن را انتخاب کنید که دلتان بخواهد همین حالا گیتار را بردارید.';

  @override
  String get q2 => 'چه گیتاری می‌نوازید؟';

  @override
  String get q2Detail =>
      'کارهایی را که با گیتار یا دست شما ممکن نیست کنار می‌گذارد. می‌توانید رد شوید.';

  @override
  String get q2With => 'با چه می‌نوازید؟';

  @override
  String get q7 => 'همین حالا چه چیزی را تمیز می‌نوازید؟';

  @override
  String get q7Detail =>
      'هرچه درست است انتخاب کنید. سرعت شروع از روی آن تعیین می‌شود. می‌توانید رد شوید.';

  @override
  String get noneYet => 'هنوز هیچ‌کدام';

  @override
  String get q3 => 'کدام گیتاریست‌ها شما را به تمرین وامی‌دارند؟';

  @override
  String q3Detail(int n) {
    return 'تا $n نفر. در فهرست نیست؟ هر نامی را بنویسید. می‌توانید رد هم بشوید.';
  }

  @override
  String get searchName => 'جست‌وجو یا نوشتن نام';

  @override
  String addNamed(String name) {
    return 'افزودن «$name»';
  }

  @override
  String get chosen => 'انتخاب‌شده';

  @override
  String noneBuiltIn(String name) {
    return 'کسی با این نام در فهرست نیست. «$name» را اضافه کنید و بگویید چرا الهام‌بخش شماست.';
  }

  @override
  String get q4 => 'چه چیزی در آن‌ها دوست دارید؟';

  @override
  String get q4Skipped =>
      'انتخاب گیتاریست را رد کردید، پس اینجا سؤالی نیست. ادامه دهید.';

  @override
  String get q4Detail => 'این از خود نام مهم‌تر است. هرچه می‌خورد انتخاب کنید.';

  @override
  String get q4None =>
      'دست‌کم یکی را انتخاب کنید، وگرنه روی برنامه اثری ندارند.';

  @override
  String get q5 => 'یک جلسهٔ واقع‌بینانه چقدر طول می‌کشد؟';

  @override
  String get q5Detail =>
      'صادق بودن بهتر از بلندپروازی است. برنامه‌ای که تمامش کنید بهتر از برنامه‌ای است که رها کنید.';

  @override
  String minutesShort(int n) {
    return '$n دقیقه';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ساعت',
      one: '$n ساعت',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'روز در هفته';

  @override
  String get q6 => 'الان کجای کار هستید؟';

  @override
  String get q6Detail => 'این سطح نیست؛ فقط حس فعلی شماست.';

  @override
  String get q8 => 'چه چیزی در نوازندگی خودتان بیشتر آزارتان می‌دهد؟';

  @override
  String get q8Detail => 'یک پاسخ. این یکی خیلی مهم است.';

  @override
  String get q9 => 'کدام دنیاهای موسیقی شما را جذب می‌کنند؟';

  @override
  String get q9Detail =>
      'هر چند تا که دوست دارید، یا هیچ‌کدام. این‌ها گرایش‌اند، نه برچسب؛ چیزی اینجا تعیین نمی‌کند شما «چه هستید».';

  @override
  String get q10 => 'اگر می‌توانستید یک چیز را یک‌شبه درست کنید، آن چه بود؟';

  @override
  String get q10Detail => 'قوی‌ترین نشانه در کل پرسش‌ها.';

  @override
  String get feelNotes => 'هنوز دنبال جای نت‌ها هستید.';

  @override
  String get feelShapes => 'شکل‌ها را بلدید، اما هنوز به موسیقی وصل نشده‌اند.';

  @override
  String get feelHands => 'دست‌ها کار می‌کنند، اما جمله‌ها هنوز نمی‌خوانند.';

  @override
  String get feelRepeat => 'هر سولو شبیه قبلی از آب درمی‌آید.';

  @override
  String get feelStuck => 'تمرین می‌کنید، ولی انگار چیزی جلو نمی‌رود.';

  @override
  String get yourDna => 'Guitar DNA شما';

  @override
  String get fineTuneOptional => 'تنظیم دقیق (اختیاری)';

  @override
  String get changeMyAnswers => 'تغییر پاسخ‌هایم';

  @override
  String answerGuitar(String value) {
    return 'گیتار: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'نواختن با: $value';
  }

  @override
  String answerWay(String value) {
    return 'شیوهٔ تمرین شما: $value';
  }

  @override
  String answerProblem(String value) {
    return 'مشکل همیشگی: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'در پیش رو: $value';
  }

  @override
  String answerSong(String name) {
    return 'آهنگ: $name';
  }

  @override
  String get answerBreak => 'دست‌ها: بازگشت پس از وقفه';

  @override
  String get answerStretches => 'دست‌ها: بدون کشش باز';

  @override
  String get yourPath => 'مسیر تمرین شما';

  @override
  String shapedBy(String names) {
    return 'با الهام از $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقیقه',
      one: '$minutes دقیقه',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز در هفته',
      one: '$days روز در هفته',
    );
    return '$_temp0، $_temp1';
  }

  @override
  String get discardChanges => 'تغییرات دور انداخته شود؟';

  @override
  String get fineTune => 'تنظیم دقیق';

  @override
  String get wayQuestion => 'دوست دارید چطور تمرین کنید؟';

  @override
  String get wayDetail =>
      'همه‌چیز در این صفحه اختیاری است و برنامه‌های جدید را تغییر می‌دهد، نه ذخیره‌شده‌ها را.';

  @override
  String get wayMix => 'برایم ترکیبش کن';

  @override
  String get problemQuestion => 'معمولاً چه مشکلی پیش می‌آید؟';

  @override
  String get comingUpQuestion => 'برنامه‌ای در پیش دارید؟';

  @override
  String get songQuestion => 'کدام آهنگ را یاد می‌گیرید؟';

  @override
  String get songName => 'نام آهنگ';

  @override
  String get handsQuestion => 'دست‌هایتان چطورند؟';

  @override
  String get handsBreak => 'بعد از وقفه برگشته‌ام';

  @override
  String get handsStretches => 'کشش‌های باز اذیتم می‌کنند';

  @override
  String get handsPain =>
      'اگر نواختن درد دارد، دست نگه دارید و از پزشک یا مدرس بپرسید.';

  @override
  String get resetDnaTitle => 'Guitar DNA بازنشانی شود؟';

  @override
  String get resetDnaMessage =>
      'پاسخ‌های شما فراموش می‌شوند. برنامه‌های ذخیره‌شده و همهٔ تاریخچه دست‌نخورده می‌مانند.';

  @override
  String get reset => 'بازنشانی';

  @override
  String get dnaUnanswered => 'هنوز به سؤال‌های Guitar DNA پاسخ نداده‌اید.';

  @override
  String get dnaOptional =>
      'اختیاری. برنامه بدون آن هم دقیقاً همین‌طور کار می‌کند.';

  @override
  String get answerQuestions => 'پاسخ به سؤال‌ها';

  @override
  String get viewDna => 'دیدن DNA من';

  @override
  String get changeAnswers => 'تغییر پاسخ‌هایم';

  @override
  String get anotherRoutine => 'ساخت یک برنامهٔ دیگر';

  @override
  String get name => 'نام';

  @override
  String get nameRequired => 'برای برنامه نامی بنویسید';

  @override
  String get changeSection => 'تغییر بخش';

  @override
  String whyNamed(String name) {
    return 'چرا $name؟';
  }

  @override
  String get addedYourself => 'این بخش را خودتان اضافه کرده‌اید.';

  @override
  String get close => 'بستن';

  @override
  String get discardRoutine => 'این برنامه دور انداخته شود؟';

  @override
  String get yourRoutine => 'برنامهٔ شما';

  @override
  String get regenerate => 'ساخت دوباره';

  @override
  String get nothingLeft => 'چیزی نمانده';

  @override
  String get nothingLeftDetail =>
      'یک بخش اضافه کنید، یا از روی پاسخ‌هایتان دوباره بسازید.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقیقه',
      one: '$n دقیقه',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقیقه',
      one: '$n دقیقه',
    );
    return '$_temp0 · شما گفتید $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'جابه‌جایی $name';
  }

  @override
  String get changeTopics => 'تغییر موضوع‌ها';

  @override
  String get whyThis => 'چرا این؟';

  @override
  String get remove => 'برداشتن';

  @override
  String get noTopics => 'موضوعی انتخاب نشده';

  @override
  String get saving => 'در حال ذخیره…';

  @override
  String get saveRoutine => 'ذخیرهٔ برنامه';

  @override
  String get shorter => 'کوتاه‌تر';

  @override
  String get longer => 'بلندتر';

  @override
  String get set => 'تأیید';

  @override
  String get topics => 'موضوع‌ها';

  @override
  String get done => 'تمام';

  @override
  String dnaSpoken(String levels) {
    return 'Guitar DNA شما. $levels';
  }

  @override
  String get history => 'تاریخچه';

  @override
  String get historyLoading => 'در حال بارگذاری تاریخچه…';

  @override
  String get historyUnavailable => 'تاریخچه در دسترس نیست';

  @override
  String get noSessions => 'هنوز جلسه‌ای نیست';

  @override
  String get noSessionsDetail =>
      'از برگهٔ «تمرین» یک جلسه را تمام کنید تا اینجا دیده شود.';

  @override
  String get olderSessions => 'نمایش جلسه‌های قدیمی‌تر';

  @override
  String get sectionPractice => 'تمرین بخش';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n اجرا',
      one: '$n اجرا',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n دقیقه مکث';
  }

  @override
  String get sessionNote => 'یادداشت جلسه';

  @override
  String get sessionNoteAsk => 'جلسه چطور بود؟';

  @override
  String get detailAsk => 'چه تمرین کردید؟';

  @override
  String get observation => 'مشاهده';

  @override
  String get observationAsk => 'متوجه چه چیزی شدید؟';

  @override
  String get deleteObservation => 'مشاهده حذف شود؟';

  @override
  String get deleteObservationDetail =>
      'این مشاهده از مرور برداشته می‌شود. روی تمرین‌های شما اثری ندارد.';

  @override
  String get sessionReview => 'مرور جلسه';

  @override
  String get sessionMissing => 'جلسه پیدا نشد';

  @override
  String get sessionMissingDetail => 'این جلسه دیگر در دسترس نیست.';

  @override
  String get sections => 'بخش‌ها';

  @override
  String get nextTime => 'دفعهٔ بعد';

  @override
  String get notes => 'یادداشت‌ها';

  @override
  String get observations => 'مشاهده‌ها';

  @override
  String get addObservation => 'افزودن مشاهده';

  @override
  String overBy(String time) {
    return '$time بیشتر';
  }

  @override
  String get sectionPracticeOnly => 'تمرین بخش، بدون اجرای ثبت‌شده';

  @override
  String targetShort(String value) {
    return 'هدف $value';
  }

  @override
  String get addDetail => 'افزودن جزئیات';

  @override
  String get editDetail => 'ویرایش جزئیات';

  @override
  String get observe => 'ثبت مشاهده';

  @override
  String atTarget(int bpm) {
    return 'به هدف رسیدید: ‎$bpm BPM‏';
  }

  @override
  String readyFor(int bpm) {
    return 'آمادهٔ رفتن به ‎$bpm BPM‏';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n از $total تمیز در ‎$bpm BPM‏';
  }

  @override
  String get placementOnly => 'فقط همین جایگاه';

  @override
  String get addSessionNote => 'دربارهٔ این جلسه یادداشتی بنویسید';

  @override
  String get discardSession => 'این جلسه دور انداخته شود؟';

  @override
  String get discardSessionDetail =>
      'تمرین این جلسه در تاریخچه دیده نمی‌شود. این کار برگشت‌پذیر نیست.';

  @override
  String get interrupted => 'جلسهٔ شما قطع شد';

  @override
  String get interruptedNotSaved => 'این جلسه ذخیره نشد. هنوز همین‌جاست.';

  @override
  String get saveAndFinish => 'ذخیره و پایان';

  @override
  String get interruptedLast => 'جلسهٔ قبلی شما قطع شد';

  @override
  String get interruptedUnreadable =>
      '‏Exercio نتوانست بخش ذخیره‌شدهٔ آن را بخواند، پس ادامه‌اش ممکن نیست. تاریخچهٔ شما تغییری نکرده است.';

  @override
  String get ok => 'باشه';

  @override
  String get ranLong => 'این جلسه طولانی شد';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name برای $planned برنامه‌ریزی شده بود و $actual طول کشید.';
  }

  @override
  String get usePlanned => 'استفاده از زمان برنامه';

  @override
  String get keepFull => 'نگه داشتن کل زمان';

  @override
  String get addSectionFirst => 'پیش از تمرین یک بخش اضافه کنید.';

  @override
  String get endSessionTitle => 'این جلسه تمام شود؟';

  @override
  String get endSessionDetail =>
      'هرچه تا الان تمرین کرده‌اید در تاریخچه ذخیره می‌شود. نمی‌توانید جلسه را ادامه دهید.';

  @override
  String get endSession => 'پایان جلسه';

  @override
  String get sessionNotSaved => 'این جلسه ذخیره نشد.';

  @override
  String get pausedBig => 'مکث';

  @override
  String get breakNote =>
      'وقت پنج دقیقه استراحت است. مکث کنید و به دست‌ها استراحت بدهید.';

  @override
  String sectionTimeSpoken(String time) {
    return 'زمان بخش $time';
  }

  @override
  String overTarget(String over, String time) {
    return '$over بیشتر از هدف $time';
  }

  @override
  String ofTarget(String time) {
    return 'هدف $time';
  }

  @override
  String focusNamed(String name) {
    return 'تمرکز روی $name';
  }

  @override
  String get sessionProgress => 'پیشرفت جلسه';

  @override
  String percentSpoken(int n) {
    return '$n درصد';
  }

  @override
  String sectionOf(int n, int total) {
    return 'بخش $n از $total';
  }

  @override
  String nextNamed(String name) {
    return 'بعدی: $name';
  }

  @override
  String get nothingLost =>
      'چیزی از دست نرفته؛ تمرین شما هنوز اینجاست. دوباره تلاش کنید.';

  @override
  String get retryEnding => 'تلاش دوباره برای پایان';

  @override
  String get finishingSession => 'در حال پایان دادن به جلسه…';

  @override
  String get justPlay => 'فقط بنوازید. هر وقت آماده بودید «بعدی» را بزنید.';

  @override
  String get exercises => 'تمرین‌ها';

  @override
  String get startFocus => 'شروع تمرکز';

  @override
  String selectedNamed(String name) {
    return '$name، انتخاب‌شده';
  }

  @override
  String targetReached(int bpm) {
    return 'به هدف رسیدید: ‎$bpm BPM‏';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total تمیز در $bpm · بعدی ‎$next BPM‏';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total تمیز در ‎$bpm BPM‏';
  }

  @override
  String get tempoDown => 'کم کردن سرعت تمرین';

  @override
  String get exerciseTempo => 'سرعت تمرین';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm ضرب در دقیقه',
      one: '$bpm ضرب در دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'زیاد کردن سرعت تمرین';

  @override
  String targetTime(String time) {
    return 'هدف $time';
  }

  @override
  String get finishFocus => 'پایان تمرکز';

  @override
  String get howDidThatGo => 'چطور بود؟';

  @override
  String get clean => 'تمیز';

  @override
  String get shaky => 'لرزان';

  @override
  String get failed => 'ناموفق';

  @override
  String get skip => 'رد شدن';

  @override
  String get quality => 'کیفیت';

  @override
  String get fatigue => 'خستگی';

  @override
  String get previous => 'قبلی';

  @override
  String get resume => 'ادامه دادن';

  @override
  String get pause => 'مکث کردن';

  @override
  String get next => 'بعدی';

  @override
  String get finishing => 'در حال پایان…';

  @override
  String get retryEnd => 'تلاش دوباره برای پایان';

  @override
  String get beforeStart => 'پیش از شروع';

  @override
  String plannedTime(String time) {
    return 'برنامه: $time';
  }

  @override
  String get advanceAuto => 'بخش‌ها خودکار جلو می‌روند';

  @override
  String get advanceManual => 'خودتان بخش‌ها را جلو می‌برید';

  @override
  String get startSession => 'شروع جلسه';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمرین',
      one: '$n تمرین',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'جلسه کامل شد';

  @override
  String get practised => 'زمان تمرین';

  @override
  String get paused => 'زمان مکث';

  @override
  String visitedOf(int n, int total) {
    return '$n از $total';
  }

  @override
  String get exerciseAttempts => 'اجراهای تمرین';

  @override
  String get current => 'فعلی';

  @override
  String get target => 'هدف';

  @override
  String get difficulty => 'دشواری';

  @override
  String cleanCount(int n) {
    return '$n تمیز';
  }

  @override
  String get tempoHistory => 'تاریخچهٔ سرعت';

  @override
  String get noTempo => 'هنوز سرعتی ثبت نشده';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n اجرا',
      one: '$n اجرا',
    );
    return '$_temp0، از $from تا ‎$to BPM‏';
  }

  @override
  String get metronome => 'مترونوم';

  @override
  String get starting => 'در حال شروع…';

  @override
  String get couldntStart => 'شروع نشد';

  @override
  String get metronomeTempo => 'سرعت مترونوم';

  @override
  String get lockedFocus => 'هنگام تمرکز قفل است';

  @override
  String get metronomeDown => 'کم کردن سرعت مترونوم';

  @override
  String get metronomeUp => 'زیاد کردن سرعت مترونوم';

  @override
  String useBpm(int bpm) {
    return 'استفاده از ‎$bpm BPM‏';
  }

  @override
  String get off => 'خاموش';

  @override
  String get language => 'زبان';

  @override
  String get languagePhone => 'مثل گوشی';

  @override
  String get languageNote =>
      'جایی اشتباه نوشته شده؟ با «گزارش مشکل» در پایین به ما بگویید.';

  @override
  String typeWord(String word) {
    return 'بنویسید $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'برای تأیید بنویسید $word';
  }

  @override
  String get deleteWord => 'حذف';

  @override
  String get updateToOpen => 'برای باز کردنش برنامه را به‌روز کنید.';

  @override
  String hours(int n) {
    return '$n ساعت';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h ساعت و $m دقیقه';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ساعت',
      one: '$n ساعت',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقیقه',
      one: '$n دقیقه',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ثانیه',
      one: '$n ثانیه',
    );
    return '$_temp0';
  }

  @override
  String get buildUp =>
      'کم‌کم به این مدت برسید. هر روز حدود 10 دقیقه اضافه کنید.';

  @override
  String get dayOff => 'هفته‌ای یک روز استراحت کنید.';

  @override
  String get listComma => '، ';

  @override
  String get pathBalanced => 'یک مسیر تمرین متعادل.';

  @override
  String pathSummary(String names) {
    return 'تمرکز این مسیر روی این‌هاست: $names.';
  }

  @override
  String todayAt(String time) {
    return 'امروز $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'دیروز $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day، $time';
  }

  @override
  String startsAt(int bpm) {
    return 'شروع از ‎$bpm BPM‏';
  }

  @override
  String get sessions => 'جلسه‌ها';

  @override
  String get attempts => 'اجراها';

  @override
  String get playing => 'در حال پخش';

  @override
  String get stop => 'توقف';

  @override
  String get focus => 'تمرکز';
}
