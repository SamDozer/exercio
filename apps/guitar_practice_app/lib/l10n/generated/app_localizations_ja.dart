// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get failTitle => 'Exercioは練習データを開けませんでした';

  @override
  String get failRetry => 'もう一度試す';

  @override
  String get failSaveCopy => 'データのコピーを保存';

  @override
  String get reportBug => '不具合を報告';

  @override
  String get failCopied => 'データのコピーを保存しました。';

  @override
  String get failAction => 'うまくいきませんでした。何も変わっていません。';

  @override
  String get browserFailed => 'ブラウザを開けませんでした。';

  @override
  String get failCopyNote =>
      'このコピーはインポートでは読み込めません。手作業で復元できるようにデータを保管するためのものです。不具合の報告には添付しないでください。報告は公開され、コピーにはあなたのメモが含まれます。';

  @override
  String get failNothingDeleted => '何も削除されていません。';

  @override
  String get failDontUninstall => 'アプリをアンインストールしないでください。データが消えてしまいます。';

  @override
  String get systemFailed => '問題が発生しました。何も変わっていません。';

  @override
  String get exported => 'データをエクスポートしました。';

  @override
  String get imported => 'データをインポートしました。';

  @override
  String get importTitle => 'すべて置き換えますか？';

  @override
  String get importMessage => 'このスマホのメニュー、履歴、設定がバックアップの内容に置き換わります。元に戻せません。';

  @override
  String get importConfirm => '置き換える';

  @override
  String get wipeTitle => 'すべて削除しますか？';

  @override
  String get wipeMessage =>
      'このスマホのメニュー、エクササイズ、セッション、設定がすべて消えます。元に戻せません。必要になりそうなら、先にデータをエクスポートしてください。';

  @override
  String get continueLabel => '続ける';

  @override
  String get areYouSure => '本当によろしいですか？';

  @override
  String get deleteEverything => 'すべて削除';

  @override
  String get wiped => 'すべて削除しました。';

  @override
  String get about => 'このアプリについて';

  @override
  String get whatsNew => '新機能';

  @override
  String get enjoying => 'アプリは気に入りましたか？';

  @override
  String get exportData => 'データをエクスポート';

  @override
  String get importData => 'データをインポート';

  @override
  String versionLabel(String version) {
    return 'バージョン $version';
  }

  @override
  String get aboutText => 'オフラインで使えるギター練習アプリ。無料のオープンソースで、アカウントも広告もありません。';

  @override
  String get sourceCode => 'ソースコード';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get licences => 'オープンソースライセンス';

  @override
  String get settings => '設定';

  @override
  String get settingsLoading => '設定を読み込み中…';

  @override
  String get theme => 'テーマ';

  @override
  String get practiceFields => '練習中の表示';

  @override
  String get metronomeSound => 'メトロノームの音';

  @override
  String get practice => '練習';

  @override
  String get system => 'システム';

  @override
  String get tempo => 'テンポ';

  @override
  String get targetBpm => '目標BPM';

  @override
  String get currentBpm => '現在のBPM';

  @override
  String get progressGraph => '進歩のグラフ';

  @override
  String get streak => '連続回数';

  @override
  String get exerciseInfo => 'エクササイズの情報';

  @override
  String get techniquesTrained => '鍛えるテクニック';

  @override
  String get afterPractice => '練習のあと';

  @override
  String get fatigueRating => '疲れの評価';

  @override
  String get qualityScore => '質の評価';

  @override
  String get outcomeRating => 'きれい / 不安定 / 失敗';

  @override
  String get outcomeNote =>
      'テンポアップは「きれい / 不安定 / 失敗」の評価で進みます。オフにすると評価されず、テンポも上がりません。';

  @override
  String get hidingNote => '表示を隠しても、記録済みの内容は消えません。';

  @override
  String get preview => '試聴';

  @override
  String get packNote => '次にメトロノームを始めたときから変わります。';

  @override
  String get sectionCompletion => 'セクションの終わり';

  @override
  String get manual => '手動';

  @override
  String get manualDetail => '合図が鳴り、時間は進み続けます。自分で「次へ」を押します。';

  @override
  String get autoAdvance => '自動で進む';

  @override
  String get autoAdvanceDetail => '目標に達すると進みますが、途中の挑戦を中断することはありません。';

  @override
  String get on => 'オン';

  @override
  String get needsPermission => '許可が必要';

  @override
  String get notAvailable => 'この端末では使えません';

  @override
  String get backgroundCues => 'バックグラウンドの合図';

  @override
  String get backgroundCuesOn => '画面がロック中でも、セクションとフォーカスの目標の音が鳴ります。';

  @override
  String get backgroundCuesOff =>
      '画面がロック中でもセクションとフォーカスの目標の音が鳴るように、正確なアラームを許可してください。許可がないと、メトロノームが鳴っていないロック画面では音が出ないことがあります。練習はどちらでもできます。';

  @override
  String get backgroundCuesEnable => 'バックグラウンドの合図をオンにする';

  @override
  String get suggestBreaks => '休憩をすすめる';

  @override
  String get suggestBreaksDetail =>
      '休まず45分たつと控えめに1行だけ表示します。Guitar DNAで手のことを伝えた場合は25分です。時間が止まることはありません。';

  @override
  String get keepAwake => '練習中は画面をつけたままにする';

  @override
  String get keepAwakeDetail => 'セッション中だけです。時間と音には影響しません。';

  @override
  String get newRoutine => '新しいメニュー';

  @override
  String get buildRoutine => 'メニューを作ってもらう';

  @override
  String get buildRoutineDetail => 'いくつかの質問に答えると、それに合わせたメニューができます。';

  @override
  String get createManually => '自分で作る';

  @override
  String get createManuallyDetail => '空のメニューから始めます。';

  @override
  String get routineName => 'メニュー名';

  @override
  String get create => '作成';

  @override
  String get renameRoutine => 'メニュー名を変更';

  @override
  String get deleteRoutineTitle => 'メニューを削除しますか？';

  @override
  String deleteRoutineMessage(String name) {
    return '「$name」をメニューから削除します。';
  }

  @override
  String get routines => 'メニュー';

  @override
  String get somethingWrong => '問題が発生しました';

  @override
  String get noRoutines => 'まだメニューがありません';

  @override
  String get noRoutinesDetail => 'メニューを作って練習時間を分けましょう。';

  @override
  String get addRoutine => '練習メニュー';

  @override
  String get needHelp => 'メニュー作りを手伝いましょうか？';

  @override
  String get needHelpDetail => 'いくつかの質問に答えると、本当に弾きたいものに合わせたメニューができます。';

  @override
  String get noSections => 'まだセクションがありません';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nセクション',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => '練習を始める';

  @override
  String get rename => '名前を変更';

  @override
  String get delete => '削除';

  @override
  String get discard => '破棄';

  @override
  String get keepEditing => '編集を続ける';

  @override
  String get discardTyped => '入力した内容を破棄しますか？';

  @override
  String get cancel => 'キャンセル';

  @override
  String get addSection => 'セクションを追加';

  @override
  String placementAddTo(String name) {
    return '「$name」に追加';
  }

  @override
  String get placementAddToDetail => '今あるセクションを使います';

  @override
  String placementBoth(String section, String exercise) {
    return 'セクション：$section、エクササイズ：$exercise';
  }

  @override
  String placementAnother(String name) {
    return '「$name」セクションをもう1つ作る';
  }

  @override
  String get placementBothDetail => 'カテゴリーをセクションにします';

  @override
  String placementTopic(String name) {
    return '「$name」をセクションにする';
  }

  @override
  String get placementTopicDetail => 'トピックがそのままセクションになります';

  @override
  String get howLong => 'どのくらい？';

  @override
  String get minutes => '分';

  @override
  String get add => '追加';

  @override
  String get renameSection => 'セクション名を変更';

  @override
  String get sectionName => 'セクション名';

  @override
  String get sectionLength => 'セクションの長さ';

  @override
  String get deleteSectionTitle => 'セクションを削除しますか？';

  @override
  String deleteSectionMessage(String name) {
    return '「$name」とそのエクササイズをこのメニューから削除します。';
  }

  @override
  String removedName(String name) {
    return '$nameを削除しました';
  }

  @override
  String get undo => '元に戻す';

  @override
  String get addExercise => 'エクササイズを追加';

  @override
  String get routineMissing => 'メニューが見つかりません';

  @override
  String get routineMissingDetail => '別の画面で削除された可能性があります。';

  @override
  String get noSectionsDetail => 'セクションを追加して、このメニューを組み立てましょう。';

  @override
  String get addSectionShort => 'セクション';

  @override
  String totalTime(String time) {
    return '合計 $time';
  }

  @override
  String get changeLength => '長さを変更';

  @override
  String get noExercises => 'エクササイズなし。このセクションは時間だけで進みます。';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'ステップアップ';

  @override
  String get slotHelp => 'ここでの設定は、メニューのこの場所だけに使われます。空欄にするとエクササイズの値を使います。';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => '未設定';

  @override
  String defaultValue(String value) {
    return '標準：$value';
  }

  @override
  String get focusMinutes => 'フォーカスの目標（分）';

  @override
  String get optional => '任意';

  @override
  String get tuning => 'チューニング';

  @override
  String get tempoProgression => 'テンポアップ';

  @override
  String get tempoProgressionDetail => 'きれいに弾けた回数に応じてテンポを上げます';

  @override
  String get startBpm => '開始BPM';

  @override
  String get increaseBy => '上げる幅';

  @override
  String get afterClean => 'きれいに弾けた回数がこれに達したら';

  @override
  String get save => '保存';

  @override
  String get yourExercises => '自分のエクササイズ';

  @override
  String get recentExercises => '最近のエクササイズ';

  @override
  String recentIn(String name) {
    return '$nameで最近使ったもの';
  }

  @override
  String get allCategories => 'すべてのカテゴリー';

  @override
  String get searchHint => '検索、または自由に入力…';

  @override
  String createNamed(String name) {
    return '「$name」を作成';
  }

  @override
  String useAsSection(String name) {
    return '$nameをセクションにする';
  }

  @override
  String get nothingMatches => '見つかりません。名前を入力すると自分用に作れます。';

  @override
  String recommendedFor(String name) {
    return '$nameにおすすめ';
  }

  @override
  String get recommended => 'おすすめ';

  @override
  String get fromOther => 'ほかの練習から';

  @override
  String get showLess => '表示を減らす';

  @override
  String showAll(int n) {
    return '$n件すべて表示';
  }

  @override
  String get back => '戻る';

  @override
  String questionOf(int n, int total) {
    return '質問 $n / $total';
  }

  @override
  String get seeDna => '自分のGuitar DNAを見る';

  @override
  String get q1 => '3年後、自分の演奏についてどう言われたいですか？';

  @override
  String get q1Detail => '今すぐギターを手に取りたくなるものを選んでください。';

  @override
  String get q2 => 'どのギターを弾きますか？';

  @override
  String get q2Detail => 'ギターや手の都合でできないことを省きます。スキップできます。';

  @override
  String get q2With => '何で弾きますか？';

  @override
  String get q7 => 'すでにきれいに弾けるものは？';

  @override
  String get q7Detail => '当てはまるものをすべて選んでください。開始テンポが決まります。スキップできます。';

  @override
  String get noneYet => 'まだどれも弾けない';

  @override
  String get q3 => '練習したくなるギタリストは誰ですか？';

  @override
  String q3Detail(int n) {
    return '$n人まで。リストにいなければ、名前を自由に入力できます。スキップもできます。';
  }

  @override
  String get searchName => '名前を検索または入力';

  @override
  String addNamed(String name) {
    return '「$name」を追加';
  }

  @override
  String get chosen => '選択中';

  @override
  String noneBuiltIn(String name) {
    return 'この名前はリストにありません。「$name」を追加して、どこに刺激を受けるか教えてください。';
  }

  @override
  String get q4 => 'どんなところに惹かれますか？';

  @override
  String get q4Skipped => 'ギタリストを選んでいないので、ここで答えることはありません。先へ進んでください。';

  @override
  String get q4Detail => '名前よりも大切な質問です。当てはまるものをすべて選んでください。';

  @override
  String get q4None => '1つ以上選んでください。選ばないとメニューは変わりません。';

  @override
  String get q5 => '1回の練習は、現実的にどのくらいですか？';

  @override
  String get q5Detail => '理想よりも正直に。やり切れるメニューは、途中でやめるメニューより価値があります。';

  @override
  String minutesShort(int n) {
    return '$n分';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n時間',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => '週の日数';

  @override
  String get q6 => '今はどんな状態ですか？';

  @override
  String get q6Detail => 'レベルではありません。今の感覚です。';

  @override
  String get q8 => '自分の演奏でいちばん気になることは？';

  @override
  String get q8Detail => '答えは1つ。大きく影響します。';

  @override
  String get q9 => 'どんな音楽の世界に惹かれますか？';

  @override
  String get q9Detail =>
      'いくつでも、選ばなくてもかまいません。好みであってラベルではありません。ここで「あなたが何者か」が決まることはありません。';

  @override
  String get q10 => '一晩で1つだけ直せるとしたら、何ですか？';

  @override
  String get q10Detail => 'すべての質問の中で、いちばん影響の大きい答えです。';

  @override
  String get feelNotes => 'まだ音の場所を探しています。';

  @override
  String get feelShapes => '形は覚えたけれど、まだ音楽につながりません。';

  @override
  String get feelHands => '手は動きます。フレーズがまだ歌いません。';

  @override
  String get feelRepeat => 'どのソロも前と同じようになってしまいます。';

  @override
  String get feelStuck => '練習しているのに、前に進んでいる気がしません。';

  @override
  String get yourDna => 'あなたのGuitar DNA';

  @override
  String get fineTuneOptional => '細かい調整（任意）';

  @override
  String get changeMyAnswers => '答えを変更';

  @override
  String answerGuitar(String value) {
    return 'ギター：$value';
  }

  @override
  String answerPlayedWith(String value) {
    return '弾くもの：$value';
  }

  @override
  String answerWay(String value) {
    return '練習のしかた：$value';
  }

  @override
  String answerProblem(String value) {
    return 'つまずくところ：$value';
  }

  @override
  String answerComingUp(String value) {
    return 'これからの予定：$value';
  }

  @override
  String answerSong(String name) {
    return '練習中の曲：$name';
  }

  @override
  String get answerBreak => '手：休み明けの再開';

  @override
  String get answerStretches => '手：大きなストレッチなし';

  @override
  String get yourPath => 'あなたの練習の道';

  @override
  String shapedBy(String names) {
    return '影響：$names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '週$days日',
    );
    return '$_temp0、$_temp1';
  }

  @override
  String get discardChanges => '変更を破棄しますか？';

  @override
  String get fineTune => '細かい調整';

  @override
  String get wayQuestion => 'どんなふうに練習したいですか？';

  @override
  String get wayDetail => 'このページはすべて任意です。保存済みのメニューではなく、新しいメニューに反映されます。';

  @override
  String get wayMix => 'おまかせで組み合わせる';

  @override
  String get problemQuestion => 'いつもどこでつまずきますか？';

  @override
  String get comingUpQuestion => '近いうちに予定はありますか？';

  @override
  String get songQuestion => 'どの曲を覚えていますか？';

  @override
  String get songName => '曲名';

  @override
  String get handsQuestion => '手の調子はどうですか？';

  @override
  String get handsBreak => 'しばらく休んで再開するところ';

  @override
  String get handsStretches => '大きなストレッチがつらい';

  @override
  String get handsPain => '弾いて痛むときはやめて、医師や先生に相談してください。';

  @override
  String get resetDnaTitle => 'Guitar DNAをリセットしますか？';

  @override
  String get resetDnaMessage => '答えは消えます。保存済みのメニューとすべての履歴はそのまま残ります。';

  @override
  String get reset => 'リセット';

  @override
  String get dnaUnanswered => 'Guitar DNAの質問にまだ答えていません。';

  @override
  String get dnaOptional => '任意です。なくてもアプリはまったく同じように使えます。';

  @override
  String get answerQuestions => '質問に答える';

  @override
  String get viewDna => '自分のDNAを見る';

  @override
  String get changeAnswers => '答えを変更';

  @override
  String get anotherRoutine => '別のメニューを作る';

  @override
  String get name => '名前';

  @override
  String get nameRequired => 'メニューに名前をつけてください';

  @override
  String get changeSection => 'セクションを変更';

  @override
  String whyNamed(String name) {
    return 'なぜ$name？';
  }

  @override
  String get addedYourself => 'このセクションは自分で追加したものです。';

  @override
  String get close => '閉じる';

  @override
  String get discardRoutine => 'このメニューを破棄しますか？';

  @override
  String get yourRoutine => 'あなたのメニュー';

  @override
  String get regenerate => '作り直す';

  @override
  String get nothingLeft => '何も残っていません';

  @override
  String get nothingLeftDetail => 'セクションを追加するか、答えをもとに作り直してください。';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n分',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n分',
    );
    return '$_temp0 · 希望は$asked';
  }

  @override
  String reorderNamed(String name) {
    return '$nameを並べ替え';
  }

  @override
  String get changeTopics => 'トピックを変更';

  @override
  String get whyThis => 'これを選んだ理由';

  @override
  String get remove => '外す';

  @override
  String get noTopics => 'トピックが選ばれていません';

  @override
  String get saving => '保存中…';

  @override
  String get saveRoutine => 'メニューを保存';

  @override
  String get shorter => '短く';

  @override
  String get longer => '長く';

  @override
  String get set => '決定';

  @override
  String get topics => 'トピック';

  @override
  String get done => '完了';

  @override
  String dnaSpoken(String levels) {
    return 'あなたのGuitar DNA。$levels';
  }

  @override
  String get history => '履歴';

  @override
  String get historyLoading => '履歴を読み込み中…';

  @override
  String get historyUnavailable => '履歴を表示できません';

  @override
  String get noSessions => 'まだセッションがありません';

  @override
  String get noSessionsDetail => '「練習」タブでセッションを終えると、ここに表示されます。';

  @override
  String get olderSessions => '以前のセッションを表示';

  @override
  String get sectionPractice => 'セクションの練習';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n回挑戦',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '一時停止 $n分';
  }

  @override
  String get sessionNote => 'セッションのメモ';

  @override
  String get sessionNoteAsk => 'セッションはどうでしたか？';

  @override
  String get detailAsk => '何を練習しましたか？';

  @override
  String get observation => '気づき';

  @override
  String get observationAsk => '何に気づきましたか？';

  @override
  String get deleteObservation => 'この気づきを削除しますか？';

  @override
  String get deleteObservationDetail => '振り返りから気づきが消えます。練習した内容には影響しません。';

  @override
  String get sessionReview => 'セッションの振り返り';

  @override
  String get sessionMissing => 'セッションが見つかりません';

  @override
  String get sessionMissingDetail => 'このセッションはもう表示できません。';

  @override
  String get sections => 'セクション';

  @override
  String get nextTime => '次回';

  @override
  String get notes => 'メモ';

  @override
  String get observations => '気づき';

  @override
  String get addObservation => '気づきを追加';

  @override
  String overBy(String time) {
    return '$timeオーバー';
  }

  @override
  String get sectionPracticeOnly => 'セクションの練習（挑戦なし）';

  @override
  String targetShort(String value) {
    return '目標 $value';
  }

  @override
  String get addDetail => '詳細を追加';

  @override
  String get editDetail => '詳細を編集';

  @override
  String get observe => '気づきを書く';

  @override
  String atTarget(int bpm) {
    return '目標に到達：$bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return '$bpm BPMに上げられます';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$bpm BPMで$total回中$n回きれい';
  }

  @override
  String get placementOnly => 'この場所だけ';

  @override
  String get addSessionNote => 'このセッションのメモを書く';

  @override
  String get discardSession => 'このセッションを破棄しますか？';

  @override
  String get discardSessionDetail => '練習した内容は履歴に残りません。元に戻せません。';

  @override
  String get interrupted => 'セッションが中断されました';

  @override
  String get interruptedNotSaved => 'このセッションを保存できませんでした。まだここに残っています。';

  @override
  String get saveAndFinish => '保存して終了';

  @override
  String get interruptedLast => '前回のセッションが中断されました';

  @override
  String get interruptedUnreadable =>
      'Exercioは保存された内容を読み込めなかったため、続きから始められません。履歴には影響ありません。';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'このセッションは長くなりました';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$nameは$plannedの予定で、$actualかかりました。';
  }

  @override
  String get usePlanned => '予定の時間にする';

  @override
  String get keepFull => 'すべての時間を残す';

  @override
  String get addSectionFirst => '練習の前にセクションを追加してください。';

  @override
  String get endSessionTitle => 'このセッションを終了しますか？';

  @override
  String get endSessionDetail => 'ここまでの練習はすべて履歴に保存されます。セッションの再開はできません。';

  @override
  String get endSession => 'セッションを終了';

  @override
  String get sessionNotSaved => 'このセッションを保存できませんでした。';

  @override
  String get pausedBig => '一時停止中';

  @override
  String get breakNote => '5分休憩の時間です。一時停止して手を休めましょう。';

  @override
  String sectionTimeSpoken(String time) {
    return 'セクションの時間 $time';
  }

  @override
  String overTarget(String over, String time) {
    return '目標の$timeを$over超過';
  }

  @override
  String ofTarget(String time) {
    return '目標 $time';
  }

  @override
  String focusNamed(String name) {
    return 'フォーカス：$name';
  }

  @override
  String get sessionProgress => 'セッションの進み具合';

  @override
  String percentSpoken(int n) {
    return '$nパーセント';
  }

  @override
  String sectionOf(int n, int total) {
    return 'セクション $n / $total';
  }

  @override
  String nextNamed(String name) {
    return '次は：$name';
  }

  @override
  String get nothingLost => '何も失われていません。練習はまだここにあります。もう一度試してください。';

  @override
  String get retryEnding => 'もう一度終了する';

  @override
  String get finishingSession => 'セッションを終了中…';

  @override
  String get justPlay => '自由に弾いてください。進みたくなったら「次へ」を押します。';

  @override
  String get exercises => 'エクササイズ';

  @override
  String get startFocus => 'フォーカスを開始';

  @override
  String selectedNamed(String name) {
    return '$name、選択中';
  }

  @override
  String targetReached(int bpm) {
    return '目標達成：$bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$bpmで$n/$totalきれい · 次は$next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$bpm BPMで$n/$totalきれい';
  }

  @override
  String get tempoDown => 'エクササイズのテンポを下げる';

  @override
  String get exerciseTempo => 'エクササイズのテンポ';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '毎分$bpm拍',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'エクササイズのテンポを上げる';

  @override
  String targetTime(String time) {
    return '目標 $time';
  }

  @override
  String get finishFocus => 'フォーカスを終了';

  @override
  String get howDidThatGo => 'どうでしたか？';

  @override
  String get clean => 'きれい';

  @override
  String get shaky => '不安定';

  @override
  String get failed => '失敗';

  @override
  String get skip => 'スキップ';

  @override
  String get quality => '質';

  @override
  String get fatigue => '疲れ';

  @override
  String get previous => '前へ';

  @override
  String get resume => '再開';

  @override
  String get pause => '一時停止';

  @override
  String get next => '次へ';

  @override
  String get finishing => '終了中…';

  @override
  String get retryEnd => 'もう一度終了する';

  @override
  String get beforeStart => '始める前に';

  @override
  String plannedTime(String time) {
    return '予定 $time';
  }

  @override
  String get advanceAuto => 'セクションは自動で進みます';

  @override
  String get advanceManual => 'セクションは自分で進めます';

  @override
  String get startSession => 'セッションを開始';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'エクササイズ$n件',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'セッション完了';

  @override
  String get practised => '練習した時間';

  @override
  String get paused => '一時停止';

  @override
  String visitedOf(int n, int total) {
    return '$n / $total';
  }

  @override
  String get exerciseAttempts => 'エクササイズの挑戦';

  @override
  String get current => '現在';

  @override
  String get target => '目標';

  @override
  String get difficulty => '難しさ';

  @override
  String cleanCount(int n) {
    return 'きれい $n回';
  }

  @override
  String get tempoHistory => 'テンポの履歴';

  @override
  String get noTempo => 'テンポの記録はまだありません';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n回挑戦',
    );
    return '$_temp0、$fromから$to BPM';
  }

  @override
  String get metronome => 'メトロノーム';

  @override
  String get starting => '開始中…';

  @override
  String get couldntStart => '開始できませんでした';

  @override
  String get metronomeTempo => 'メトロノームのテンポ';

  @override
  String get lockedFocus => 'フォーカス中はロックされます';

  @override
  String get metronomeDown => 'メトロノームのテンポを下げる';

  @override
  String get metronomeUp => 'メトロノームのテンポを上げる';

  @override
  String useBpm(int bpm) {
    return '$bpm BPMを使う';
  }

  @override
  String get off => 'オフ';

  @override
  String get language => '言語';

  @override
  String get languagePhone => 'スマホに合わせる';

  @override
  String get languageNote => 'おかしな表現がありましたか？下の「不具合を報告」から教えてください。';

  @override
  String typeWord(String word) {
    return '$wordと入力';
  }

  @override
  String typeWordConfirm(String word) {
    return '確認のため$wordと入力してください';
  }

  @override
  String get deleteWord => '削除';

  @override
  String get updateToOpen => '開くにはアプリを更新してください。';

  @override
  String hours(int n) {
    return '$n時間';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n時間',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n分',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n秒',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => '少しずつ増やしましょう。1日に10分ほど足していきます。';

  @override
  String get dayOff => '週に1日は休みにしましょう。';

  @override
  String get listComma => '、';

  @override
  String get pathBalanced => 'バランスのとれた練習の道です。';

  @override
  String pathSummary(String names) {
    return 'この道の重点：$names。';
  }

  @override
  String todayAt(String time) {
    return '今日 $time';
  }

  @override
  String yesterdayAt(String time) {
    return '昨日 $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day $time';
  }

  @override
  String startsAt(int bpm) {
    return '$bpm BPMから開始';
  }

  @override
  String get sessions => 'セッション';

  @override
  String get attempts => '挑戦';

  @override
  String get playing => '再生中';

  @override
  String get stop => '停止';

  @override
  String get focus => 'フォーカス';
}
