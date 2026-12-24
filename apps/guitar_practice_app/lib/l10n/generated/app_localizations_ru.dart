// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get failTitle => 'Exercio не удалось открыть ваши данные';

  @override
  String get failRetry => 'Повторить';

  @override
  String get failSaveCopy => 'Сохранить копию моих данных';

  @override
  String get reportBug => 'Сообщить об ошибке';

  @override
  String get failCopied => 'Копия ваших данных сохранена.';

  @override
  String get failAction => 'Не получилось. Ничего не изменилось.';

  @override
  String get browserFailed => 'Не удалось открыть браузер.';

  @override
  String get failCopyNote =>
      'Импорт не может прочитать эту копию. Она хранит ваши данные, чтобы их можно было восстановить вручную. Не прикладывайте её к сообщению об ошибке: сообщения видны всем, а в копии есть ваши заметки.';

  @override
  String get failNothingDeleted => 'Ничего не удалено.';

  @override
  String get failDontUninstall =>
      'Пожалуйста, не удаляйте приложение: данные сотрутся вместе с ним.';

  @override
  String get systemFailed => 'Что-то пошло не так. Ничего не изменилось.';

  @override
  String get exported => 'Ваши данные экспортированы.';

  @override
  String get imported => 'Ваши данные импортированы.';

  @override
  String get importTitle => 'Заменить всё?';

  @override
  String get importMessage =>
      'Программы, история и настройки на этом телефоне будут заменены данными из копии. Отменить это нельзя.';

  @override
  String get importConfirm => 'Заменить';

  @override
  String get wipeTitle => 'Удалить всё?';

  @override
  String get wipeMessage =>
      'Будут стёрты все программы, упражнения, занятия и настройки на этом телефоне. Отменить это нельзя. Если данные могут понадобиться, сначала экспортируйте их.';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get areYouSure => 'Вы уверены?';

  @override
  String get deleteEverything => 'Удалить всё';

  @override
  String get wiped => 'Всё удалено.';

  @override
  String get about => 'О приложении';

  @override
  String get whatsNew => 'Что нового';

  @override
  String get enjoying => 'Нравится приложение?';

  @override
  String get exportData => 'Экспорт данных';

  @override
  String get importData => 'Импорт данных';

  @override
  String versionLabel(String version) {
    return 'Версия $version';
  }

  @override
  String get aboutText =>
      'Занятия на гитаре без интернета. Бесплатно, с открытым кодом, без аккаунта и рекламы.';

  @override
  String get sourceCode => 'Исходный код';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get licences => 'Лицензии открытого ПО';

  @override
  String get settings => 'Настройки';

  @override
  String get settingsLoading => 'Загрузка настроек…';

  @override
  String get theme => 'Тема';

  @override
  String get practiceFields => 'Данные занятия';

  @override
  String get metronomeSound => 'Звук метронома';

  @override
  String get practice => 'Занятия';

  @override
  String get system => 'Система';

  @override
  String get tempo => 'Темп';

  @override
  String get targetBpm => 'Целевой BPM';

  @override
  String get currentBpm => 'Текущий BPM';

  @override
  String get progressGraph => 'График прогресса';

  @override
  String get streak => 'Серия';

  @override
  String get exerciseInfo => 'Об упражнении';

  @override
  String get techniquesTrained => 'Отработанные техники';

  @override
  String get afterPractice => 'После занятия';

  @override
  String get fatigueRating => 'Оценка усталости';

  @override
  String get qualityScore => 'Оценка качества';

  @override
  String get outcomeRating => 'Чисто / Неровно / Не вышло';

  @override
  String get outcomeNote =>
      'Темп растёт по оценкам «Чисто / Неровно / Не вышло». Если выключить, попытки останутся без оценки, а темп не будет расти.';

  @override
  String get hidingNote => 'Скрытие поля не удаляет то, что вы уже записали.';

  @override
  String get preview => 'Прослушать';

  @override
  String get packNote => 'Изменится при следующем запуске метронома.';

  @override
  String get sectionCompletion => 'Конец раздела';

  @override
  String get manual => 'Вручную';

  @override
  String get manualDetail =>
      'Звучит сигнал, время идёт дальше, а вы нажимаете «Далее».';

  @override
  String get autoAdvance => 'Автопереход';

  @override
  String get autoAdvanceDetail =>
      'Переходит дальше по достижении цели, но никогда не прерывает текущую попытку.';

  @override
  String get on => 'Вкл.';

  @override
  String get needsPermission => 'Нужно разрешение';

  @override
  String get notAvailable => 'Недоступно на этом устройстве';

  @override
  String get backgroundCues => 'Сигналы в фоне';

  @override
  String get backgroundCuesOn =>
      'Сигналы раздела и фокуса звучат даже при заблокированном экране.';

  @override
  String get backgroundCuesOff =>
      'Разрешите точные будильники, чтобы сигналы раздела и фокуса звучали при заблокированном экране. Без этого экран может молчать, если метроном не играет. Сами занятия работают в любом случае.';

  @override
  String get backgroundCuesEnable => 'Включить сигналы в фоне';

  @override
  String get suggestBreaks => 'Предлагать перерывы';

  @override
  String get suggestBreaksDetail =>
      'Одна тихая строка после 45 минут без отдыха или после 25, если вы рассказали Guitar DNA о своих руках. Время она не останавливает.';

  @override
  String get keepAwake => 'Не гасить экран во время занятия';

  @override
  String get keepAwakeDetail =>
      'Только пока идёт занятие. На время и звук это не влияет.';

  @override
  String get newRoutine => 'Новая программа';

  @override
  String get buildRoutine => 'Составить программу';

  @override
  String get buildRoutineDetail =>
      'Несколько вопросов, и программа готова по вашим ответам.';

  @override
  String get createManually => 'Создать вручную';

  @override
  String get createManuallyDetail => 'Начать с пустой программы.';

  @override
  String get routineName => 'Название программы';

  @override
  String get create => 'Создать';

  @override
  String get renameRoutine => 'Переименовать программу';

  @override
  String get deleteRoutineTitle => 'Удалить программу?';

  @override
  String deleteRoutineMessage(String name) {
    return '«$name» исчезнет из ваших программ.';
  }

  @override
  String get routines => 'Программы';

  @override
  String get somethingWrong => 'Что-то пошло не так';

  @override
  String get noRoutines => 'Программ пока нет';

  @override
  String get noRoutinesDetail =>
      'Создайте программу, чтобы распределить время занятий.';

  @override
  String get addRoutine => 'Программа';

  @override
  String get needHelp => 'Помочь составить программу?';

  @override
  String get needHelpDetail =>
      'Ответьте на несколько вопросов и получите программу под то, что вы правда хотите играть.';

  @override
  String get noSections => 'Разделов пока нет';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n раздела',
      many: '$n разделов',
      few: '$n раздела',
      one: '$n раздел',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Начать занятие';

  @override
  String get rename => 'Переименовать';

  @override
  String get delete => 'Удалить';

  @override
  String get discard => 'Отбросить';

  @override
  String get keepEditing => 'Продолжить правку';

  @override
  String get discardTyped => 'Отбросить введённое?';

  @override
  String get cancel => 'Отмена';

  @override
  String get addSection => 'Добавить раздел';

  @override
  String placementAddTo(String name) {
    return 'Добавить в «$name»';
  }

  @override
  String get placementAddToDetail => 'Существующий раздел останется';

  @override
  String placementBoth(String section, String exercise) {
    return 'Раздел: $section, упражнение: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Создать ещё один раздел «$name»';
  }

  @override
  String get placementBothDetail => 'Разделом останется категория';

  @override
  String placementTopic(String name) {
    return 'Сделать «$name» разделом';
  }

  @override
  String get placementTopicDetail => 'Тема сама станет разделом';

  @override
  String get howLong => 'Сколько времени?';

  @override
  String get minutes => 'Минуты';

  @override
  String get add => 'Добавить';

  @override
  String get renameSection => 'Переименовать раздел';

  @override
  String get sectionName => 'Название раздела';

  @override
  String get sectionLength => 'Длина раздела';

  @override
  String get deleteSectionTitle => 'Удалить раздел?';

  @override
  String deleteSectionMessage(String name) {
    return '«$name» и его упражнения исчезнут из этой программы.';
  }

  @override
  String removedName(String name) {
    return 'Удалено: $name';
  }

  @override
  String get undo => 'Вернуть';

  @override
  String get addExercise => 'Добавить упражнение';

  @override
  String get routineMissing => 'Программа не найдена';

  @override
  String get routineMissingDetail => 'Возможно, её удалили на другом экране.';

  @override
  String get noSectionsDetail =>
      'Добавьте раздел, чтобы начать собирать программу.';

  @override
  String get addSectionShort => 'Раздел';

  @override
  String totalTime(String time) {
    return 'Всего $time';
  }

  @override
  String get changeLength => 'Изменить длину';

  @override
  String get noExercises => 'Без упражнений: раздел идёт только по времени.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Рост темпа';

  @override
  String get slotHelp =>
      'Эти настройки действуют только в этом месте программы. Оставьте поле пустым, чтобы взять значение упражнения.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Не задано';

  @override
  String defaultValue(String value) {
    return 'По умолчанию: $value';
  }

  @override
  String get focusMinutes => 'Цель фокуса (минуты)';

  @override
  String get optional => 'Необязательно';

  @override
  String get tuning => 'Строй';

  @override
  String get tempoProgression => 'Постепенный рост темпа';

  @override
  String get tempoProgressionDetail =>
      'Поднимайте темп после нескольких чистых попыток';

  @override
  String get startBpm => 'Начальный BPM';

  @override
  String get increaseBy => 'Увеличивать на';

  @override
  String get afterClean => 'После стольких чистых попыток';

  @override
  String get save => 'Сохранить';

  @override
  String get yourExercises => 'Ваши упражнения';

  @override
  String get recentExercises => 'Недавние упражнения';

  @override
  String recentIn(String name) {
    return 'Недавние: $name';
  }

  @override
  String get allCategories => 'Все категории';

  @override
  String get searchHint => 'Найдите или введите что угодно…';

  @override
  String createNamed(String name) {
    return 'Создать «$name»';
  }

  @override
  String useAsSection(String name) {
    return 'Сделать $name разделом';
  }

  @override
  String get nothingMatches =>
      'Ничего не найдено. Введите название, чтобы создать своё.';

  @override
  String recommendedFor(String name) {
    return 'Рекомендуем: $name';
  }

  @override
  String get recommended => 'Рекомендуем';

  @override
  String get fromOther => 'Из других ваших занятий';

  @override
  String get showLess => 'Свернуть';

  @override
  String showAll(int n) {
    return 'Показать все $n';
  }

  @override
  String get back => 'Назад';

  @override
  String questionOf(int n, int total) {
    return 'Вопрос $n из $total';
  }

  @override
  String get seeDna => 'Показать мой Guitar DNA';

  @override
  String get q1 => 'Что бы вы хотели услышать о своей игре через три года?';

  @override
  String get q1Detail => 'Выберите то, от чего хочется взять гитару.';

  @override
  String get q2 => 'На какой гитаре вы играете?';

  @override
  String get q2Detail =>
      'Убирает то, что невозможно на вашей гитаре или вашей рукой. Можно пропустить.';

  @override
  String get q2With => 'Чем вы играете?';

  @override
  String get q7 => 'Что у вас уже получается чисто?';

  @override
  String get q7Detail =>
      'Отметьте всё подходящее. От этого зависит начальный темп. Можно пропустить.';

  @override
  String get noneYet => 'Пока ничего';

  @override
  String get q3 => 'Какие гитаристы вызывают у вас желание заниматься?';

  @override
  String q3Detail(int n) {
    return 'До $n. Нет в списке? Введите любое имя. Можно и пропустить.';
  }

  @override
  String get searchName => 'Найдите или введите имя';

  @override
  String addNamed(String name) {
    return 'Добавить «$name»';
  }

  @override
  String get chosen => 'Выбраны';

  @override
  String noneBuiltIn(String name) {
    return 'Такого имени в списке нет. Добавьте «$name» и расскажите, чем этот музыкант вас вдохновляет.';
  }

  @override
  String get q4 => 'Что вас в них цепляет?';

  @override
  String get q4Skipped =>
      'Вы не выбрали гитаристов, так что здесь отвечать не на что. Продолжайте.';

  @override
  String get q4Detail => 'Это важнее имени. Выберите всё, что подходит.';

  @override
  String get q4None => 'Выберите хотя бы одно, иначе программа не изменится.';

  @override
  String get q5 => 'Сколько длится реалистичное занятие?';

  @override
  String get q5Detail =>
      'Лучше честно, чем с размахом. Законченная программа ценнее брошенной.';

  @override
  String minutesShort(int n) {
    return '$n мин';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n часа',
      many: '$n часов',
      few: '$n часа',
      one: '$n час',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Дней в неделю';

  @override
  String get q6 => 'Где вы сейчас?';

  @override
  String get q6Detail => 'Это не уровень. Просто то, что вы сейчас чувствуете.';

  @override
  String get q8 => 'Что больше всего раздражает вас в своей игре?';

  @override
  String get q8Detail => 'Один ответ. Он много значит.';

  @override
  String get q9 => 'Какие музыкальные миры вас притягивают?';

  @override
  String get q9Detail =>
      'Сколько угодно или ни одного. Это симпатии, а не ярлыки: здесь ничто не решает, кто вы «есть».';

  @override
  String get q10 =>
      'Если бы за ночь можно было исправить что-то одно, что бы это было?';

  @override
  String get q10Detail => 'Самый весомый ответ во всей анкете.';

  @override
  String get feelNotes => 'Вы ещё ищете, где какие ноты.';

  @override
  String get feelShapes =>
      'Вы знаете позиции, но в музыку они пока не складываются.';

  @override
  String get feelHands => 'Руки работают. Фразы пока не поют.';

  @override
  String get feelRepeat => 'Каждое соло выходит похожим на прошлое.';

  @override
  String get feelStuck => 'Вы занимаетесь, а сдвигов будто нет.';

  @override
  String get yourDna => 'Ваш Guitar DNA';

  @override
  String get fineTuneOptional => 'Тонкая настройка (необязательно)';

  @override
  String get changeMyAnswers => 'Изменить мои ответы';

  @override
  String answerGuitar(String value) {
    return 'Гитара: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Чем играете: $value';
  }

  @override
  String answerWay(String value) {
    return 'Как вы занимаетесь: $value';
  }

  @override
  String answerProblem(String value) {
    return 'Что мешает: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'Впереди: $value';
  }

  @override
  String answerSong(String name) {
    return 'Песня: $name';
  }

  @override
  String get answerBreak => 'Руки: После перерыва';

  @override
  String get answerStretches => 'Руки: Без широких растяжек';

  @override
  String get yourPath => 'Ваш путь занятий';

  @override
  String shapedBy(String names) {
    return 'Влияние: $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня в неделю',
      many: '$days дней в неделю',
      few: '$days дня в неделю',
      one: '$days день в неделю',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Отбросить изменения?';

  @override
  String get fineTune => 'Тонкая настройка';

  @override
  String get wayQuestion => 'Как вы хотите заниматься?';

  @override
  String get wayDetail =>
      'Всё на этой странице необязательно. Меняются новые программы, а не сохранённые.';

  @override
  String get wayMix => 'Чередовать за меня';

  @override
  String get problemQuestion => 'Что обычно мешает?';

  @override
  String get comingUpQuestion => 'Впереди что-то намечается?';

  @override
  String get songQuestion => 'Какую песню вы учите?';

  @override
  String get songName => 'Название песни';

  @override
  String get handsQuestion => 'Как ваши руки?';

  @override
  String get handsBreak => 'Возвращаюсь после перерыва';

  @override
  String get handsStretches => 'Широкие растяжки мне мешают';

  @override
  String get handsPain =>
      'Если играть больно, остановитесь и спросите врача или преподавателя.';

  @override
  String get resetDnaTitle => 'Сбросить Guitar DNA?';

  @override
  String get resetDnaMessage =>
      'Ваши ответы будут забыты. Сохранённые программы и вся история останутся как есть.';

  @override
  String get reset => 'Сбросить';

  @override
  String get dnaUnanswered => 'Вы ещё не ответили на вопросы Guitar DNA.';

  @override
  String get dnaOptional =>
      'Необязательно. Без этого приложение работает точно так же.';

  @override
  String get answerQuestions => 'Ответить на вопросы';

  @override
  String get viewDna => 'Показать мой DNA';

  @override
  String get changeAnswers => 'Изменить мои ответы';

  @override
  String get anotherRoutine => 'Составить ещё одну программу';

  @override
  String get name => 'Название';

  @override
  String get nameRequired => 'Назовите программу';

  @override
  String get changeSection => 'Сменить раздел';

  @override
  String whyNamed(String name) {
    return 'Почему $name?';
  }

  @override
  String get addedYourself => 'Этот раздел добавили вы.';

  @override
  String get close => 'Закрыть';

  @override
  String get discardRoutine => 'Отбросить эту программу?';

  @override
  String get yourRoutine => 'Ваша программа';

  @override
  String get regenerate => 'Составить заново';

  @override
  String get nothingLeft => 'Ничего не осталось';

  @override
  String get nothingLeftDetail =>
      'Добавьте раздел или составьте программу заново по своим ответам.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n минуты',
      many: '$n минут',
      few: '$n минуты',
      one: '$n минута',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n минуты',
      many: '$n минут',
      few: '$n минуты',
      one: '$n минута',
    );
    return '$_temp0 · вы указали $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Переместить $name';
  }

  @override
  String get changeTopics => 'Сменить темы';

  @override
  String get whyThis => 'Почему это?';

  @override
  String get remove => 'Убрать';

  @override
  String get noTopics => 'Темы не выбраны';

  @override
  String get saving => 'Сохранение…';

  @override
  String get saveRoutine => 'Сохранить программу';

  @override
  String get shorter => 'Короче';

  @override
  String get longer => 'Длиннее';

  @override
  String get set => 'Задать';

  @override
  String get topics => 'Темы';

  @override
  String get done => 'Готово';

  @override
  String dnaSpoken(String levels) {
    return 'Ваш Guitar DNA. $levels';
  }

  @override
  String get history => 'История';

  @override
  String get historyLoading => 'Загрузка истории…';

  @override
  String get historyUnavailable => 'История недоступна';

  @override
  String get noSessions => 'Занятий пока нет';

  @override
  String get noSessionsDetail =>
      'Закончите занятие на вкладке «Занятия», и оно появится здесь.';

  @override
  String get olderSessions => 'Показать более ранние';

  @override
  String get sectionPractice => 'занятие по разделу';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n попытки',
      many: '$n попыток',
      few: '$n попытки',
      one: '$n попытка',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return 'пауза $n мин';
  }

  @override
  String get sessionNote => 'Заметка о занятии';

  @override
  String get sessionNoteAsk => 'Как прошло занятие?';

  @override
  String get detailAsk => 'Что вы отрабатывали?';

  @override
  String get observation => 'Наблюдение';

  @override
  String get observationAsk => 'Что вы заметили?';

  @override
  String get deleteObservation => 'Удалить наблюдение?';

  @override
  String get deleteObservationDetail =>
      'Наблюдение исчезнет из обзора. На ваши занятия это не влияет.';

  @override
  String get sessionReview => 'Обзор занятия';

  @override
  String get sessionMissing => 'Занятие не найдено';

  @override
  String get sessionMissingDetail => 'Это занятие больше недоступно.';

  @override
  String get sections => 'Разделы';

  @override
  String get nextTime => 'В следующий раз';

  @override
  String get notes => 'Заметки';

  @override
  String get observations => 'Наблюдения';

  @override
  String get addObservation => 'Добавить наблюдение';

  @override
  String overBy(String time) {
    return 'дольше на $time';
  }

  @override
  String get sectionPracticeOnly => 'Занятие по разделу, без попыток';

  @override
  String targetShort(String value) {
    return 'цель $value';
  }

  @override
  String get addDetail => 'Добавить подробности';

  @override
  String get editDetail => 'Изменить подробности';

  @override
  String get observe => 'Отметить';

  @override
  String atTarget(int bpm) {
    return 'Цель достигнута: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Можно переходить на $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n из $total чисто на $bpm BPM';
  }

  @override
  String get placementOnly => 'только в этом месте';

  @override
  String get addSessionNote => 'Добавьте заметку об этом занятии';

  @override
  String get discardSession => 'Отбросить это занятие?';

  @override
  String get discardSessionDetail =>
      'Оно не появится в истории. Отменить это нельзя.';

  @override
  String get interrupted => 'Ваше занятие прервалось';

  @override
  String get interruptedNotSaved =>
      'Не удалось сохранить это занятие. Оно всё ещё здесь.';

  @override
  String get saveAndFinish => 'Сохранить и закончить';

  @override
  String get interruptedLast => 'Прошлое занятие прервалось';

  @override
  String get interruptedUnreadable =>
      'Exercio не удалось прочитать сохранённое, поэтому продолжить нельзя. История не пострадала.';

  @override
  String get ok => 'ОК';

  @override
  String get ranLong => 'Занятие затянулось';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name: план $planned, на деле $actual.';
  }

  @override
  String get usePlanned => 'Взять время по плану';

  @override
  String get keepFull => 'Оставить всё время';

  @override
  String get addSectionFirst => 'Перед занятием добавьте раздел.';

  @override
  String get endSessionTitle => 'Закончить занятие?';

  @override
  String get endSessionDetail =>
      'Всё, что вы сделали, сохранится в истории. Продолжить это занятие будет нельзя.';

  @override
  String get endSession => 'Закончить занятие';

  @override
  String get sessionNotSaved => 'Не удалось сохранить это занятие.';

  @override
  String get pausedBig => 'ПАУЗА';

  @override
  String get breakNote =>
      'Пора на пятиминутный перерыв. Поставьте паузу и дайте рукам отдых.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Время раздела $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over сверх цели $time';
  }

  @override
  String ofTarget(String time) {
    return 'цель $time';
  }

  @override
  String focusNamed(String name) {
    return 'Фокус: $name';
  }

  @override
  String get sessionProgress => 'Ход занятия';

  @override
  String percentSpoken(int n) {
    return '$n процентов';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Раздел $n из $total';
  }

  @override
  String nextNamed(String name) {
    return 'Далее: $name';
  }

  @override
  String get nothingLost =>
      'Ничего не потеряно: ваше занятие всё ещё здесь. Попробуйте снова.';

  @override
  String get retryEnding => 'Попробовать закончить снова';

  @override
  String get finishingSession => 'Завершение занятия…';

  @override
  String get justPlay =>
      'Просто играйте. Нажмите «Далее», когда будете готовы.';

  @override
  String get exercises => 'Упражнения';

  @override
  String get startFocus => 'Начать фокус';

  @override
  String selectedNamed(String name) {
    return '$name, выбрано';
  }

  @override
  String targetReached(int bpm) {
    return 'Цель достигнута: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total чисто на $bpm · далее $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total чисто на $bpm BPM';
  }

  @override
  String get tempoDown => 'Уменьшить темп упражнения';

  @override
  String get exerciseTempo => 'Темп упражнения';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm удара в минуту',
      many: '$bpm ударов в минуту',
      few: '$bpm удара в минуту',
      one: '$bpm удар в минуту',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Увеличить темп упражнения';

  @override
  String targetTime(String time) {
    return 'цель $time';
  }

  @override
  String get finishFocus => 'Закончить фокус';

  @override
  String get howDidThatGo => 'Как получилось?';

  @override
  String get clean => 'Чисто';

  @override
  String get shaky => 'Неровно';

  @override
  String get failed => 'Не вышло';

  @override
  String get skip => 'Пропустить';

  @override
  String get quality => 'Качество';

  @override
  String get fatigue => 'Усталость';

  @override
  String get previous => 'Назад';

  @override
  String get resume => 'Продолжить';

  @override
  String get pause => 'Пауза';

  @override
  String get next => 'Далее';

  @override
  String get finishing => 'Завершение…';

  @override
  String get retryEnd => 'Попробовать закончить снова';

  @override
  String get beforeStart => 'Перед началом';

  @override
  String plannedTime(String time) {
    return 'по плану $time';
  }

  @override
  String get advanceAuto => 'Разделы сменяются сами';

  @override
  String get advanceManual => 'Разделы переключаете вы';

  @override
  String get startSession => 'Начать занятие';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения',
      many: '$n упражнений',
      few: '$n упражнения',
      one: '$n упражнение',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Занятие завершено';

  @override
  String get practised => 'Сыграно';

  @override
  String get paused => 'Пауза';

  @override
  String visitedOf(int n, int total) {
    return '$n из $total';
  }

  @override
  String get exerciseAttempts => 'Попытки упражнений';

  @override
  String get current => 'Сейчас';

  @override
  String get target => 'Цель';

  @override
  String get difficulty => 'Сложность';

  @override
  String cleanCount(int n) {
    return '$n чисто';
  }

  @override
  String get tempoHistory => 'История темпа';

  @override
  String get noTempo => 'Темп пока не записан';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n попытки',
      many: '$n попыток',
      few: '$n попытки',
      one: '$n попытка',
    );
    return '$_temp0, от $from до $to BPM';
  }

  @override
  String get metronome => 'Метроном';

  @override
  String get starting => 'Запуск…';

  @override
  String get couldntStart => 'Не запустился';

  @override
  String get metronomeTempo => 'Темп метронома';

  @override
  String get lockedFocus => 'Закрыто на время фокуса';

  @override
  String get metronomeDown => 'Уменьшить темп метронома';

  @override
  String get metronomeUp => 'Увеличить темп метронома';

  @override
  String useBpm(int bpm) {
    return 'Взять $bpm BPM';
  }

  @override
  String get off => 'Выкл.';

  @override
  String get language => 'Язык';

  @override
  String get languagePhone => 'Как на телефоне';

  @override
  String get languageNote =>
      'Что-то звучит неверно? Напишите нам через «Сообщить об ошибке» ниже.';

  @override
  String typeWord(String word) {
    return 'Введите $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Для подтверждения введите $word';
  }

  @override
  String get deleteWord => 'УДАЛИТЬ';

  @override
  String get updateToOpen => 'Обновите приложение, чтобы открыть их.';

  @override
  String hours(int n) {
    return '$n ч';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n часа',
      many: '$n часов',
      few: '$n часа',
      one: '$n час',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n минуты',
      many: '$n минут',
      few: '$n минуты',
      one: '$n минута',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n секунды',
      many: '$n секунд',
      few: '$n секунды',
      one: '$n секунда',
    );
    return '$_temp0';
  }

  @override
  String get buildUp =>
      'Подходите к этому постепенно. Прибавляйте примерно 10 минут в день.';

  @override
  String get dayOff => 'Оставьте один день в неделю свободным.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Ровный путь занятий.';

  @override
  String pathSummary(String names) {
    return 'Главное на этом пути: $names.';
  }

  @override
  String todayAt(String time) {
    return 'сегодня в $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'вчера в $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day в $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Начало с $bpm BPM';
  }

  @override
  String get sessions => 'Занятия';

  @override
  String get attempts => 'Попытки';

  @override
  String get playing => 'Играет';

  @override
  String get stop => 'Стоп';

  @override
  String get focus => 'Фокус';
}
