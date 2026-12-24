// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get failTitle => 'Exercio가 연습 데이터를 열지 못했어요';

  @override
  String get failRetry => '다시 시도';

  @override
  String get failSaveCopy => '내 데이터 사본 저장';

  @override
  String get reportBug => '문제 신고';

  @override
  String get failCopied => '데이터 사본을 저장했어요.';

  @override
  String get failAction => '잘 안 됐어요. 바뀐 것은 없어요.';

  @override
  String get browserFailed => '브라우저를 열지 못했어요.';

  @override
  String get failCopyNote =>
      '가져오기로는 이 사본을 읽을 수 없어요. 직접 복구할 수 있도록 데이터를 보관하는 용도예요. 문제 신고에 첨부하지 마세요. 신고는 공개되고 사본에는 내 메모가 들어 있어요.';

  @override
  String get failNothingDeleted => '삭제된 것은 없어요.';

  @override
  String get failDontUninstall => '앱을 삭제하지 마세요. 데이터가 지워져요.';

  @override
  String get systemFailed => '문제가 생겼어요. 바뀐 것은 없어요.';

  @override
  String get exported => '데이터를 내보냈어요.';

  @override
  String get imported => '데이터를 가져왔어요.';

  @override
  String get importTitle => '모두 바꿀까요?';

  @override
  String get importMessage => '이 휴대폰의 루틴, 기록, 설정이 백업 내용으로 바뀌어요. 되돌릴 수 없어요.';

  @override
  String get importConfirm => '바꾸기';

  @override
  String get wipeTitle => '모두 삭제할까요?';

  @override
  String get wipeMessage =>
      '이 휴대폰의 모든 루틴, 연습, 세션, 설정이 지워져요. 되돌릴 수 없어요. 나중에 필요할 것 같으면 먼저 데이터를 내보내세요.';

  @override
  String get continueLabel => '계속';

  @override
  String get areYouSure => '정말 삭제할까요?';

  @override
  String get deleteEverything => '모두 삭제';

  @override
  String get wiped => '모두 삭제했어요.';

  @override
  String get about => '정보';

  @override
  String get whatsNew => '새로운 기능';

  @override
  String get enjoying => '앱이 마음에 드나요?';

  @override
  String get exportData => '데이터 내보내기';

  @override
  String get importData => '데이터 가져오기';

  @override
  String versionLabel(String version) {
    return '버전 $version';
  }

  @override
  String get aboutText => '오프라인에서도 되는 기타 연습 앱이에요. 무료 오픈 소스이고 계정도 광고도 없어요.';

  @override
  String get sourceCode => '소스 코드';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get licences => '오픈 소스 라이선스';

  @override
  String get settings => '설정';

  @override
  String get settingsLoading => '설정을 불러오는 중…';

  @override
  String get theme => '테마';

  @override
  String get practiceFields => '연습 정보';

  @override
  String get metronomeSound => '메트로놈 소리';

  @override
  String get practice => '연습';

  @override
  String get system => '시스템';

  @override
  String get tempo => '템포';

  @override
  String get targetBpm => '목표 BPM';

  @override
  String get currentBpm => '현재 BPM';

  @override
  String get progressGraph => '진행 그래프';

  @override
  String get streak => '연속 기록';

  @override
  String get exerciseInfo => '연습 설명';

  @override
  String get techniquesTrained => '익히는 테크닉';

  @override
  String get afterPractice => '연습 후';

  @override
  String get fatigueRating => '피로도 평가';

  @override
  String get qualityScore => '품질 평가';

  @override
  String get outcomeRating => '깔끔 / 불안정 / 실패';

  @override
  String get outcomeNote =>
      '템포 올리기는 깔끔 / 불안정 / 실패 평가로 진행돼요. 끄면 시도를 평가하지 않고 템포도 오르지 않아요.';

  @override
  String get hidingNote => '항목을 숨겨도 이미 기록한 내용은 지워지지 않아요.';

  @override
  String get preview => '들어 보기';

  @override
  String get packNote => '다음에 메트로놈을 시작할 때 적용돼요.';

  @override
  String get sectionCompletion => '섹션이 끝나면';

  @override
  String get manual => '수동';

  @override
  String get manualDetail => '신호음이 울리고 시간은 계속 가며, 직접 다음을 눌러요.';

  @override
  String get autoAdvance => '자동 넘김';

  @override
  String get autoAdvanceDetail => '목표에 도달하면 넘어가지만 진행 중인 시도는 끊지 않아요.';

  @override
  String get on => '켜짐';

  @override
  String get needsPermission => '권한 필요';

  @override
  String get notAvailable => '이 기기에서는 사용할 수 없어요';

  @override
  String get backgroundCues => '백그라운드 신호음';

  @override
  String get backgroundCuesOn => '화면이 잠겨 있어도 섹션과 포커스 목표 소리가 나요.';

  @override
  String get backgroundCuesOff =>
      '화면이 잠겨 있어도 섹션과 포커스 목표 소리가 나도록 정확한 알람을 허용해 주세요. 허용하지 않으면 메트로놈이 꺼져 있을 때 잠금 화면에서 소리가 나지 않을 수 있어요. 연습은 어느 쪽이든 잘 돼요.';

  @override
  String get backgroundCuesEnable => '백그라운드 신호음 켜기';

  @override
  String get suggestBreaks => '휴식 제안';

  @override
  String get suggestBreaksDetail =>
      '쉬지 않고 45분이 지나면 조용히 한 줄로 알려 줘요. Guitar DNA에 손 상태를 알려 줬다면 25분이에요. 시간은 절대 멈추지 않아요.';

  @override
  String get keepAwake => '연습 중 화면 켜 두기';

  @override
  String get keepAwakeDetail => '세션이 진행되는 동안에만요. 시간과 소리에는 영향이 없어요.';

  @override
  String get newRoutine => '새 루틴';

  @override
  String get buildRoutine => '루틴 만들어 받기';

  @override
  String get buildRoutineDetail => '몇 가지 질문에 답하면 그에 맞춘 루틴이 나와요.';

  @override
  String get createManually => '직접 만들기';

  @override
  String get createManuallyDetail => '빈 루틴에서 시작해요.';

  @override
  String get routineName => '루틴 이름';

  @override
  String get create => '만들기';

  @override
  String get renameRoutine => '루틴 이름 바꾸기';

  @override
  String get deleteRoutineTitle => '루틴을 삭제할까요?';

  @override
  String deleteRoutineMessage(String name) {
    return '\"$name\" 루틴이 목록에서 삭제돼요.';
  }

  @override
  String get routines => '루틴';

  @override
  String get somethingWrong => '문제가 생겼어요';

  @override
  String get noRoutines => '아직 루틴이 없어요';

  @override
  String get noRoutinesDetail => '루틴을 만들어 연습 시간을 나눠 보세요.';

  @override
  String get addRoutine => '연습 루틴';

  @override
  String get needHelp => '루틴 만들기를 도와드릴까요?';

  @override
  String get needHelpDetail => '몇 가지 질문에 답하면 정말 연주하고 싶은 것에 맞춘 루틴을 받을 수 있어요.';

  @override
  String get noSections => '아직 섹션이 없어요';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '섹션 $n개',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => '연습 시작';

  @override
  String get rename => '이름 바꾸기';

  @override
  String get delete => '삭제';

  @override
  String get discard => '버리기';

  @override
  String get keepEditing => '계속 편집';

  @override
  String get discardTyped => '입력한 내용을 버릴까요?';

  @override
  String get cancel => '취소';

  @override
  String get addSection => '섹션 추가';

  @override
  String placementAddTo(String name) {
    return '\"$name\"에 추가';
  }

  @override
  String get placementAddToDetail => '지금 있는 섹션을 그대로 써요';

  @override
  String placementBoth(String section, String exercise) {
    return '섹션: $section, 연습: $exercise';
  }

  @override
  String placementAnother(String name) {
    return '\"$name\" 섹션 하나 더 만들기';
  }

  @override
  String get placementBothDetail => '카테고리를 섹션으로 써요';

  @override
  String placementTopic(String name) {
    return '\"$name\" 항목을 섹션으로 사용';
  }

  @override
  String get placementTopicDetail => '주제가 그대로 섹션이 돼요';

  @override
  String get howLong => '얼마나 할까요?';

  @override
  String get minutes => '분';

  @override
  String get add => '추가';

  @override
  String get renameSection => '섹션 이름 바꾸기';

  @override
  String get sectionName => '섹션 이름';

  @override
  String get sectionLength => '섹션 길이';

  @override
  String get deleteSectionTitle => '섹션을 삭제할까요?';

  @override
  String deleteSectionMessage(String name) {
    return '\"$name\" 섹션과 그 안의 연습이 이 루틴에서 삭제돼요.';
  }

  @override
  String removedName(String name) {
    return '$name 삭제됨';
  }

  @override
  String get undo => '실행 취소';

  @override
  String get addExercise => '연습 추가';

  @override
  String get routineMissing => '루틴을 찾을 수 없어요';

  @override
  String get routineMissingDetail => '다른 화면에서 삭제됐을 수 있어요.';

  @override
  String get noSectionsDetail => '섹션을 추가해서 이 루틴을 만들어 보세요.';

  @override
  String get addSectionShort => '섹션';

  @override
  String totalTime(String time) {
    return '총 $time';
  }

  @override
  String get changeLength => '길이 바꾸기';

  @override
  String get noExercises => '연습이 없어요. 이 섹션은 시간으로만 진행돼요.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => '단계 올리기';

  @override
  String get slotHelp => '여기 설정은 루틴의 이 자리에만 적용돼요. 비워 두면 연습의 원래 값을 써요.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => '설정 안 함';

  @override
  String defaultValue(String value) {
    return '기본값: $value';
  }

  @override
  String get focusMinutes => '포커스 목표(분)';

  @override
  String get optional => '선택 사항';

  @override
  String get tuning => '튜닝';

  @override
  String get tempoProgression => '템포 올리기';

  @override
  String get tempoProgressionDetail => '깔끔한 시도를 반복하며 템포를 올려요';

  @override
  String get startBpm => '시작 BPM';

  @override
  String get increaseBy => '올리는 폭';

  @override
  String get afterClean => '깔끔한 시도가 이만큼 쌓이면';

  @override
  String get save => '저장';

  @override
  String get yourExercises => '내 연습';

  @override
  String get recentExercises => '최근 연습';

  @override
  String recentIn(String name) {
    return '$name에서 최근 사용';
  }

  @override
  String get allCategories => '모든 카테고리';

  @override
  String get searchHint => '검색하거나 무엇이든 입력하세요…';

  @override
  String createNamed(String name) {
    return '\"$name\" 만들기';
  }

  @override
  String useAsSection(String name) {
    return '$name 항목을 섹션으로 사용';
  }

  @override
  String get nothingMatches => '결과가 없어요. 이름을 입력해서 직접 만들어 보세요.';

  @override
  String recommendedFor(String name) {
    return '$name 추천';
  }

  @override
  String get recommended => '추천';

  @override
  String get fromOther => '다른 연습에서';

  @override
  String get showLess => '간단히 보기';

  @override
  String showAll(int n) {
    return '$n개 모두 보기';
  }

  @override
  String get back => '뒤로';

  @override
  String questionOf(int n, int total) {
    return '질문 $n / $total';
  }

  @override
  String get seeDna => '내 Guitar DNA 보기';

  @override
  String get q1 => '3년 뒤, 내 연주에 대해 어떤 말을 듣고 싶나요?';

  @override
  String get q1Detail => '당장 기타를 집어 들고 싶게 만드는 것을 고르세요.';

  @override
  String get q2 => '어떤 기타를 치나요?';

  @override
  String get q2Detail => '기타나 손의 조건상 할 수 없는 것은 빼요. 건너뛰어도 돼요.';

  @override
  String get q2With => '무엇으로 치나요?';

  @override
  String get q7 => '이미 깔끔하게 칠 수 있는 것은?';

  @override
  String get q7Detail => '해당하는 것을 모두 고르세요. 시작 템포가 정해져요. 건너뛰어도 돼요.';

  @override
  String get noneYet => '아직 없어요';

  @override
  String get q3 => '어떤 기타리스트를 보면 연습하고 싶어지나요?';

  @override
  String q3Detail(int n) {
    return '최대 $n명. 목록에 없나요? 아무 이름이나 입력하세요. 건너뛰어도 돼요.';
  }

  @override
  String get searchName => '이름 검색 또는 입력';

  @override
  String addNamed(String name) {
    return '\"$name\" 추가';
  }

  @override
  String get chosen => '선택됨';

  @override
  String noneBuiltIn(String name) {
    return '목록에 없는 이름이에요. \"$name\" 이름을 추가하고 어떤 점에서 영감을 받는지 알려 주세요.';
  }

  @override
  String get q4 => '어떤 점에 끌리나요?';

  @override
  String get q4Skipped => '기타리스트를 고르지 않아서 여기서는 답할 것이 없어요. 계속 진행하세요.';

  @override
  String get q4Detail => '이름보다 더 중요해요. 맞는 것을 모두 고르세요.';

  @override
  String get q4None => '하나 이상 고르세요. 그렇지 않으면 루틴이 달라지지 않아요.';

  @override
  String get q5 => '현실적으로 한 번에 얼마나 연습할 수 있나요?';

  @override
  String get q5Detail => '욕심보다 솔직함이 좋아요. 끝까지 하는 루틴이 중간에 그만두는 루틴보다 나아요.';

  @override
  String minutesShort(int n) {
    return '$n분';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n시간',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => '일주일에 며칠';

  @override
  String get q6 => '지금 어떤 상태인가요?';

  @override
  String get q6Detail => '레벨이 아니에요. 지금 느끼는 그대로예요.';

  @override
  String get q8 => '내 연주에서 가장 신경 쓰이는 점은?';

  @override
  String get q8Detail => '답은 하나예요. 비중이 커요.';

  @override
  String get q9 => '어떤 음악 세계에 끌리나요?';

  @override
  String get q9Detail =>
      '원하는 만큼 고르거나 안 골라도 돼요. 취향일 뿐 꼬리표가 아니에요. 여기서 내가 \"어떤 사람인지\" 정해지지 않아요.';

  @override
  String get q10 => '하룻밤 사이에 하나만 고칠 수 있다면 무엇인가요?';

  @override
  String get q10Detail => '전체 질문에서 비중이 가장 큰 답이에요.';

  @override
  String get feelNotes => '아직 음의 위치를 찾고 있어요.';

  @override
  String get feelShapes => '폼은 알지만 아직 음악으로 이어지지 않아요.';

  @override
  String get feelHands => '손은 잘 움직여요. 프레이즈가 아직 노래하지 않아요.';

  @override
  String get feelRepeat => '솔로가 매번 지난번과 비슷해져요.';

  @override
  String get feelStuck => '연습은 하는데 나아지는 것 같지 않아요.';

  @override
  String get yourDna => '나의 Guitar DNA';

  @override
  String get fineTuneOptional => '세부 조정(선택)';

  @override
  String get changeMyAnswers => '답변 바꾸기';

  @override
  String answerGuitar(String value) {
    return '기타: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return '연주 도구: $value';
  }

  @override
  String answerWay(String value) {
    return '연습 방식: $value';
  }

  @override
  String answerProblem(String value) {
    return '자주 막히는 점: $value';
  }

  @override
  String answerComingUp(String value) {
    return '다가오는 일정: $value';
  }

  @override
  String answerSong(String name) {
    return '배우는 곡: $name';
  }

  @override
  String get answerBreak => '손: 쉬었다가 복귀';

  @override
  String get answerStretches => '손: 넓은 스트레치 없음';

  @override
  String get yourPath => '나의 연습 경로';

  @override
  String shapedBy(String names) {
    return '영감: $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '일주일에 $days일',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => '변경 내용을 버릴까요?';

  @override
  String get fineTune => '세부 조정';

  @override
  String get wayQuestion => '어떻게 연습하고 싶나요?';

  @override
  String get wayDetail => '이 페이지는 모두 선택 사항이에요. 저장된 루틴이 아니라 새 루틴에 적용돼요.';

  @override
  String get wayMix => '알아서 섞어 주세요';

  @override
  String get problemQuestion => '보통 무엇이 문제인가요?';

  @override
  String get comingUpQuestion => '곧 있을 일정이 있나요?';

  @override
  String get songQuestion => '어떤 곡을 배우고 있나요?';

  @override
  String get songName => '곡 이름';

  @override
  String get handsQuestion => '손 상태는 어떤가요?';

  @override
  String get handsBreak => '쉬었다가 다시 시작해요';

  @override
  String get handsStretches => '넓게 벌리는 동작이 불편해요';

  @override
  String get handsPain => '연주할 때 아프면 멈추고 의사나 선생님에게 물어보세요.';

  @override
  String get resetDnaTitle => 'Guitar DNA를 초기화할까요?';

  @override
  String get resetDnaMessage => '답변이 지워져요. 저장된 루틴과 모든 기록은 그대로 남아요.';

  @override
  String get reset => '초기화';

  @override
  String get dnaUnanswered => '아직 Guitar DNA 질문에 답하지 않았어요.';

  @override
  String get dnaOptional => '선택 사항이에요. 없어도 앱은 똑같이 작동해요.';

  @override
  String get answerQuestions => '질문에 답하기';

  @override
  String get viewDna => '내 DNA 보기';

  @override
  String get changeAnswers => '답변 바꾸기';

  @override
  String get anotherRoutine => '루틴 하나 더 만들기';

  @override
  String get name => '이름';

  @override
  String get nameRequired => '루틴 이름을 지어 주세요';

  @override
  String get changeSection => '섹션 바꾸기';

  @override
  String whyNamed(String name) {
    return '왜 $name?';
  }

  @override
  String get addedYourself => '직접 추가한 섹션이에요.';

  @override
  String get close => '닫기';

  @override
  String get discardRoutine => '이 루틴을 버릴까요?';

  @override
  String get yourRoutine => '나의 루틴';

  @override
  String get regenerate => '다시 만들기';

  @override
  String get nothingLeft => '남은 것이 없어요';

  @override
  String get nothingLeftDetail => '섹션을 추가하거나 답변으로 다시 만들어 보세요.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n분',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n분',
    );
    return '$_temp0 · 원래 답변은 $asked';
  }

  @override
  String reorderNamed(String name) {
    return '$name 순서 바꾸기';
  }

  @override
  String get changeTopics => '주제 바꾸기';

  @override
  String get whyThis => '왜 이것인가요?';

  @override
  String get remove => '빼기';

  @override
  String get noTopics => '고른 주제가 없어요';

  @override
  String get saving => '저장 중…';

  @override
  String get saveRoutine => '루틴 저장';

  @override
  String get shorter => '짧게';

  @override
  String get longer => '길게';

  @override
  String get set => '적용';

  @override
  String get topics => '주제';

  @override
  String get done => '완료';

  @override
  String dnaSpoken(String levels) {
    return '나의 Guitar DNA. $levels';
  }

  @override
  String get history => '기록';

  @override
  String get historyLoading => '기록을 불러오는 중…';

  @override
  String get historyUnavailable => '기록을 볼 수 없어요';

  @override
  String get noSessions => '아직 세션이 없어요';

  @override
  String get noSessionsDetail => '연습 탭에서 세션을 마치면 여기에 나타나요.';

  @override
  String get olderSessions => '이전 세션 보기';

  @override
  String get sectionPractice => '섹션 연습';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '시도 $n회',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n분 일시정지';
  }

  @override
  String get sessionNote => '세션 메모';

  @override
  String get sessionNoteAsk => '세션은 어땠나요?';

  @override
  String get detailAsk => '무엇을 연습했나요?';

  @override
  String get observation => '관찰';

  @override
  String get observationAsk => '무엇을 알아챘나요?';

  @override
  String get deleteObservation => '관찰을 삭제할까요?';

  @override
  String get deleteObservationDetail => '돌아보기에서 관찰이 삭제돼요. 연습한 내용에는 영향이 없어요.';

  @override
  String get sessionReview => '세션 돌아보기';

  @override
  String get sessionMissing => '세션을 찾을 수 없어요';

  @override
  String get sessionMissingDetail => '이 세션은 더 이상 볼 수 없어요.';

  @override
  String get sections => '섹션';

  @override
  String get nextTime => '다음번에';

  @override
  String get notes => '메모';

  @override
  String get observations => '관찰';

  @override
  String get addObservation => '관찰 추가';

  @override
  String overBy(String time) {
    return '$time 초과';
  }

  @override
  String get sectionPracticeOnly => '섹션 연습, 연습 시도 없음';

  @override
  String targetShort(String value) {
    return '목표 $value';
  }

  @override
  String get addDetail => '세부 정보 추가';

  @override
  String get editDetail => '세부 정보 편집';

  @override
  String get observe => '관찰하기';

  @override
  String atTarget(int bpm) {
    return '목표 도달: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return '$bpm BPM으로 올릴 준비가 됐어요';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$bpm BPM에서 $total회 중 $n회 깔끔';
  }

  @override
  String get placementOnly => '이 자리에만';

  @override
  String get addSessionNote => '이 세션에 대한 메모를 남기세요';

  @override
  String get discardSession => '이 세션을 버릴까요?';

  @override
  String get discardSessionDetail => '연습한 내용이 기록에 남지 않아요. 되돌릴 수 없어요.';

  @override
  String get interrupted => '세션이 중단됐어요';

  @override
  String get interruptedNotSaved => '이 세션을 저장하지 못했어요. 아직 여기에 있어요.';

  @override
  String get saveAndFinish => '저장하고 끝내기';

  @override
  String get interruptedLast => '지난 세션이 중단됐어요';

  @override
  String get interruptedUnreadable =>
      'Exercio가 저장된 내용을 읽지 못해서 이어서 할 수 없어요. 기록에는 영향이 없어요.';

  @override
  String get ok => '확인';

  @override
  String get ranLong => '세션이 길어졌어요';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name: 계획 $planned, 실제 $actual.';
  }

  @override
  String get usePlanned => '계획한 시간 사용';

  @override
  String get keepFull => '전체 시간 유지';

  @override
  String get addSectionFirst => '연습하기 전에 섹션을 추가하세요.';

  @override
  String get endSessionTitle => '이 세션을 끝낼까요?';

  @override
  String get endSessionDetail =>
      '지금까지 연습한 내용은 모두 기록에 저장돼요. 세션을 다시 이어서 할 수는 없어요.';

  @override
  String get endSession => '세션 끝내기';

  @override
  String get sessionNotSaved => '이 세션을 저장하지 못했어요.';

  @override
  String get pausedBig => '일시정지됨';

  @override
  String get breakNote => '5분 쉴 시간이에요. 일시정지하고 손을 쉬게 해 주세요.';

  @override
  String sectionTimeSpoken(String time) {
    return '섹션 시간 $time';
  }

  @override
  String overTarget(String over, String time) {
    return '목표 $time에서 $over 초과';
  }

  @override
  String ofTarget(String time) {
    return '목표 $time';
  }

  @override
  String focusNamed(String name) {
    return '포커스: $name';
  }

  @override
  String get sessionProgress => '세션 진행';

  @override
  String percentSpoken(int n) {
    return '$n퍼센트';
  }

  @override
  String sectionOf(int n, int total) {
    return '섹션 $n / $total';
  }

  @override
  String nextNamed(String name) {
    return '다음: $name';
  }

  @override
  String get nothingLost => '잃어버린 것은 없어요. 연습은 아직 여기에 있어요. 다시 시도하세요.';

  @override
  String get retryEnding => '끝내기 다시 시도';

  @override
  String get finishingSession => '세션을 끝내는 중…';

  @override
  String get justPlay => '그냥 연주하세요. 넘어갈 준비가 되면 다음을 누르세요.';

  @override
  String get exercises => '연습 목록';

  @override
  String get startFocus => '포커스 시작';

  @override
  String selectedNamed(String name) {
    return '$name, 선택됨';
  }

  @override
  String targetReached(int bpm) {
    return '목표 달성: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$bpm에서 $n/$total 깔끔 · 다음 $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$bpm BPM에서 $n/$total 깔끔';
  }

  @override
  String get tempoDown => '연습 템포 낮추기';

  @override
  String get exerciseTempo => '연습 템포';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '분당 $bpm박',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => '연습 템포 높이기';

  @override
  String targetTime(String time) {
    return '목표 $time';
  }

  @override
  String get finishFocus => '포커스 끝내기';

  @override
  String get howDidThatGo => '어땠나요?';

  @override
  String get clean => '깔끔';

  @override
  String get shaky => '불안정';

  @override
  String get failed => '실패';

  @override
  String get skip => '건너뛰기';

  @override
  String get quality => '품질';

  @override
  String get fatigue => '피로도';

  @override
  String get previous => '이전';

  @override
  String get resume => '다시 시작';

  @override
  String get pause => '일시정지';

  @override
  String get next => '다음';

  @override
  String get finishing => '끝내는 중…';

  @override
  String get retryEnd => '끝내기 다시 시도';

  @override
  String get beforeStart => '시작하기 전에';

  @override
  String plannedTime(String time) {
    return '계획 $time';
  }

  @override
  String get advanceAuto => '섹션이 자동으로 넘어가요';

  @override
  String get advanceManual => '섹션을 직접 넘겨요';

  @override
  String get startSession => '세션 시작';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '연습 $n개',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => '세션 완료';

  @override
  String get practised => '연습 시간';

  @override
  String get paused => '일시정지 시간';

  @override
  String visitedOf(int n, int total) {
    return '$n / $total';
  }

  @override
  String get exerciseAttempts => '연습 시도';

  @override
  String get current => '현재';

  @override
  String get target => '목표';

  @override
  String get difficulty => '난이도';

  @override
  String cleanCount(int n) {
    return '깔끔 $n회';
  }

  @override
  String get tempoHistory => '템포 기록';

  @override
  String get noTempo => '아직 기록된 템포가 없어요';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '시도 $n회',
    );
    return '$_temp0, $from에서 $to BPM';
  }

  @override
  String get metronome => '메트로놈';

  @override
  String get starting => '시작하는 중…';

  @override
  String get couldntStart => '시작하지 못했어요';

  @override
  String get metronomeTempo => '메트로놈 템포';

  @override
  String get lockedFocus => '포커스 중에는 잠겨요';

  @override
  String get metronomeDown => '메트로놈 템포 낮추기';

  @override
  String get metronomeUp => '메트로놈 템포 높이기';

  @override
  String useBpm(int bpm) {
    return '$bpm BPM 사용';
  }

  @override
  String get off => '꺼짐';

  @override
  String get language => '언어';

  @override
  String get languagePhone => '휴대폰과 같게';

  @override
  String get languageNote => '어색한 표현이 있나요? 아래 \"문제 신고\"로 알려 주세요.';

  @override
  String typeWord(String word) {
    return '$word 입력';
  }

  @override
  String typeWordConfirm(String word) {
    return '확인하려면 $word 입력';
  }

  @override
  String get deleteWord => '삭제';

  @override
  String get updateToOpen => '열려면 앱을 업데이트하세요.';

  @override
  String hours(int n) {
    return '$n시간';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h시간 $m분';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n시간',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n분',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n초',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => '천천히 늘려 가세요. 하루에 10분 정도씩 더하세요.';

  @override
  String get dayOff => '일주일에 하루는 쉬세요.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => '균형 잡힌 연습 경로예요.';

  @override
  String pathSummary(String names) {
    return '이 경로의 중점: $names.';
  }

  @override
  String todayAt(String time) {
    return '오늘 $time';
  }

  @override
  String yesterdayAt(String time) {
    return '어제 $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day $time';
  }

  @override
  String startsAt(int bpm) {
    return '$bpm BPM에서 시작';
  }

  @override
  String get sessions => '세션';

  @override
  String get attempts => '시도';

  @override
  String get playing => '재생 중';

  @override
  String get stop => '정지';

  @override
  String get focus => '포커스';
}
