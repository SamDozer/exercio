// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get failTitle => 'Exercio no pudo abrir tus datos de práctica';

  @override
  String get failRetry => 'Reintentar';

  @override
  String get failSaveCopy => 'Guardar una copia de mis datos';

  @override
  String get reportBug => 'Informar de un error';

  @override
  String get failCopied => 'Se guardó una copia de tus datos.';

  @override
  String get failAction => 'No funcionó. No se cambió nada.';

  @override
  String get browserFailed => 'No se pudo abrir el navegador.';

  @override
  String get failCopyNote =>
      'La importación no puede leer esta copia. Conserva tus datos para poder recuperarlos a mano. No la adjuntes a un informe de error: los informes son públicos y la copia contiene tus notas.';

  @override
  String get failNothingDeleted => 'No se ha borrado nada.';

  @override
  String get failDontUninstall =>
      'No desinstales la app, por favor. Eso borraría los datos.';

  @override
  String get systemFailed => 'Algo salió mal. No se cambió nada.';

  @override
  String get exported => 'Tus datos se exportaron.';

  @override
  String get imported => 'Tus datos se importaron.';

  @override
  String get importTitle => '¿Reemplazar todo?';

  @override
  String get importMessage =>
      'La copia de seguridad reemplazará las rutinas, el historial y los ajustes de este teléfono. No se puede deshacer.';

  @override
  String get importConfirm => 'Reemplazar';

  @override
  String get wipeTitle => '¿Borrar todo?';

  @override
  String get wipeMessage =>
      'Esto borra todas las rutinas, ejercicios, sesiones y ajustes de este teléfono. No se puede deshacer. Exporta antes tus datos si crees que podrías quererlos.';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get areYouSure => '¿Seguro?';

  @override
  String get deleteEverything => 'Borrar todo';

  @override
  String get wiped => 'Se borró todo.';

  @override
  String get about => 'Acerca de';

  @override
  String get whatsNew => 'Novedades';

  @override
  String get enjoying => '¿Te gusta la app?';

  @override
  String get exportData => 'Exportar datos';

  @override
  String get importData => 'Importar datos';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutText =>
      'Práctica de guitarra que funciona sin conexión. Gratis y de código abierto, sin cuenta y sin anuncios.';

  @override
  String get sourceCode => 'Código fuente';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get licences => 'Licencias de código abierto';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsLoading => 'Cargando ajustes…';

  @override
  String get theme => 'Tema';

  @override
  String get practiceFields => 'Datos de práctica';

  @override
  String get metronomeSound => 'Sonido del metrónomo';

  @override
  String get practice => 'Práctica';

  @override
  String get system => 'Sistema';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'BPM objetivo';

  @override
  String get currentBpm => 'BPM actual';

  @override
  String get progressGraph => 'Gráfico de progreso';

  @override
  String get streak => 'Racha';

  @override
  String get exerciseInfo => 'Información del ejercicio';

  @override
  String get techniquesTrained => 'Técnicas trabajadas';

  @override
  String get afterPractice => 'Después de practicar';

  @override
  String get fatigueRating => 'Nivel de cansancio';

  @override
  String get qualityScore => 'Puntuación de calidad';

  @override
  String get outcomeRating => 'Limpio / Irregular / Fallido';

  @override
  String get outcomeNote =>
      'La progresión de tempo usa las valoraciones Limpio / Irregular / Fallido. Si lo desactivas, los intentos quedan sin valorar y el tempo no avanza.';

  @override
  String get hidingNote => 'Ocultar un dato nunca borra lo que ya registraste.';

  @override
  String get preview => 'Escuchar';

  @override
  String get packNote => 'Se aplica la próxima vez que arranque el metrónomo.';

  @override
  String get sectionCompletion => 'Fin de la sección';

  @override
  String get manual => 'Manual';

  @override
  String get manualDetail =>
      'Suena el aviso, el tiempo sigue y tú pulsas Siguiente.';

  @override
  String get autoAdvance => 'Avance automático';

  @override
  String get autoAdvanceDetail =>
      'Avanza al llegar al objetivo, pero nunca interrumpe un intento en curso.';

  @override
  String get on => 'Activado';

  @override
  String get needsPermission => 'Necesita permiso';

  @override
  String get notAvailable => 'No disponible en este dispositivo';

  @override
  String get backgroundCues => 'Avisos en segundo plano';

  @override
  String get backgroundCuesOn =>
      'Los sonidos de fin de sección y de enfoque suenan incluso con la pantalla bloqueada.';

  @override
  String get backgroundCuesOff =>
      'Permite las alarmas precisas para que los sonidos de fin de sección y de enfoque suenen con la pantalla bloqueada. Sin ellas, puede que no suene nada con la pantalla bloqueada si el metrónomo está parado. La práctica funciona igual en ambos casos.';

  @override
  String get backgroundCuesEnable => 'Activar avisos en segundo plano';

  @override
  String get suggestBreaks => 'Sugerir descansos';

  @override
  String get suggestBreaksDetail =>
      'Una línea discreta tras 45 minutos sin descanso, o 25 si le contaste a Guitar DNA algo sobre tus manos. Nunca detiene el tiempo.';

  @override
  String get keepAwake => 'Mantener la pantalla encendida al practicar';

  @override
  String get keepAwakeDetail =>
      'Solo mientras hay una sesión en marcha. El tiempo y el audio no cambian.';

  @override
  String get newRoutine => 'Nueva rutina';

  @override
  String get buildRoutine => 'Crear mi rutina';

  @override
  String get buildRoutineDetail =>
      'Unas preguntas y una rutina hecha a partir de tus respuestas.';

  @override
  String get createManually => 'Crear a mano';

  @override
  String get createManuallyDetail => 'Empieza con una rutina vacía.';

  @override
  String get routineName => 'Nombre de la rutina';

  @override
  String get create => 'Crear';

  @override
  String get renameRoutine => 'Cambiar nombre de la rutina';

  @override
  String get deleteRoutineTitle => '¿Eliminar la rutina?';

  @override
  String deleteRoutineMessage(String name) {
    return '«$name» se quitará de tus rutinas.';
  }

  @override
  String get routines => 'Rutinas';

  @override
  String get somethingWrong => 'Algo salió mal';

  @override
  String get noRoutines => 'Aún no hay rutinas';

  @override
  String get noRoutinesDetail =>
      'Crea una rutina para repartir tu tiempo de práctica.';

  @override
  String get addRoutine => 'Rutina';

  @override
  String get needHelp => '¿Te ayudamos a crear una rutina?';

  @override
  String get needHelpDetail =>
      'Responde unas preguntas y recibe una rutina pensada para lo que de verdad quieres tocar.';

  @override
  String get noSections => 'Aún no hay secciones';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n secciones',
      one: '$n sección',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Empezar a practicar';

  @override
  String get rename => 'Cambiar nombre';

  @override
  String get delete => 'Eliminar';

  @override
  String get discard => 'Descartar';

  @override
  String get keepEditing => 'Seguir editando';

  @override
  String get discardTyped => '¿Descartar lo que escribiste?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get addSection => 'Añadir sección';

  @override
  String placementAddTo(String name) {
    return 'Añadir a «$name»';
  }

  @override
  String get placementAddToDetail => 'Conserva la sección que ya tienes';

  @override
  String placementBoth(String section, String exercise) {
    return 'Sección: $section, ejercicio: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Crear otra sección «$name»';
  }

  @override
  String get placementBothDetail => 'Mantiene la categoría como sección';

  @override
  String placementTopic(String name) {
    return 'Usar «$name» como sección';
  }

  @override
  String get placementTopicDetail => 'El tema pasa a ser la sección';

  @override
  String get howLong => '¿Cuánto tiempo?';

  @override
  String get minutes => 'Minutos';

  @override
  String get add => 'Añadir';

  @override
  String get renameSection => 'Cambiar nombre de la sección';

  @override
  String get sectionName => 'Nombre de la sección';

  @override
  String get sectionLength => 'Duración de la sección';

  @override
  String get deleteSectionTitle => '¿Eliminar la sección?';

  @override
  String deleteSectionMessage(String name) {
    return '«$name» y sus ejercicios se quitarán de esta rutina.';
  }

  @override
  String removedName(String name) {
    return 'Se quitó $name';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get addExercise => 'Añadir ejercicio';

  @override
  String get routineMissing => 'Rutina no encontrada';

  @override
  String get routineMissingDetail => 'Quizá se eliminó en otra pantalla.';

  @override
  String get noSectionsDetail =>
      'Añade una sección para empezar a dar forma a esta rutina.';

  @override
  String get addSectionShort => 'Sección';

  @override
  String totalTime(String time) {
    return 'Total $time';
  }

  @override
  String get changeLength => 'Cambiar duración';

  @override
  String get noExercises =>
      'Sin ejercicios: esta sección funciona solo con su tiempo.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Progresión';

  @override
  String get slotHelp =>
      'Estos ajustes solo valen para este lugar de la rutina. Deja un campo vacío para usar el valor del ejercicio.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Sin definir';

  @override
  String defaultValue(String value) {
    return 'Predeterminado: $value';
  }

  @override
  String get focusMinutes => 'Objetivo de enfoque (minutos)';

  @override
  String get optional => 'Opcional';

  @override
  String get tuning => 'Afinación';

  @override
  String get tempoProgression => 'Progresión de tempo';

  @override
  String get tempoProgressionDetail =>
      'Sube el tempo a base de intentos limpios repetidos';

  @override
  String get startBpm => 'BPM inicial';

  @override
  String get increaseBy => 'Aumentar en';

  @override
  String get afterClean => 'Tras este número de intentos limpios';

  @override
  String get save => 'Guardar';

  @override
  String get yourExercises => 'Tus ejercicios';

  @override
  String get recentExercises => 'Ejercicios recientes';

  @override
  String recentIn(String name) {
    return 'Recientes en $name';
  }

  @override
  String get allCategories => 'Todas las categorías';

  @override
  String get searchHint => 'Busca o escribe lo que quieras…';

  @override
  String createNamed(String name) {
    return 'Crear «$name»';
  }

  @override
  String useAsSection(String name) {
    return 'Usar $name como sección';
  }

  @override
  String get nothingMatches =>
      'Sin resultados. Escribe un nombre para crear el tuyo.';

  @override
  String recommendedFor(String name) {
    return 'Recomendado para $name';
  }

  @override
  String get recommended => 'Recomendado';

  @override
  String get fromOther => 'De tus otras prácticas';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String showAll(int n) {
    return 'Mostrar los $n';
  }

  @override
  String get back => 'Atrás';

  @override
  String questionOf(int n, int total) {
    return 'Pregunta $n de $total';
  }

  @override
  String get seeDna => 'Ver mi Guitar DNA';

  @override
  String get q1 =>
      'Dentro de tres años, ¿qué quieres que digan de tu forma de tocar?';

  @override
  String get q1Detail => 'Elige lo que te dé ganas de coger la guitarra.';

  @override
  String get q2 => '¿Qué guitarra tocas?';

  @override
  String get q2Detail =>
      'Deja fuera lo que tu guitarra o tu mano no pueden hacer. Puedes saltarla.';

  @override
  String get q2With => '¿Con qué tocas?';

  @override
  String get q7 => '¿Qué te sale ya limpio?';

  @override
  String get q7Detail =>
      'Marca todo lo que corresponda. Define el tempo inicial. Puedes saltarla.';

  @override
  String get noneYet => 'Nada de esto todavía';

  @override
  String get q3 => '¿Qué guitarristas te dan ganas de practicar?';

  @override
  String q3Detail(int n) {
    return 'Hasta $n. ¿No está en la lista? Escribe cualquier nombre. También puedes saltarla.';
  }

  @override
  String get searchName => 'Busca o escribe un nombre';

  @override
  String addNamed(String name) {
    return 'Añadir «$name»';
  }

  @override
  String get chosen => 'Elegidos';

  @override
  String noneBuiltIn(String name) {
    return 'No hay nadie con ese nombre en la lista. Añade «$name» y cuéntanos por qué te inspira.';
  }

  @override
  String get q4 => '¿Qué te gusta de su forma de tocar?';

  @override
  String get q4Skipped =>
      'No elegiste guitarristas, así que aquí no hay nada que responder. Continúa.';

  @override
  String get q4Detail =>
      'Esto importa más que el nombre. Elige todo lo que encaje.';

  @override
  String get q4None => 'Elige al menos una opción o no cambiará tu rutina.';

  @override
  String get q5 => '¿Cuánto dura una sesión realista?';

  @override
  String get q5Detail =>
      'Mejor sincero que ambicioso. Una rutina que terminas vale más que una que abandonas.';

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
  String get daysPerWeek => 'Días por semana';

  @override
  String get q6 => '¿En qué punto estás?';

  @override
  String get q6Detail => 'No es un nivel. Solo cómo lo sientes ahora.';

  @override
  String get q8 => '¿Qué es lo que más te molesta de tu forma de tocar?';

  @override
  String get q8Detail => 'Una sola respuesta. Esta cuenta mucho.';

  @override
  String get q9 => '¿Qué mundos musicales te atraen?';

  @override
  String get q9Detail =>
      'Elige los que quieras, o ninguno. Son atracciones, no etiquetas: aquí nada decide lo que «eres».';

  @override
  String get q10 =>
      'Si pudieras arreglar una cosa de la noche a la mañana, ¿cuál sería?';

  @override
  String get q10Detail => 'La respuesta que más pesa de todo el cuestionario.';

  @override
  String get feelNotes => 'Todavía estás buscando dónde están las notas.';

  @override
  String get feelShapes =>
      'Te sabes las formas, pero aún no se conectan con la música.';

  @override
  String get feelHands => 'Las manos funcionan. Las frases aún no cantan.';

  @override
  String get feelRepeat => 'Cada solo acaba sonando como el anterior.';

  @override
  String get feelStuck => 'Practicas y nada parece moverse.';

  @override
  String get yourDna => 'Tu Guitar DNA';

  @override
  String get fineTuneOptional => 'Afinar detalles (opcional)';

  @override
  String get changeMyAnswers => 'Cambiar mis respuestas';

  @override
  String answerGuitar(String value) {
    return 'Guitarra: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Tocas con: $value';
  }

  @override
  String answerWay(String value) {
    return 'Cómo practicas: $value';
  }

  @override
  String answerProblem(String value) {
    return 'Qué sale mal: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'A la vista: $value';
  }

  @override
  String answerSong(String name) {
    return 'Canción: $name';
  }

  @override
  String get answerBreak => 'Manos: De vuelta tras una pausa';

  @override
  String get answerStretches => 'Manos: Sin extensiones amplias';

  @override
  String get yourPath => 'Tu camino de práctica';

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
      other: '$days días por semana',
      one: '$days día por semana',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => '¿Descartar los cambios?';

  @override
  String get fineTune => 'Afinar detalles';

  @override
  String get wayQuestion => '¿Cómo quieres practicar?';

  @override
  String get wayDetail =>
      'Todo en esta página es opcional. Cambia las rutinas nuevas, no las guardadas.';

  @override
  String get wayMix => 'Combínalo por mí';

  @override
  String get problemQuestion => '¿Qué suele salir mal?';

  @override
  String get comingUpQuestion => '¿Tienes algo a la vista?';

  @override
  String get songQuestion => '¿Qué canción estás aprendiendo?';

  @override
  String get songName => 'Nombre de la canción';

  @override
  String get handsQuestion => '¿Cómo están tus manos?';

  @override
  String get handsBreak => 'Vuelvo después de una pausa';

  @override
  String get handsStretches => 'Las extensiones amplias me molestan';

  @override
  String get handsPain =>
      'Si tocar duele, para y consulta a un médico o a un profesor.';

  @override
  String get resetDnaTitle => '¿Restablecer Guitar DNA?';

  @override
  String get resetDnaMessage =>
      'Se olvidarán tus respuestas. Las rutinas guardadas y todo el historial se quedan tal como están.';

  @override
  String get reset => 'Restablecer';

  @override
  String get dnaUnanswered => 'No has respondido las preguntas de Guitar DNA.';

  @override
  String get dnaOptional =>
      'Opcional. La app funciona exactamente igual sin esto.';

  @override
  String get answerQuestions => 'Responder las preguntas';

  @override
  String get viewDna => 'Ver mi DNA';

  @override
  String get changeAnswers => 'Cambiar mis respuestas';

  @override
  String get anotherRoutine => 'Generar otra rutina';

  @override
  String get name => 'Nombre';

  @override
  String get nameRequired => 'Ponle un nombre a la rutina';

  @override
  String get changeSection => 'Cambiar sección';

  @override
  String whyNamed(String name) {
    return '¿Por qué $name?';
  }

  @override
  String get addedYourself => 'Añadiste esta sección tú.';

  @override
  String get close => 'Cerrar';

  @override
  String get discardRoutine => '¿Descartar esta rutina?';

  @override
  String get yourRoutine => 'Tu rutina';

  @override
  String get regenerate => 'Volver a generar';

  @override
  String get nothingLeft => 'No queda nada';

  @override
  String get nothingLeftDetail =>
      'Añade una sección o vuelve a generar a partir de tus respuestas.';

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
    return '$_temp0 · dijiste $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Reordenar $name';
  }

  @override
  String get changeTopics => 'Cambiar temas';

  @override
  String get whyThis => '¿Por qué esto?';

  @override
  String get remove => 'Quitar';

  @override
  String get noTopics => 'Sin temas elegidos';

  @override
  String get saving => 'Guardando…';

  @override
  String get saveRoutine => 'Guardar rutina';

  @override
  String get shorter => 'Más corta';

  @override
  String get longer => 'Más larga';

  @override
  String get set => 'Aplicar';

  @override
  String get topics => 'Temas';

  @override
  String get done => 'Listo';

  @override
  String dnaSpoken(String levels) {
    return 'Tu Guitar DNA. $levels';
  }

  @override
  String get history => 'Historial';

  @override
  String get historyLoading => 'Cargando historial…';

  @override
  String get historyUnavailable => 'El historial no está disponible';

  @override
  String get noSessions => 'Aún no hay sesiones';

  @override
  String get noSessionsDetail =>
      'Termina una sesión desde la pestaña Práctica y aparecerá aquí.';

  @override
  String get olderSessions => 'Mostrar sesiones anteriores';

  @override
  String get sectionPractice => 'práctica de sección';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n intentos',
      one: '$n intento',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n min en pausa';
  }

  @override
  String get sessionNote => 'Nota de la sesión';

  @override
  String get sessionNoteAsk => '¿Qué tal fue la sesión?';

  @override
  String get detailAsk => '¿Qué practicaste?';

  @override
  String get observation => 'Observación';

  @override
  String get observationAsk => '¿Qué notaste?';

  @override
  String get deleteObservation => '¿Eliminar la observación?';

  @override
  String get deleteObservationDetail =>
      'La observación se quita de la revisión. Nada de lo que practicaste cambia.';

  @override
  String get sessionReview => 'Revisión de la sesión';

  @override
  String get sessionMissing => 'Sesión no encontrada';

  @override
  String get sessionMissingDetail => 'Esta sesión ya no está disponible.';

  @override
  String get sections => 'Secciones';

  @override
  String get nextTime => 'La próxima vez';

  @override
  String get notes => 'Notas';

  @override
  String get observations => 'Observaciones';

  @override
  String get addObservation => 'Añadir observación';

  @override
  String overBy(String time) {
    return '$time de más';
  }

  @override
  String get sectionPracticeOnly =>
      'Práctica de sección, sin intentos de ejercicios';

  @override
  String targetShort(String value) {
    return 'objetivo $value';
  }

  @override
  String get addDetail => 'Añadir detalle';

  @override
  String get editDetail => 'Editar detalle';

  @override
  String get observe => 'Observar';

  @override
  String atTarget(int bpm) {
    return 'Objetivo alcanzado: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Listo para pasar a $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n de $total limpios a $bpm BPM';
  }

  @override
  String get placementOnly => 'solo en este lugar';

  @override
  String get addSessionNote => 'Añade una nota sobre esta sesión';

  @override
  String get discardSession => '¿Descartar esta sesión?';

  @override
  String get discardSessionDetail =>
      'Lo practicado no aparecerá en el historial. No se puede deshacer.';

  @override
  String get interrupted => 'Tu sesión se interrumpió';

  @override
  String get interruptedNotSaved =>
      'No se pudo guardar esta sesión. Sigue aquí.';

  @override
  String get saveAndFinish => 'Guardar y terminar';

  @override
  String get interruptedLast => 'Tu última sesión se interrumpió';

  @override
  String get interruptedUnreadable =>
      'Exercio no pudo leer lo que se guardó de ella, así que no se puede continuar. Tu historial no cambia.';

  @override
  String get ok => 'Aceptar';

  @override
  String get ranLong => 'Esta sesión se alargó';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name estaba prevista para $planned y duró $actual.';
  }

  @override
  String get usePlanned => 'Usar el tiempo previsto';

  @override
  String get keepFull => 'Conservar todo el tiempo';

  @override
  String get addSectionFirst => 'Añade una sección antes de practicar.';

  @override
  String get endSessionTitle => '¿Terminar esta sesión?';

  @override
  String get endSessionDetail =>
      'Todo lo practicado hasta ahora se guarda en el historial. La sesión no se puede retomar.';

  @override
  String get endSession => 'Terminar sesión';

  @override
  String get sessionNotSaved => 'No se pudo guardar esta sesión.';

  @override
  String get pausedBig => 'EN PAUSA';

  @override
  String get breakNote =>
      'Hora de un descanso de cinco minutos. Pausa y descansa las manos.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Tiempo de sección $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over sobre el objetivo de $time';
  }

  @override
  String ofTarget(String time) {
    return 'objetivo $time';
  }

  @override
  String focusNamed(String name) {
    return 'Enfoque: $name';
  }

  @override
  String get sessionProgress => 'Progreso de la sesión';

  @override
  String percentSpoken(int n) {
    return '$n por ciento';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Sección $n de $total';
  }

  @override
  String nextNamed(String name) {
    return 'Siguiente: $name';
  }

  @override
  String get nothingLost =>
      'No se perdió nada: tu práctica sigue aquí. Inténtalo de nuevo.';

  @override
  String get retryEnding => 'Volver a intentar terminar';

  @override
  String get finishingSession => 'Terminando la sesión…';

  @override
  String get justPlay => 'Solo toca. Pulsa Siguiente cuando quieras seguir.';

  @override
  String get exercises => 'Ejercicios';

  @override
  String get startFocus => 'Iniciar enfoque';

  @override
  String selectedNamed(String name) {
    return '$name, seleccionado';
  }

  @override
  String targetReached(int bpm) {
    return 'Objetivo alcanzado: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total limpios a $bpm · siguiente $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total limpios a $bpm BPM';
  }

  @override
  String get tempoDown => 'Bajar el tempo del ejercicio';

  @override
  String get exerciseTempo => 'Tempo del ejercicio';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm pulsos por minuto',
      one: '$bpm pulso por minuto',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Subir el tempo del ejercicio';

  @override
  String targetTime(String time) {
    return 'objetivo $time';
  }

  @override
  String get finishFocus => 'Terminar enfoque';

  @override
  String get howDidThatGo => '¿Qué tal salió?';

  @override
  String get clean => 'Limpio';

  @override
  String get shaky => 'Irregular';

  @override
  String get failed => 'Fallido';

  @override
  String get skip => 'Omitir';

  @override
  String get quality => 'Calidad';

  @override
  String get fatigue => 'Cansancio';

  @override
  String get previous => 'Anterior';

  @override
  String get resume => 'Reanudar';

  @override
  String get pause => 'Pausar';

  @override
  String get next => 'Siguiente';

  @override
  String get finishing => 'Terminando…';

  @override
  String get retryEnd => 'Volver a intentar terminar';

  @override
  String get beforeStart => 'Antes de empezar';

  @override
  String plannedTime(String time) {
    return '$time previstos';
  }

  @override
  String get advanceAuto => 'Las secciones avanzan solas';

  @override
  String get advanceManual => 'Tú avanzas las secciones';

  @override
  String get startSession => 'Empezar sesión';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios',
      one: '$n ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Sesión completada';

  @override
  String get practised => 'Practicado';

  @override
  String get paused => 'En pausa';

  @override
  String visitedOf(int n, int total) {
    return '$n de $total';
  }

  @override
  String get exerciseAttempts => 'Intentos de ejercicios';

  @override
  String get current => 'Actual';

  @override
  String get target => 'Objetivo';

  @override
  String get difficulty => 'Dificultad';

  @override
  String cleanCount(int n) {
    return '$n limpios';
  }

  @override
  String get tempoHistory => 'Historial de tempo';

  @override
  String get noTempo => 'Aún no hay tempo registrado';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n intentos',
      one: '$n intento',
    );
    return '$_temp0, de $from a $to BPM';
  }

  @override
  String get metronome => 'Metrónomo';

  @override
  String get starting => 'Iniciando…';

  @override
  String get couldntStart => 'No se pudo iniciar';

  @override
  String get metronomeTempo => 'Tempo del metrónomo';

  @override
  String get lockedFocus => 'Bloqueado durante el enfoque';

  @override
  String get metronomeDown => 'Bajar el tempo del metrónomo';

  @override
  String get metronomeUp => 'Subir el tempo del metrónomo';

  @override
  String useBpm(int bpm) {
    return 'Usar $bpm BPM';
  }

  @override
  String get off => 'Desactivado';

  @override
  String get language => 'Idioma';

  @override
  String get languagePhone => 'El del teléfono';

  @override
  String get languageNote =>
      '¿Algo suena mal? Cuéntanoslo con «Informar de un error», más abajo.';

  @override
  String typeWord(String word) {
    return 'Escribe $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get deleteWord => 'BORRAR';

  @override
  String get updateToOpen => 'Actualiza la app para abrirlos.';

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
  String get buildUp =>
      'Llega hasta aquí poco a poco. Suma unos 10 minutos al día.';

  @override
  String get dayOff => 'Deja un día libre a la semana.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Un camino de práctica equilibrado.';

  @override
  String pathSummary(String names) {
    return 'Este camino se centra en: $names.';
  }

  @override
  String todayAt(String time) {
    return 'hoy a las $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'ayer a las $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day a las $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Empieza a $bpm BPM';
  }

  @override
  String get sessions => 'Sesiones';

  @override
  String get attempts => 'Intentos';

  @override
  String get playing => 'Sonando';

  @override
  String get stop => 'Detener';

  @override
  String get focus => 'Enfoque';
}
