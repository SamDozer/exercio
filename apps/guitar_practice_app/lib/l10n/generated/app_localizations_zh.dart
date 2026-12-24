// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get failTitle => 'Exercio 无法打开你的练习数据';

  @override
  String get failRetry => '重试';

  @override
  String get failSaveCopy => '保存一份我的数据';

  @override
  String get reportBug => '报告问题';

  @override
  String get failCopied => '你的数据副本已保存。';

  @override
  String get failAction => '没有成功，什么都没有改变。';

  @override
  String get browserFailed => '无法打开浏览器。';

  @override
  String get failCopyNote =>
      '导入功能读不了这份副本。它用来保住你的数据，以便手动恢复。请不要把它附在问题报告里：报告是公开的，而副本里有你的笔记。';

  @override
  String get failNothingDeleted => '什么都没有删除。';

  @override
  String get failDontUninstall => '请不要卸载应用，否则数据会被清除。';

  @override
  String get systemFailed => '出了点问题，什么都没有改变。';

  @override
  String get exported => '你的数据已导出。';

  @override
  String get imported => '你的数据已导入。';

  @override
  String get importTitle => '全部替换？';

  @override
  String get importMessage => '备份会替换这部手机上的练习计划、历史和设置。此操作无法撤销。';

  @override
  String get importConfirm => '替换';

  @override
  String get wipeTitle => '全部删除？';

  @override
  String get wipeMessage => '这会清除这部手机上的所有计划、练习、练习记录和设置，无法撤销。如果以后可能用到，请先导出数据。';

  @override
  String get continueLabel => '继续';

  @override
  String get areYouSure => '确定吗？';

  @override
  String get deleteEverything => '全部删除';

  @override
  String get wiped => '已全部删除。';

  @override
  String get about => '关于';

  @override
  String get whatsNew => '新功能';

  @override
  String get enjoying => '喜欢这个应用吗？';

  @override
  String get exportData => '导出数据';

  @override
  String get importData => '导入数据';

  @override
  String versionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get aboutText => '离线也能用的吉他练习应用。免费开源，无需账号，没有广告。';

  @override
  String get sourceCode => '源代码';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get licences => '开源许可';

  @override
  String get settings => '设置';

  @override
  String get settingsLoading => '正在加载设置…';

  @override
  String get theme => '主题';

  @override
  String get practiceFields => '练习信息';

  @override
  String get metronomeSound => '节拍器音色';

  @override
  String get practice => '练习';

  @override
  String get system => '系统';

  @override
  String get tempo => '速度设定';

  @override
  String get targetBpm => '目标 BPM';

  @override
  String get currentBpm => '当前 BPM';

  @override
  String get progressGraph => '进度图';

  @override
  String get streak => '连续次数';

  @override
  String get exerciseInfo => '练习说明';

  @override
  String get techniquesTrained => '训练的技巧';

  @override
  String get afterPractice => '练习之后';

  @override
  String get fatigueRating => '疲劳评分';

  @override
  String get qualityScore => '质量评分';

  @override
  String get outcomeRating => '干净 / 不稳 / 失败';

  @override
  String get outcomeNote => '速度进阶依据“干净 / 不稳 / 失败”的评分。关闭后，每次尝试都不评分，速度也不会提升。';

  @override
  String get hidingNote => '隐藏某项信息绝不会删除你已经记录的内容。';

  @override
  String get preview => '试听';

  @override
  String get packNote => '下次启动节拍器时生效。';

  @override
  String get sectionCompletion => '段落结束时';

  @override
  String get manual => '手动';

  @override
  String get manualDetail => '提示音响起，计时继续，由你点“下一个”。';

  @override
  String get autoAdvance => '自动前进';

  @override
  String get autoAdvanceDetail => '到达目标就前进，但绝不打断正在进行的尝试。';

  @override
  String get on => '开';

  @override
  String get needsPermission => '需要权限';

  @override
  String get notAvailable => '此设备不支持';

  @override
  String get backgroundCues => '后台提示音';

  @override
  String get backgroundCuesOn => '锁屏时也会响起段落和专注目标的提示音。';

  @override
  String get backgroundCuesOff =>
      '请允许精确闹钟，这样锁屏时也能听到段落和专注目标的提示音。否则，除非节拍器在响，锁屏时可能没有声音。两种情况下都能正常练习。';

  @override
  String get backgroundCuesEnable => '开启后台提示音';

  @override
  String get suggestBreaks => '建议休息';

  @override
  String get suggestBreaksDetail =>
      '连续练习 45 分钟后显示一行安静的提示；如果你在 Guitar DNA 里提到过手的情况，则为 25 分钟。它绝不会停止计时。';

  @override
  String get keepAwake => '练习时保持屏幕常亮';

  @override
  String get keepAwakeDetail => '仅在练习进行时有效，不影响计时和声音。';

  @override
  String get newRoutine => '新建计划';

  @override
  String get buildRoutine => '帮我制定计划';

  @override
  String get buildRoutineDetail => '回答几个问题，得到按你的答案制定的计划。';

  @override
  String get createManually => '自己创建';

  @override
  String get createManuallyDetail => '从空白计划开始。';

  @override
  String get routineName => '计划名称';

  @override
  String get create => '创建';

  @override
  String get renameRoutine => '重命名计划';

  @override
  String get deleteRoutineTitle => '删除计划？';

  @override
  String deleteRoutineMessage(String name) {
    return '“$name”将从你的计划中移除。';
  }

  @override
  String get routines => '计划';

  @override
  String get somethingWrong => '出了点问题';

  @override
  String get noRoutines => '还没有计划';

  @override
  String get noRoutinesDetail => '创建一个计划来分配你的练习时间。';

  @override
  String get addRoutine => '练习计划';

  @override
  String get needHelp => '需要帮忙制定计划吗？';

  @override
  String get needHelpDetail => '回答几个问题，得到一个围绕你真正想弹的内容的计划。';

  @override
  String get noSections => '还没有段落';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个段落',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => '开始练习';

  @override
  String get rename => '重命名';

  @override
  String get delete => '删除';

  @override
  String get discard => '放弃';

  @override
  String get keepEditing => '继续编辑';

  @override
  String get discardTyped => '放弃输入的内容？';

  @override
  String get cancel => '取消';

  @override
  String get addSection => '添加段落';

  @override
  String placementAddTo(String name) {
    return '添加到“$name”';
  }

  @override
  String get placementAddToDetail => '保留现有段落';

  @override
  String placementBoth(String section, String exercise) {
    return '段落：$section，练习：$exercise';
  }

  @override
  String placementAnother(String name) {
    return '再建一个“$name”段落';
  }

  @override
  String get placementBothDetail => '用类别作为段落';

  @override
  String placementTopic(String name) {
    return '把“$name”作为段落';
  }

  @override
  String get placementTopicDetail => '主题本身成为段落';

  @override
  String get howLong => '多长时间？';

  @override
  String get minutes => '分钟';

  @override
  String get add => '添加';

  @override
  String get renameSection => '重命名段落';

  @override
  String get sectionName => '段落名称';

  @override
  String get sectionLength => '段落时长';

  @override
  String get deleteSectionTitle => '删除段落？';

  @override
  String deleteSectionMessage(String name) {
    return '“$name”和其中的练习将从此计划中移除。';
  }

  @override
  String removedName(String name) {
    return '已移除 $name';
  }

  @override
  String get undo => '撤销';

  @override
  String get addExercise => '添加练习';

  @override
  String get routineMissing => '找不到计划';

  @override
  String get routineMissingDetail => '它可能已在其他页面被删除。';

  @override
  String get noSectionsDetail => '添加一个段落，开始搭建这个计划。';

  @override
  String get addSectionShort => '段落';

  @override
  String totalTime(String time) {
    return '共 $time';
  }

  @override
  String get changeLength => '更改时长';

  @override
  String get noExercises => '没有练习，此段落只按时间进行。';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => '进阶';

  @override
  String get slotHelp => '这里的设置只对计划中的这个位置有效。留空则使用练习本身的数值。';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => '未设置';

  @override
  String defaultValue(String value) {
    return '默认：$value';
  }

  @override
  String get focusMinutes => '专注目标（分钟）';

  @override
  String get optional => '可选';

  @override
  String get tuning => '调弦';

  @override
  String get tempoProgression => '速度进阶';

  @override
  String get tempoProgressionDetail => '通过多次干净的尝试逐步提速';

  @override
  String get startBpm => '起始 BPM';

  @override
  String get increaseBy => '每次增加';

  @override
  String get afterClean => '需要的干净次数';

  @override
  String get save => '保存';

  @override
  String get yourExercises => '你的练习';

  @override
  String get recentExercises => '最近的练习';

  @override
  String recentIn(String name) {
    return '$name中最近使用的';
  }

  @override
  String get allCategories => '所有类别';

  @override
  String get searchHint => '搜索或输入任意内容…';

  @override
  String createNamed(String name) {
    return '创建“$name”';
  }

  @override
  String useAsSection(String name) {
    return '把$name作为段落';
  }

  @override
  String get nothingMatches => '没有结果。输入名称来创建自己的练习。';

  @override
  String recommendedFor(String name) {
    return '为$name推荐';
  }

  @override
  String get recommended => '推荐';

  @override
  String get fromOther => '来自你的其他练习';

  @override
  String get showLess => '收起';

  @override
  String showAll(int n) {
    return '显示全部 $n 项';
  }

  @override
  String get back => '返回';

  @override
  String questionOf(int n, int total) {
    return '第 $n 题，共 $total 题';
  }

  @override
  String get seeDna => '查看我的 Guitar DNA';

  @override
  String get q1 => '三年后，你希望别人怎么评价你的演奏？';

  @override
  String get q1Detail => '选那个让你立刻想拿起吉他的。';

  @override
  String get q2 => '你弹哪种吉他？';

  @override
  String get q2Detail => '会略去你的吉他或手做不到的内容。可以跳过。';

  @override
  String get q2With => '你用什么弹？';

  @override
  String get q7 => '哪些你已经能弹干净？';

  @override
  String get q7Detail => '符合的都勾上。它决定起始速度。可以跳过。';

  @override
  String get noneYet => '目前都还不行';

  @override
  String get q3 => '哪些吉他手让你想练琴？';

  @override
  String q3Detail(int n) {
    return '最多 $n 位。列表里没有？可以输入任何名字，也可以跳过。';
  }

  @override
  String get searchName => '搜索或输入名字';

  @override
  String addNamed(String name) {
    return '添加“$name”';
  }

  @override
  String get chosen => '已选';

  @override
  String noneBuiltIn(String name) {
    return '列表里没有这个名字。添加“$name”，再告诉我们哪些方面启发了你。';
  }

  @override
  String get q4 => '他们的哪些方面吸引你？';

  @override
  String get q4Skipped => '你没有选择吉他手，所以这里不用回答，继续就好。';

  @override
  String get q4Detail => '这比名字更重要。符合的都选上。';

  @override
  String get q4None => '至少选一项，否则计划不会有变化。';

  @override
  String get q5 => '一次练习实际能有多长？';

  @override
  String get q5Detail => '诚实胜过雄心。能完成的计划比半途而废的更有价值。';

  @override
  String minutesShort(int n) {
    return '$n 分钟';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 小时',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => '每周天数';

  @override
  String get q6 => '你现在处在什么阶段？';

  @override
  String get q6Detail => '这不是等级，只是你此刻的感觉。';

  @override
  String get q8 => '你的演奏中最让你烦恼的是什么？';

  @override
  String get q8Detail => '只选一个，它的分量很重。';

  @override
  String get q9 => '哪些音乐世界吸引你？';

  @override
  String get q9Detail => '想选多少都行，也可以不选。这些是喜好，不是标签：这里没有什么能决定你“是”什么。';

  @override
  String get q10 => '如果一夜之间能解决一件事，你选哪件？';

  @override
  String get q10Detail => '整份问卷中分量最重的答案。';

  @override
  String get feelNotes => '你还在找音的位置。';

  @override
  String get feelShapes => '你知道指型，但它们还没和音乐连起来。';

  @override
  String get feelHands => '手没问题，乐句还不会歌唱。';

  @override
  String get feelRepeat => '每段独奏最后都像上一段。';

  @override
  String get feelStuck => '你在练，却感觉没有进展。';

  @override
  String get yourDna => '你的 Guitar DNA';

  @override
  String get fineTuneOptional => '微调（可选）';

  @override
  String get changeMyAnswers => '修改我的答案';

  @override
  String answerGuitar(String value) {
    return '吉他：$value';
  }

  @override
  String answerPlayedWith(String value) {
    return '弹奏工具：$value';
  }

  @override
  String answerWay(String value) {
    return '你的练习方式：$value';
  }

  @override
  String answerProblem(String value) {
    return '常见问题：$value';
  }

  @override
  String answerComingUp(String value) {
    return '即将到来：$value';
  }

  @override
  String answerSong(String name) {
    return '曲子：$name';
  }

  @override
  String get answerBreak => '手：停练后回归';

  @override
  String get answerStretches => '手：不做大跨度伸展';

  @override
  String get yourPath => '你的练习路线';

  @override
  String shapedBy(String names) {
    return '灵感来自 $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '每周 $days 天',
    );
    return '$_temp0、$_temp1';
  }

  @override
  String get discardChanges => '放弃更改？';

  @override
  String get fineTune => '微调';

  @override
  String get wayQuestion => '你想怎么练？';

  @override
  String get wayDetail => '本页内容都是可选的。它只影响新计划，不影响已保存的计划。';

  @override
  String get wayMix => '帮我轮换搭配';

  @override
  String get problemQuestion => '通常哪里会出问题？';

  @override
  String get comingUpQuestion => '最近有什么安排吗？';

  @override
  String get songQuestion => '你在学哪首歌？';

  @override
  String get songName => '歌名';

  @override
  String get handsQuestion => '你的手怎么样？';

  @override
  String get handsBreak => '我停了一阵子，刚回来';

  @override
  String get handsStretches => '大跨度伸展让我不舒服';

  @override
  String get handsPain => '如果弹琴会痛，请停下来，咨询医生或老师。';

  @override
  String get resetDnaTitle => '重置 Guitar DNA？';

  @override
  String get resetDnaMessage => '你的答案会被清除。已保存的计划和所有历史保持不变。';

  @override
  String get reset => '重置';

  @override
  String get dnaUnanswered => '你还没有回答 Guitar DNA 的问题。';

  @override
  String get dnaOptional => '可选。没有它，应用照样正常使用。';

  @override
  String get answerQuestions => '回答问题';

  @override
  String get viewDna => '查看我的 DNA';

  @override
  String get changeAnswers => '修改我的答案';

  @override
  String get anotherRoutine => '再生成一个计划';

  @override
  String get name => '名称';

  @override
  String get nameRequired => '给计划起个名字';

  @override
  String get changeSection => '更换段落';

  @override
  String whyNamed(String name) {
    return '为什么是$name？';
  }

  @override
  String get addedYourself => '这个段落是你自己添加的。';

  @override
  String get close => '关闭';

  @override
  String get discardRoutine => '放弃这个计划？';

  @override
  String get yourRoutine => '你的计划';

  @override
  String get regenerate => '重新生成';

  @override
  String get nothingLeft => '什么都不剩了';

  @override
  String get nothingLeftDetail => '添加一个段落，或根据你的答案重新生成。';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 分钟',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 分钟',
    );
    return '$_temp0 · 你说的是$asked';
  }

  @override
  String reorderNamed(String name) {
    return '移动$name';
  }

  @override
  String get changeTopics => '更改主题';

  @override
  String get whyThis => '为什么是这个？';

  @override
  String get remove => '移除';

  @override
  String get noTopics => '未选择主题';

  @override
  String get saving => '正在保存…';

  @override
  String get saveRoutine => '保存计划';

  @override
  String get shorter => '缩短';

  @override
  String get longer => '延长';

  @override
  String get set => '设定';

  @override
  String get topics => '主题';

  @override
  String get done => '完成';

  @override
  String dnaSpoken(String levels) {
    return '你的 Guitar DNA。$levels';
  }

  @override
  String get history => '历史';

  @override
  String get historyLoading => '正在加载历史…';

  @override
  String get historyUnavailable => '历史不可用';

  @override
  String get noSessions => '还没有练习记录';

  @override
  String get noSessionsDetail => '在“练习”标签页完成一次练习，它就会出现在这里。';

  @override
  String get olderSessions => '显示更早的记录';

  @override
  String get sectionPractice => '段落练习';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次尝试',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '暂停 $n 分钟';
  }

  @override
  String get sessionNote => '练习笔记';

  @override
  String get sessionNoteAsk => '这次练得怎么样？';

  @override
  String get detailAsk => '你练了什么？';

  @override
  String get observation => '观察';

  @override
  String get observationAsk => '你注意到了什么？';

  @override
  String get deleteObservation => '删除这条观察？';

  @override
  String get deleteObservationDetail => '这条观察会从回顾中移除，你练过的内容不受影响。';

  @override
  String get sessionReview => '练习回顾';

  @override
  String get sessionMissing => '找不到练习记录';

  @override
  String get sessionMissingDetail => '这条练习记录已不可用。';

  @override
  String get sections => '段落';

  @override
  String get nextTime => '下一次';

  @override
  String get notes => '笔记';

  @override
  String get observations => '观察';

  @override
  String get addObservation => '添加观察';

  @override
  String overBy(String time) {
    return '超出 $time';
  }

  @override
  String get sectionPracticeOnly => '段落练习，没有练习尝试';

  @override
  String targetShort(String value) {
    return '目标 $value';
  }

  @override
  String get addDetail => '添加详情';

  @override
  String get editDetail => '编辑详情';

  @override
  String get observe => '记录观察';

  @override
  String atTarget(int bpm) {
    return '已达目标：$bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return '可以提到 $bpm BPM 了';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$bpm BPM 下 $total 次中有 $n 次干净';
  }

  @override
  String get placementOnly => '仅限此处';

  @override
  String get addSessionNote => '为这次练习写点笔记';

  @override
  String get discardSession => '放弃这次练习？';

  @override
  String get discardSessionDetail => '其中的内容不会出现在历史里。此操作无法撤销。';

  @override
  String get interrupted => '你的练习被中断了';

  @override
  String get interruptedNotSaved => '无法保存这次练习。它还在这里。';

  @override
  String get saveAndFinish => '保存并结束';

  @override
  String get interruptedLast => '你上次的练习被中断了';

  @override
  String get interruptedUnreadable => 'Exercio 读不出保存的内容，所以无法继续。你的历史不受影响。';

  @override
  String get ok => '好';

  @override
  String get ranLong => '这次练习时间很长';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name计划 $planned，实际用了 $actual。';
  }

  @override
  String get usePlanned => '按计划时间记录';

  @override
  String get keepFull => '保留全部时间';

  @override
  String get addSectionFirst => '练习前请先添加一个段落。';

  @override
  String get endSessionTitle => '结束这次练习？';

  @override
  String get endSessionDetail => '到目前为止练过的内容都会保存到历史。结束后无法继续。';

  @override
  String get endSession => '结束练习';

  @override
  String get sessionNotSaved => '无法保存这次练习。';

  @override
  String get pausedBig => '已暂停';

  @override
  String get breakNote => '该休息五分钟了。暂停一下，让手歇一歇。';

  @override
  String sectionTimeSpoken(String time) {
    return '段落时间 $time';
  }

  @override
  String overTarget(String over, String time) {
    return '超出 $time 目标 $over';
  }

  @override
  String ofTarget(String time) {
    return '目标 $time';
  }

  @override
  String focusNamed(String name) {
    return '专注：$name';
  }

  @override
  String get sessionProgress => '练习进度';

  @override
  String percentSpoken(int n) {
    return '百分之 $n';
  }

  @override
  String sectionOf(int n, int total) {
    return '第 $n 段，共 $total 段';
  }

  @override
  String nextNamed(String name) {
    return '接下来：$name';
  }

  @override
  String get nothingLost => '什么都没丢，你的练习还在这里。请重试。';

  @override
  String get retryEnding => '再次尝试结束';

  @override
  String get finishingSession => '正在结束练习…';

  @override
  String get justPlay => '尽管弹吧。想继续时点“下一个”。';

  @override
  String get exercises => '练习列表';

  @override
  String get startFocus => '开始专注';

  @override
  String selectedNamed(String name) {
    return '$name，已选中';
  }

  @override
  String targetReached(int bpm) {
    return '达到目标：$bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$bpm 下 $n/$total 干净 · 接着 $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$bpm BPM 下 $n/$total 干净';
  }

  @override
  String get tempoDown => '降低练习速度';

  @override
  String get exerciseTempo => '练习速度';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '每分钟 $bpm 拍',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => '提高练习速度';

  @override
  String targetTime(String time) {
    return '目标 $time';
  }

  @override
  String get finishFocus => '结束专注';

  @override
  String get howDidThatGo => '感觉怎么样？';

  @override
  String get clean => '干净';

  @override
  String get shaky => '不稳';

  @override
  String get failed => '失败';

  @override
  String get skip => '跳过';

  @override
  String get quality => '质量';

  @override
  String get fatigue => '疲劳';

  @override
  String get previous => '上一个';

  @override
  String get resume => '继续练习';

  @override
  String get pause => '暂停';

  @override
  String get next => '下一个';

  @override
  String get finishing => '正在结束…';

  @override
  String get retryEnd => '再次尝试结束';

  @override
  String get beforeStart => '开始之前';

  @override
  String plannedTime(String time) {
    return '计划 $time';
  }

  @override
  String get advanceAuto => '段落会自动前进';

  @override
  String get advanceManual => '段落由你手动切换';

  @override
  String get startSession => '开始本次练习';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个练习',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => '练习完成';

  @override
  String get practised => '已练习';

  @override
  String get paused => '暂停时间';

  @override
  String visitedOf(int n, int total) {
    return '$total 中的 $n';
  }

  @override
  String get exerciseAttempts => '练习尝试';

  @override
  String get current => '当前';

  @override
  String get target => '目标';

  @override
  String get difficulty => '难度';

  @override
  String cleanCount(int n) {
    return '$n 次干净';
  }

  @override
  String get tempoHistory => '速度历史';

  @override
  String get noTempo => '还没有记录速度';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次尝试',
    );
    return '$_temp0、$from 到 $to BPM';
  }

  @override
  String get metronome => '节拍器';

  @override
  String get starting => '正在启动…';

  @override
  String get couldntStart => '无法启动';

  @override
  String get metronomeTempo => '节拍器速度';

  @override
  String get lockedFocus => '专注期间锁定';

  @override
  String get metronomeDown => '降低节拍器速度';

  @override
  String get metronomeUp => '提高节拍器速度';

  @override
  String useBpm(int bpm) {
    return '使用 $bpm BPM';
  }

  @override
  String get off => '关';

  @override
  String get language => '语言';

  @override
  String get languagePhone => '跟随手机';

  @override
  String get languageNote => '有翻译不对的地方？用下面的“报告问题”告诉我们。';

  @override
  String typeWord(String word) {
    return '输入$word';
  }

  @override
  String typeWordConfirm(String word) {
    return '输入$word以确认';
  }

  @override
  String get deleteWord => '删除';

  @override
  String get updateToOpen => '请更新应用后再打开。';

  @override
  String hours(int n) {
    return '$n 小时';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 小时',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 分钟',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 秒',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => '慢慢加上去，每天大约增加 10 分钟。';

  @override
  String get dayOff => '每周留一天休息。';

  @override
  String get listComma => '、';

  @override
  String get pathBalanced => '一条均衡的练习路线。';

  @override
  String pathSummary(String names) {
    return '这条路线侧重：$names。';
  }

  @override
  String todayAt(String time) {
    return '今天 $time';
  }

  @override
  String yesterdayAt(String time) {
    return '昨天 $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day $time';
  }

  @override
  String startsAt(int bpm) {
    return '从 $bpm BPM 开始';
  }

  @override
  String get sessions => '练习次数';

  @override
  String get attempts => '尝试次数';

  @override
  String get playing => '播放中';

  @override
  String get stop => '停止';

  @override
  String get focus => '专注';
}
