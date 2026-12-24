// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get failTitle => 'O Exercio não conseguiu abrir seus dados de prática';

  @override
  String get failRetry => 'Tentar de novo';

  @override
  String get failSaveCopy => 'Salvar uma cópia dos meus dados';

  @override
  String get reportBug => 'Relatar um problema';

  @override
  String get failCopied => 'Uma cópia dos seus dados foi salva.';

  @override
  String get failAction => 'Não funcionou. Nada foi alterado.';

  @override
  String get browserFailed => 'Não foi possível abrir o navegador.';

  @override
  String get failCopyNote =>
      'A importação não consegue ler esta cópia. Ela guarda seus dados para que possam ser recuperados manualmente. Não anexe a cópia a um relato de problema: os relatos são públicos e ela contém suas anotações.';

  @override
  String get failNothingDeleted => 'Nada foi apagado.';

  @override
  String get failDontUninstall =>
      'Por favor, não desinstale o app. Isso apagaria os dados.';

  @override
  String get systemFailed => 'Algo deu errado. Nada foi alterado.';

  @override
  String get exported => 'Seus dados foram exportados.';

  @override
  String get imported => 'Seus dados foram importados.';

  @override
  String get importTitle => 'Substituir tudo?';

  @override
  String get importMessage =>
      'O backup vai substituir as rotinas, o histórico e as configurações deste celular. Não dá para desfazer.';

  @override
  String get importConfirm => 'Substituir';

  @override
  String get wipeTitle => 'Apagar tudo?';

  @override
  String get wipeMessage =>
      'Isso apaga todas as rotinas, exercícios, sessões e configurações deste celular. Não dá para desfazer. Exporte seus dados antes, caso queira recuperá-los.';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get areYouSure => 'Tem certeza?';

  @override
  String get deleteEverything => 'Apagar tudo';

  @override
  String get wiped => 'Tudo foi apagado.';

  @override
  String get about => 'Sobre';

  @override
  String get whatsNew => 'Novidades';

  @override
  String get enjoying => 'Gostando do app?';

  @override
  String get exportData => 'Exportar dados';

  @override
  String get importData => 'Importar dados';

  @override
  String versionLabel(String version) {
    return 'Versão $version';
  }

  @override
  String get aboutText =>
      'Prática de guitarra e violão que funciona offline. Grátis e de código aberto, sem conta e sem anúncios.';

  @override
  String get sourceCode => 'Código-fonte';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get licences => 'Licenças de código aberto';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsLoading => 'Carregando configurações…';

  @override
  String get theme => 'Tema';

  @override
  String get practiceFields => 'Dados da prática';

  @override
  String get metronomeSound => 'Som do metrônomo';

  @override
  String get practice => 'Prática';

  @override
  String get system => 'Sistema';

  @override
  String get tempo => 'Andamento';

  @override
  String get targetBpm => 'BPM alvo';

  @override
  String get currentBpm => 'BPM atual';

  @override
  String get progressGraph => 'Gráfico de progresso';

  @override
  String get streak => 'Sequência';

  @override
  String get exerciseInfo => 'Informações do exercício';

  @override
  String get techniquesTrained => 'Técnicas trabalhadas';

  @override
  String get afterPractice => 'Depois da prática';

  @override
  String get fatigueRating => 'Nível de cansaço';

  @override
  String get qualityScore => 'Nota de qualidade';

  @override
  String get outcomeRating => 'Limpo / Instável / Falhou';

  @override
  String get outcomeNote =>
      'A progressão de andamento usa as avaliações Limpo / Instável / Falhou. Com isso desligado, as tentativas ficam sem avaliação e o andamento não avança.';

  @override
  String get hidingNote =>
      'Ocultar um campo nunca apaga o que você já registrou.';

  @override
  String get preview => 'Ouvir';

  @override
  String get packNote => 'Vale na próxima vez que o metrônomo começar.';

  @override
  String get sectionCompletion => 'Fim da seção';

  @override
  String get manual => 'Manual';

  @override
  String get manualDetail =>
      'O aviso toca, o tempo continua e você aperta Próxima.';

  @override
  String get autoAdvance => 'Avanço automático';

  @override
  String get autoAdvanceDetail =>
      'Avança ao chegar no alvo, mas nunca interrompe uma tentativa em andamento.';

  @override
  String get on => 'Ligado';

  @override
  String get needsPermission => 'Precisa de permissão';

  @override
  String get notAvailable => 'Indisponível neste aparelho';

  @override
  String get backgroundCues => 'Avisos em segundo plano';

  @override
  String get backgroundCuesOn =>
      'Os sons de fim de seção e de foco tocam mesmo com a tela bloqueada.';

  @override
  String get backgroundCuesOff =>
      'Permita alarmes precisos para que os sons de fim de seção e de foco toquem com a tela bloqueada. Sem isso, a tela bloqueada pode ficar em silêncio, a menos que o metrônomo esteja tocando. A prática funciona dos dois jeitos.';

  @override
  String get backgroundCuesEnable => 'Ativar avisos em segundo plano';

  @override
  String get suggestBreaks => 'Sugerir pausas';

  @override
  String get suggestBreaksDetail =>
      'Uma linha discreta depois de 45 minutos sem descanso, ou 25 se você contou ao Guitar DNA sobre suas mãos. Ela nunca para o tempo.';

  @override
  String get keepAwake => 'Manter a tela ligada durante a prática';

  @override
  String get keepAwakeDetail =>
      'Só enquanto há uma sessão em andamento. O tempo e o áudio não mudam.';

  @override
  String get newRoutine => 'Nova rotina';

  @override
  String get buildRoutine => 'Montar minha rotina';

  @override
  String get buildRoutineDetail =>
      'Algumas perguntas e uma rotina feita a partir das suas respostas.';

  @override
  String get createManually => 'Criar manualmente';

  @override
  String get createManuallyDetail => 'Comece com uma rotina vazia.';

  @override
  String get routineName => 'Nome da rotina';

  @override
  String get create => 'Criar';

  @override
  String get renameRoutine => 'Renomear rotina';

  @override
  String get deleteRoutineTitle => 'Excluir a rotina?';

  @override
  String deleteRoutineMessage(String name) {
    return '“$name” será removida das suas rotinas.';
  }

  @override
  String get routines => 'Rotinas';

  @override
  String get somethingWrong => 'Algo deu errado';

  @override
  String get noRoutines => 'Nenhuma rotina ainda';

  @override
  String get noRoutinesDetail =>
      'Crie uma rotina para planejar como dividir seu tempo de prática.';

  @override
  String get addRoutine => 'Rotina';

  @override
  String get needHelp => 'Quer ajuda para montar uma rotina?';

  @override
  String get needHelpDetail =>
      'Responda a algumas perguntas e receba uma rotina feita para o que você realmente quer tocar.';

  @override
  String get noSections => 'Nenhuma seção ainda';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seções',
      one: '$n seção',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Começar a praticar';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Excluir';

  @override
  String get discard => 'Descartar';

  @override
  String get keepEditing => 'Continuar editando';

  @override
  String get discardTyped => 'Descartar o que você digitou?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get addSection => 'Adicionar seção';

  @override
  String placementAddTo(String name) {
    return 'Adicionar a “$name”';
  }

  @override
  String get placementAddToDetail => 'Mantém a seção que já existe';

  @override
  String placementBoth(String section, String exercise) {
    return 'Seção: $section, exercício: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Criar outra seção “$name”';
  }

  @override
  String get placementBothDetail => 'Mantém a categoria como seção';

  @override
  String placementTopic(String name) {
    return 'Usar “$name” como seção';
  }

  @override
  String get placementTopicDetail => 'O tópico vira a própria seção';

  @override
  String get howLong => 'Quanto tempo?';

  @override
  String get minutes => 'Minutos';

  @override
  String get add => 'Adicionar';

  @override
  String get renameSection => 'Renomear seção';

  @override
  String get sectionName => 'Nome da seção';

  @override
  String get sectionLength => 'Duração da seção';

  @override
  String get deleteSectionTitle => 'Excluir a seção?';

  @override
  String deleteSectionMessage(String name) {
    return '“$name” e seus exercícios serão removidos desta rotina.';
  }

  @override
  String removedName(String name) {
    return '$name: removido';
  }

  @override
  String get undo => 'Desfazer';

  @override
  String get addExercise => 'Adicionar exercício';

  @override
  String get routineMissing => 'Rotina não encontrada';

  @override
  String get routineMissingDetail =>
      'Talvez tenha sido excluída em outra tela.';

  @override
  String get noSectionsDetail =>
      'Adicione uma seção para começar a montar esta rotina.';

  @override
  String get addSectionShort => 'Seção';

  @override
  String totalTime(String time) {
    return 'Total $time';
  }

  @override
  String get changeLength => 'Mudar duração';

  @override
  String get noExercises => 'Sem exercícios: esta seção segue só pelo tempo.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Progressão';

  @override
  String get slotHelp =>
      'Estes ajustes valem só para este lugar da rotina. Deixe um campo vazio para usar o padrão do exercício.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Não definido';

  @override
  String defaultValue(String value) {
    return 'Padrão: $value';
  }

  @override
  String get focusMinutes => 'Alvo de foco (minutos)';

  @override
  String get optional => 'Opcional';

  @override
  String get tuning => 'Afinação';

  @override
  String get tempoProgression => 'Progressão de andamento';

  @override
  String get tempoProgressionDetail =>
      'Suba o andamento com tentativas limpas repetidas';

  @override
  String get startBpm => 'BPM inicial';

  @override
  String get increaseBy => 'Aumentar em';

  @override
  String get afterClean => 'Depois deste número de tentativas limpas';

  @override
  String get save => 'Salvar';

  @override
  String get yourExercises => 'Seus exercícios';

  @override
  String get recentExercises => 'Exercícios recentes';

  @override
  String recentIn(String name) {
    return 'Recentes em $name';
  }

  @override
  String get allCategories => 'Todas as categorias';

  @override
  String get searchHint => 'Busque ou digite qualquer coisa…';

  @override
  String createNamed(String name) {
    return 'Criar “$name”';
  }

  @override
  String useAsSection(String name) {
    return 'Usar $name como seção';
  }

  @override
  String get nothingMatches =>
      'Nada encontrado. Digite um nome para criar o seu.';

  @override
  String recommendedFor(String name) {
    return 'Recomendado para $name';
  }

  @override
  String get recommended => 'Recomendado';

  @override
  String get fromOther => 'Das suas outras práticas';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String showAll(int n) {
    return 'Mostrar todos ($n)';
  }

  @override
  String get back => 'Voltar';

  @override
  String questionOf(int n, int total) {
    return 'Pergunta $n de $total';
  }

  @override
  String get seeDna => 'Ver meu Guitar DNA';

  @override
  String get q1 =>
      'Daqui a três anos, o que você quer que digam sobre o seu jeito de tocar?';

  @override
  String get q1Detail =>
      'Escolha a opção que dá vontade de pegar o instrumento.';

  @override
  String get q2 => 'Que instrumento você toca?';

  @override
  String get q2Detail =>
      'Deixa de fora o que seu instrumento ou sua mão não conseguem fazer. Pode pular.';

  @override
  String get q2With => 'Com o que você toca?';

  @override
  String get q7 => 'O que você já toca limpo?';

  @override
  String get q7Detail =>
      'Marque tudo que se aplica. Isso define o andamento inicial. Pode pular.';

  @override
  String get noneYet => 'Nada disso ainda';

  @override
  String get q3 => 'Quais guitarristas te dão vontade de praticar?';

  @override
  String q3Detail(int n) {
    return 'Até $n. Não está na lista? Digite qualquer nome. Também pode pular.';
  }

  @override
  String get searchName => 'Busque ou digite um nome';

  @override
  String addNamed(String name) {
    return 'Adicionar “$name”';
  }

  @override
  String get chosen => 'Escolhidos';

  @override
  String noneBuiltIn(String name) {
    return 'Ninguém com esse nome está na lista. Adicione “$name” e conte por que te inspira.';
  }

  @override
  String get q4 => 'O que te atrai neles?';

  @override
  String get q4Skipped =>
      'Você não escolheu guitarristas, então não há nada para responder aqui. Continue.';

  @override
  String get q4Detail =>
      'Isso importa mais que o nome. Escolha tudo que combinar.';

  @override
  String get q4None => 'Escolha pelo menos um, ou não vai mudar sua rotina.';

  @override
  String get q5 => 'Quanto dura uma sessão realista?';

  @override
  String get q5Detail =>
      'Melhor honesto do que ambicioso. Uma rotina que você termina vale mais do que uma que você abandona.';

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n horas',
      one: '$n hora',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Dias por semana';

  @override
  String get q6 => 'Em que ponto você está?';

  @override
  String get q6Detail => 'Não é um nível. É só como você se sente agora.';

  @override
  String get q8 => 'O que mais te incomoda no seu jeito de tocar?';

  @override
  String get q8Detail => 'Uma resposta. Esta pesa bastante.';

  @override
  String get q9 => 'Que mundos musicais te atraem?';

  @override
  String get q9Detail =>
      'Escolha quantos quiser, ou nenhum. São atrações, não rótulos: nada aqui decide o que você “é”.';

  @override
  String get q10 =>
      'Se pudesse resolver uma coisa da noite para o dia, qual seria?';

  @override
  String get q10Detail => 'A resposta que mais pesa em todo o questionário.';

  @override
  String get feelNotes => 'Você ainda está descobrindo onde ficam as notas.';

  @override
  String get feelShapes =>
      'Você conhece os desenhos, mas eles ainda não viram música.';

  @override
  String get feelHands => 'As mãos funcionam. As frases ainda não cantam.';

  @override
  String get feelRepeat => 'Todo solo acaba soando como o anterior.';

  @override
  String get feelStuck => 'Você pratica e nada parece sair do lugar.';

  @override
  String get yourDna => 'Seu Guitar DNA';

  @override
  String get fineTuneOptional => 'Ajuste fino (opcional)';

  @override
  String get changeMyAnswers => 'Mudar minhas respostas';

  @override
  String answerGuitar(String value) {
    return 'Instrumento: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Toca com: $value';
  }

  @override
  String answerWay(String value) {
    return 'Como você pratica: $value';
  }

  @override
  String answerProblem(String value) {
    return 'O que dá errado: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'Em breve: $value';
  }

  @override
  String answerSong(String name) {
    return 'Música: $name';
  }

  @override
  String get answerBreak => 'Mãos: De volta após uma pausa';

  @override
  String get answerStretches => 'Mãos: Sem aberturas largas';

  @override
  String get yourPath => 'Seu caminho de prática';

  @override
  String shapedBy(String names) {
    return 'Inspirado por $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '$minutes minuto',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias por semana',
      one: '$days dia por semana',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Descartar suas alterações?';

  @override
  String get fineTune => 'Ajuste fino';

  @override
  String get wayQuestion => 'Como você quer praticar?';

  @override
  String get wayDetail =>
      'Tudo nesta página é opcional. Muda as rotinas novas, não as salvas.';

  @override
  String get wayMix => 'Misture para mim';

  @override
  String get problemQuestion => 'O que costuma dar errado?';

  @override
  String get comingUpQuestion => 'Tem algo marcado?';

  @override
  String get songQuestion => 'Que música você está aprendendo?';

  @override
  String get songName => 'Nome da música';

  @override
  String get handsQuestion => 'Como estão suas mãos?';

  @override
  String get handsBreak => 'Estou voltando de uma pausa';

  @override
  String get handsStretches => 'Aberturas largas me incomodam';

  @override
  String get handsPain =>
      'Se tocar doer, pare e procure um médico ou professor.';

  @override
  String get resetDnaTitle => 'Redefinir o Guitar DNA?';

  @override
  String get resetDnaMessage =>
      'Suas respostas serão esquecidas. As rotinas salvas e tudo no histórico continuam exatamente como estão.';

  @override
  String get reset => 'Redefinir';

  @override
  String get dnaUnanswered =>
      'Você ainda não respondeu às perguntas do Guitar DNA.';

  @override
  String get dnaOptional => 'Opcional. O app funciona do mesmo jeito sem isso.';

  @override
  String get answerQuestions => 'Responder às perguntas';

  @override
  String get viewDna => 'Ver meu DNA';

  @override
  String get changeAnswers => 'Mudar minhas respostas';

  @override
  String get anotherRoutine => 'Gerar outra rotina';

  @override
  String get name => 'Nome';

  @override
  String get nameRequired => 'Dê um nome à rotina';

  @override
  String get changeSection => 'Mudar seção';

  @override
  String whyNamed(String name) {
    return 'Por que $name?';
  }

  @override
  String get addedYourself => 'Você mesmo adicionou esta seção.';

  @override
  String get close => 'Fechar';

  @override
  String get discardRoutine => 'Descartar esta rotina?';

  @override
  String get yourRoutine => 'Sua rotina';

  @override
  String get regenerate => 'Gerar de novo';

  @override
  String get nothingLeft => 'Não sobrou nada';

  @override
  String get nothingLeftDetail =>
      'Adicione uma seção ou gere de novo a partir das suas respostas.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutos',
      one: '$n minuto',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutos',
      one: '$n minuto',
    );
    return '$_temp0 · você disse $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Reordenar $name';
  }

  @override
  String get changeTopics => 'Mudar tópicos';

  @override
  String get whyThis => 'Por que isto?';

  @override
  String get remove => 'Remover';

  @override
  String get noTopics => 'Nenhum tópico escolhido';

  @override
  String get saving => 'Salvando…';

  @override
  String get saveRoutine => 'Salvar rotina';

  @override
  String get shorter => 'Mais curta';

  @override
  String get longer => 'Mais longa';

  @override
  String get set => 'Aplicar';

  @override
  String get topics => 'Tópicos';

  @override
  String get done => 'Pronto';

  @override
  String dnaSpoken(String levels) {
    return 'Seu Guitar DNA. $levels';
  }

  @override
  String get history => 'Histórico';

  @override
  String get historyLoading => 'Carregando histórico…';

  @override
  String get historyUnavailable => 'O histórico está indisponível';

  @override
  String get noSessions => 'Nenhuma sessão ainda';

  @override
  String get noSessionsDetail =>
      'Termine uma sessão na aba Prática e ela aparece aqui.';

  @override
  String get olderSessions => 'Mostrar sessões mais antigas';

  @override
  String get sectionPractice => 'prática de seção';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tentativas',
      one: '$n tentativa',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n min em pausa';
  }

  @override
  String get sessionNote => 'Anotação da sessão';

  @override
  String get sessionNoteAsk => 'Como foi a sessão?';

  @override
  String get detailAsk => 'O que você praticou?';

  @override
  String get observation => 'Observação';

  @override
  String get observationAsk => 'O que você percebeu?';

  @override
  String get deleteObservation => 'Excluir a observação?';

  @override
  String get deleteObservationDetail =>
      'A observação sai da revisão. Nada do que você praticou é afetado.';

  @override
  String get sessionReview => 'Revisão da sessão';

  @override
  String get sessionMissing => 'Sessão não encontrada';

  @override
  String get sessionMissingDetail => 'Esta sessão não está mais disponível.';

  @override
  String get sections => 'Seções';

  @override
  String get nextTime => 'Da próxima vez';

  @override
  String get notes => 'Anotações';

  @override
  String get observations => 'Observações';

  @override
  String get addObservation => 'Adicionar observação';

  @override
  String overBy(String time) {
    return '$time a mais';
  }

  @override
  String get sectionPracticeOnly =>
      'Prática de seção, sem tentativas de exercícios';

  @override
  String targetShort(String value) {
    return 'alvo $value';
  }

  @override
  String get addDetail => 'Adicionar detalhe';

  @override
  String get editDetail => 'Editar detalhe';

  @override
  String get observe => 'Observar';

  @override
  String atTarget(int bpm) {
    return 'No alvo: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Pronto para passar a $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n de $total limpas a $bpm BPM';
  }

  @override
  String get placementOnly => 'só neste lugar';

  @override
  String get addSessionNote => 'Adicione uma anotação sobre esta sessão';

  @override
  String get discardSession => 'Descartar esta sessão?';

  @override
  String get discardSessionDetail =>
      'A prática dela não vai aparecer no histórico. Não dá para desfazer.';

  @override
  String get interrupted => 'Sua sessão foi interrompida';

  @override
  String get interruptedNotSaved =>
      'Não foi possível salvar esta sessão. Ela continua aqui.';

  @override
  String get saveAndFinish => 'Salvar e terminar';

  @override
  String get interruptedLast => 'Sua última sessão foi interrompida';

  @override
  String get interruptedUnreadable =>
      'O Exercio não conseguiu ler o que foi salvo dela, então não dá para continuar. Seu histórico não foi afetado.';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'Esta sessão se estendeu';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name estava prevista para $planned e durou $actual.';
  }

  @override
  String get usePlanned => 'Usar o tempo previsto';

  @override
  String get keepFull => 'Manter o tempo todo';

  @override
  String get addSectionFirst => 'Adicione uma seção antes de praticar.';

  @override
  String get endSessionTitle => 'Encerrar esta sessão?';

  @override
  String get endSessionDetail =>
      'Tudo que você praticou até agora é salvo no histórico. A sessão não pode ser retomada.';

  @override
  String get endSession => 'Encerrar sessão';

  @override
  String get sessionNotSaved => 'Não foi possível salvar esta sessão.';

  @override
  String get pausedBig => 'PAUSADO';

  @override
  String get breakNote =>
      'Hora de uma pausa de cinco minutos. Pause e descanse as mãos.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Tempo da seção $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over além do alvo de $time';
  }

  @override
  String ofTarget(String time) {
    return 'alvo $time';
  }

  @override
  String focusNamed(String name) {
    return 'Foco: $name';
  }

  @override
  String get sessionProgress => 'Progresso da sessão';

  @override
  String percentSpoken(int n) {
    return '$n por cento';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Seção $n de $total';
  }

  @override
  String nextNamed(String name) {
    return 'A seguir: $name';
  }

  @override
  String get nothingLost =>
      'Nada foi perdido: sua prática continua aqui. Tente de novo.';

  @override
  String get retryEnding => 'Tentar encerrar de novo';

  @override
  String get finishingSession => 'Encerrando a sessão…';

  @override
  String get justPlay => 'É só tocar. Aperte Próxima quando quiser seguir.';

  @override
  String get exercises => 'Exercícios';

  @override
  String get startFocus => 'Iniciar foco';

  @override
  String selectedNamed(String name) {
    return '$name, selecionado';
  }

  @override
  String targetReached(int bpm) {
    return 'Alvo atingido: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total limpas a $bpm · próximo $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total limpas a $bpm BPM';
  }

  @override
  String get tempoDown => 'Diminuir o andamento do exercício';

  @override
  String get exerciseTempo => 'Andamento do exercício';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm batidas por minuto',
      one: '$bpm batida por minuto',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Aumentar o andamento do exercício';

  @override
  String targetTime(String time) {
    return 'alvo $time';
  }

  @override
  String get finishFocus => 'Terminar foco';

  @override
  String get howDidThatGo => 'Como foi?';

  @override
  String get clean => 'Limpo';

  @override
  String get shaky => 'Instável';

  @override
  String get failed => 'Falhou';

  @override
  String get skip => 'Pular';

  @override
  String get quality => 'Qualidade';

  @override
  String get fatigue => 'Cansaço';

  @override
  String get previous => 'Anterior';

  @override
  String get resume => 'Retomar';

  @override
  String get pause => 'Pausar';

  @override
  String get next => 'Próxima';

  @override
  String get finishing => 'Encerrando…';

  @override
  String get retryEnd => 'Tentar encerrar de novo';

  @override
  String get beforeStart => 'Antes de começar';

  @override
  String plannedTime(String time) {
    return '$time previstos';
  }

  @override
  String get advanceAuto => 'As seções avançam sozinhas';

  @override
  String get advanceManual => 'Você avança as seções';

  @override
  String get startSession => 'Iniciar sessão';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercícios',
      one: '$n exercício',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Sessão concluída';

  @override
  String get practised => 'Praticado';

  @override
  String get paused => 'Em pausa';

  @override
  String visitedOf(int n, int total) {
    return '$n de $total';
  }

  @override
  String get exerciseAttempts => 'Tentativas de exercícios';

  @override
  String get current => 'Atual';

  @override
  String get target => 'Alvo';

  @override
  String get difficulty => 'Dificuldade';

  @override
  String cleanCount(int n) {
    return '$n limpas';
  }

  @override
  String get tempoHistory => 'Histórico de andamento';

  @override
  String get noTempo => 'Nenhum andamento registrado ainda';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tentativas',
      one: '$n tentativa',
    );
    return '$_temp0, de $from a $to BPM';
  }

  @override
  String get metronome => 'Metrônomo';

  @override
  String get starting => 'Iniciando…';

  @override
  String get couldntStart => 'Não foi possível iniciar';

  @override
  String get metronomeTempo => 'Andamento do metrônomo';

  @override
  String get lockedFocus => 'Bloqueado durante o foco';

  @override
  String get metronomeDown => 'Diminuir o andamento do metrônomo';

  @override
  String get metronomeUp => 'Aumentar o andamento do metrônomo';

  @override
  String useBpm(int bpm) {
    return 'Usar $bpm BPM';
  }

  @override
  String get off => 'Desligado';

  @override
  String get language => 'Idioma';

  @override
  String get languagePhone => 'O mesmo do celular';

  @override
  String get languageNote =>
      'Algo soa errado? Conte para a gente em “Relatar um problema”, abaixo.';

  @override
  String typeWord(String word) {
    return 'Digite $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Digite $word para confirmar';
  }

  @override
  String get deleteWord => 'APAGAR';

  @override
  String get updateToOpen => 'Atualize o app para abri-los.';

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
      other: '$n horas',
      one: '$n hora',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutos',
      one: '$n minuto',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n segundos',
      one: '$n segundo',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => 'Chegue nisso aos poucos. Some uns 10 minutos por dia.';

  @override
  String get dayOff => 'Deixe um dia de folga por semana.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Um caminho de prática equilibrado.';

  @override
  String pathSummary(String names) {
    return 'Este caminho foca em: $names.';
  }

  @override
  String todayAt(String time) {
    return 'hoje às $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'ontem às $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day às $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Começa em $bpm BPM';
  }

  @override
  String get sessions => 'Sessões';

  @override
  String get attempts => 'Tentativas';

  @override
  String get playing => 'Tocando';

  @override
  String get stop => 'Parar';

  @override
  String get focus => 'Foco';
}
