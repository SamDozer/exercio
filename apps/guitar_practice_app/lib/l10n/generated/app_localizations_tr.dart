// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get failTitle => 'Exercio çalışma verilerinizi açamadı';

  @override
  String get failRetry => 'Yeniden dene';

  @override
  String get failSaveCopy => 'Verilerimin bir kopyasını kaydet';

  @override
  String get reportBug => 'Hata bildir';

  @override
  String get failCopied => 'Verilerinizin bir kopyası kaydedildi.';

  @override
  String get failAction => 'İşe yaramadı. Hiçbir şey değişmedi.';

  @override
  String get browserFailed => 'Tarayıcı açılamadı.';

  @override
  String get failCopyNote =>
      'İçe aktarma bu kopyayı okuyamaz. Kopya, verilerinizi elle kurtarılabilmeleri için saklar. Hata bildirimine eklemeyin: bildirimler herkese açıktır ve kopyada notlarınız bulunur.';

  @override
  String get failNothingDeleted => 'Hiçbir şey silinmedi.';

  @override
  String get failDontUninstall =>
      'Lütfen uygulamayı kaldırmayın. Bu, verileri siler.';

  @override
  String get systemFailed => 'Bir şeyler ters gitti. Hiçbir şey değişmedi.';

  @override
  String get exported => 'Verileriniz dışa aktarıldı.';

  @override
  String get imported => 'Verileriniz içe aktarıldı.';

  @override
  String get importTitle => 'Her şey değiştirilsin mi?';

  @override
  String get importMessage =>
      'Bu telefondaki programlar, geçmiş ve ayarlar yedekle değiştirilecek. Bu geri alınamaz.';

  @override
  String get importConfirm => 'Değiştir';

  @override
  String get wipeTitle => 'Her şey silinsin mi?';

  @override
  String get wipeMessage =>
      'Bu, telefondaki bütün programları, egzersizleri, oturumları ve ayarları siler. Geri alınamaz. İleride lazım olabilirse önce verilerinizi dışa aktarın.';

  @override
  String get continueLabel => 'Devam';

  @override
  String get areYouSure => 'Emin misiniz?';

  @override
  String get deleteEverything => 'Her şeyi sil';

  @override
  String get wiped => 'Her şey silindi.';

  @override
  String get about => 'Hakkında';

  @override
  String get whatsNew => 'Yenilikler';

  @override
  String get enjoying => 'Uygulamayı beğendiniz mi?';

  @override
  String get exportData => 'Verileri dışa aktar';

  @override
  String get importData => 'Verileri içe aktar';

  @override
  String versionLabel(String version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutText =>
      'İnternetsiz çalışan gitar pratiği. Ücretsiz ve açık kaynak; hesap yok, reklam yok.';

  @override
  String get sourceCode => 'Kaynak kodu';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get licences => 'Açık kaynak lisansları';

  @override
  String get settings => 'Ayarlar';

  @override
  String get settingsLoading => 'Ayarlar yükleniyor…';

  @override
  String get theme => 'Tema';

  @override
  String get practiceFields => 'Çalışma bilgileri';

  @override
  String get metronomeSound => 'Metronom sesi';

  @override
  String get practice => 'Çalışma';

  @override
  String get system => 'Sistem';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'Hedef BPM';

  @override
  String get currentBpm => 'Şu anki BPM';

  @override
  String get progressGraph => 'İlerleme grafiği';

  @override
  String get streak => 'Seri';

  @override
  String get exerciseInfo => 'Egzersiz bilgisi';

  @override
  String get techniquesTrained => 'Çalışılan teknikler';

  @override
  String get afterPractice => 'Çalışmadan sonra';

  @override
  String get fatigueRating => 'Yorgunluk puanı';

  @override
  String get qualityScore => 'Kalite puanı';

  @override
  String get outcomeRating => 'Temiz / Sallantılı / Olmadı';

  @override
  String get outcomeNote =>
      'Tempo artışı Temiz / Sallantılı / Olmadı puanlarına göre ilerler. Kapalıyken denemeler puansız kalır ve tempo artmaz.';

  @override
  String get hidingNote =>
      'Bir alanı gizlemek, daha önce kaydettiklerinizi asla silmez.';

  @override
  String get preview => 'Dinle';

  @override
  String get packNote => 'Metronom bir sonraki başlatmada bu sesi kullanır.';

  @override
  String get sectionCompletion => 'Bölüm sonu';

  @override
  String get manual => 'Elle';

  @override
  String get manualDetail =>
      'Uyarı çalar, süre işlemeye devam eder ve siz Sonraki\'ye basarsınız.';

  @override
  String get autoAdvance => 'Otomatik geçiş';

  @override
  String get autoAdvanceDetail =>
      'Hedefe gelince ilerler ama süren bir denemeyi asla kesmez.';

  @override
  String get on => 'Açık';

  @override
  String get needsPermission => 'İzin gerekiyor';

  @override
  String get notAvailable => 'Bu cihazda kullanılamıyor';

  @override
  String get backgroundCues => 'Arka planda uyarılar';

  @override
  String get backgroundCuesOn =>
      'Bölüm ve odak hedefi sesleri ekran kilitliyken de çalar.';

  @override
  String get backgroundCuesOff =>
      'Bölüm ve odak hedefi seslerinin ekran kilitliyken çalması için kesin alarmlara izin verin. İzin yoksa metronom çalmıyorken kilitli ekranda ses çıkmayabilir. Çalışma her iki durumda da işler.';

  @override
  String get backgroundCuesEnable => 'Arka planda uyarıları aç';

  @override
  String get suggestBreaks => 'Mola öner';

  @override
  String get suggestBreaksDetail =>
      'Dinlenmeden geçen 45 dakikadan sonra, Guitar DNA\'ya ellerinizden söz ettiyseniz 25 dakikadan sonra sakin bir satır. Süreyi asla durdurmaz.';

  @override
  String get keepAwake => 'Çalışırken ekranı açık tut';

  @override
  String get keepAwakeDetail =>
      'Yalnızca oturum sürerken. Süre ve ses etkilenmez.';

  @override
  String get newRoutine => 'Yeni program';

  @override
  String get buildRoutine => 'Programımı hazırla';

  @override
  String get buildRoutineDetail =>
      'Birkaç soru, ardından yanıtlarınıza göre bir program.';

  @override
  String get createManually => 'Elle oluştur';

  @override
  String get createManuallyDetail => 'Boş bir programla başlayın.';

  @override
  String get routineName => 'Program adı';

  @override
  String get create => 'Oluştur';

  @override
  String get renameRoutine => 'Programı yeniden adlandır';

  @override
  String get deleteRoutineTitle => 'Program silinsin mi?';

  @override
  String deleteRoutineMessage(String name) {
    return '\"$name\" programlarınızdan kaldırılacak.';
  }

  @override
  String get routines => 'Programlar';

  @override
  String get somethingWrong => 'Bir şeyler ters gitti';

  @override
  String get noRoutines => 'Henüz program yok';

  @override
  String get noRoutinesDetail =>
      'Çalışma sürenizi bölmek için bir program oluşturun.';

  @override
  String get addRoutine => 'Program';

  @override
  String get needHelp => 'Program hazırlamak için yardım ister misiniz?';

  @override
  String get needHelpDetail =>
      'Birkaç soruyu yanıtlayın, gerçekten çalmak istediklerinize göre bir program alın.';

  @override
  String get noSections => 'Henüz bölüm yok';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bölüm',
      one: '$n bölüm',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Çalışmaya başla';

  @override
  String get rename => 'Yeniden adlandır';

  @override
  String get delete => 'Sil';

  @override
  String get discard => 'Vazgeç';

  @override
  String get keepEditing => 'Düzenlemeye devam et';

  @override
  String get discardTyped => 'Yazdıklarınızdan vazgeçilsin mi?';

  @override
  String get cancel => 'İptal';

  @override
  String get addSection => 'Bölüm ekle';

  @override
  String placementAddTo(String name) {
    return '\"$name\" bölümüne ekle';
  }

  @override
  String get placementAddToDetail => 'Mevcut bölümünüz kalır';

  @override
  String placementBoth(String section, String exercise) {
    return 'Bölüm: $section, egzersiz: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Bir \"$name\" bölümü daha oluştur';
  }

  @override
  String get placementBothDetail => 'Bölüm olarak kategori kalır';

  @override
  String placementTopic(String name) {
    return '\"$name\" bölüm olsun';
  }

  @override
  String get placementTopicDetail => 'Konunun kendisi bölüm olur';

  @override
  String get howLong => 'Ne kadar?';

  @override
  String get minutes => 'Dakika';

  @override
  String get add => 'Ekle';

  @override
  String get renameSection => 'Bölümü yeniden adlandır';

  @override
  String get sectionName => 'Bölüm adı';

  @override
  String get sectionLength => 'Bölüm süresi';

  @override
  String get deleteSectionTitle => 'Bölüm silinsin mi?';

  @override
  String deleteSectionMessage(String name) {
    return '\"$name\" ve egzersizleri bu programdan kaldırılacak.';
  }

  @override
  String removedName(String name) {
    return '$name kaldırıldı';
  }

  @override
  String get undo => 'Geri al';

  @override
  String get addExercise => 'Egzersiz ekle';

  @override
  String get routineMissing => 'Program bulunamadı';

  @override
  String get routineMissingDetail => 'Başka bir ekranda silinmiş olabilir.';

  @override
  String get noSectionsDetail =>
      'Bu programı kurmaya başlamak için bir bölüm ekleyin.';

  @override
  String get addSectionShort => 'Bölüm';

  @override
  String totalTime(String time) {
    return 'Toplam $time';
  }

  @override
  String get changeLength => 'Süreyi değiştir';

  @override
  String get noExercises => 'Egzersiz yok; bu bölüm yalnızca süreyle ilerler.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'İlerleme';

  @override
  String get slotHelp =>
      'Buradaki ayarlar yalnızca programın bu yeri için geçerlidir. Egzersizin kendi değerini kullanmak için alanı boş bırakın.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Ayarlanmadı';

  @override
  String defaultValue(String value) {
    return 'Varsayılan: $value';
  }

  @override
  String get focusMinutes => 'Odak hedefi (dakika)';

  @override
  String get optional => 'İsteğe bağlı';

  @override
  String get tuning => 'Akort';

  @override
  String get tempoProgression => 'Tempo ilerlemesi';

  @override
  String get tempoProgressionDetail =>
      'Temiz denemeler tekrarlandıkça tempoyu yükseltin';

  @override
  String get startBpm => 'Başlangıç BPM';

  @override
  String get increaseBy => 'Artış';

  @override
  String get afterClean => 'Bu kadar temiz denemeden sonra';

  @override
  String get save => 'Kaydet';

  @override
  String get yourExercises => 'Egzersizleriniz';

  @override
  String get recentExercises => 'Son egzersizler';

  @override
  String recentIn(String name) {
    return '$name içinde son kullanılanlar';
  }

  @override
  String get allCategories => 'Tüm kategoriler';

  @override
  String get searchHint => 'Arayın ya da bir şey yazın…';

  @override
  String createNamed(String name) {
    return '\"$name\" oluştur';
  }

  @override
  String useAsSection(String name) {
    return '$name bölüm olsun';
  }

  @override
  String get nothingMatches =>
      'Sonuç yok. Kendinizinkini oluşturmak için bir ad yazın.';

  @override
  String recommendedFor(String name) {
    return '$name için önerilenler';
  }

  @override
  String get recommended => 'Önerilen';

  @override
  String get fromOther => 'Diğer çalışmalarınızdan';

  @override
  String get showLess => 'Daha az göster';

  @override
  String showAll(int n) {
    return 'Tümünü göster ($n)';
  }

  @override
  String get back => 'Geri';

  @override
  String questionOf(int n, int total) {
    return 'Soru $n / $total';
  }

  @override
  String get seeDna => 'Guitar DNA\'mı gör';

  @override
  String get q1 => 'Üç yıl sonra çalışınız hakkında ne denmesini istersiniz?';

  @override
  String get q1Detail => 'Gitarı hemen elinize alma isteği vereni seçin.';

  @override
  String get q2 => 'Hangi gitarı çalıyorsunuz?';

  @override
  String get q2Detail =>
      'Gitarınızın ya da elinizin yapamayacağı şeyleri dışarıda bırakır. Atlayabilirsiniz.';

  @override
  String get q2With => 'Neyle çalıyorsunuz?';

  @override
  String get q7 => 'Neleri şimdiden temiz çalıyorsunuz?';

  @override
  String get q7Detail =>
      'Uyanların hepsini işaretleyin. Başlangıç temposunu belirler. Atlayabilirsiniz.';

  @override
  String get noneYet => 'Henüz hiçbiri';

  @override
  String get q3 => 'Hangi gitaristler sizde çalışma isteği uyandırıyor?';

  @override
  String q3Detail(int n) {
    return 'En fazla $n. Listede yok mu? İstediğiniz adı yazın. Atlayabilirsiniz de.';
  }

  @override
  String get searchName => 'Ad arayın ya da yazın';

  @override
  String addNamed(String name) {
    return '\"$name\" ekle';
  }

  @override
  String get chosen => 'Seçilenler';

  @override
  String noneBuiltIn(String name) {
    return 'Listede bu adda biri yok. \"$name\" adını ekleyin ve size neden ilham verdiğini söyleyin.';
  }

  @override
  String get q4 => 'Onlarda sizi çeken ne?';

  @override
  String get q4Skipped =>
      'Gitarist seçmeyi atladınız, burada söylenecek bir şey yok. Devam edin.';

  @override
  String get q4Detail => 'Bu, addan daha önemli. Uyan her şeyi seçin.';

  @override
  String get q4None => 'En az birini seçin, yoksa programınızı değiştirmez.';

  @override
  String get q5 => 'Gerçekçi bir oturum ne kadar sürer?';

  @override
  String get q5Detail =>
      'Dürüst olmak iddialı olmaktan iyidir. Bitirdiğiniz bir program, yarım bıraktığınızdan değerlidir.';

  @override
  String minutesShort(int n) {
    return '$n dk';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n saat',
      one: '$n saat',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Haftada gün sayısı';

  @override
  String get q6 => 'Şu an neredesiniz?';

  @override
  String get q6Detail => 'Seviye değil. Yalnızca şu anki hissiniz.';

  @override
  String get q8 => 'Çalışınızda sizi en çok ne rahatsız ediyor?';

  @override
  String get q8Detail => 'Tek yanıt. Bunun ağırlığı büyük.';

  @override
  String get q9 => 'Hangi müzik dünyaları sizi çekiyor?';

  @override
  String get q9Detail =>
      'İstediğiniz kadar seçin ya da hiç seçmeyin. Bunlar eğilim, etiket değil; burada hiçbir şey sizin ne \"olduğunuza\" karar vermez.';

  @override
  String get q10 => 'Bir gecede tek bir şeyi düzeltebilseydiniz bu ne olurdu?';

  @override
  String get q10Detail => 'Bütün soruların içinde ağırlığı en büyük yanıt.';

  @override
  String get feelNotes => 'Notaların yerini hâlâ arıyorsunuz.';

  @override
  String get feelShapes =>
      'Kalıpları biliyorsunuz ama henüz müziğe bağlanmıyorlar.';

  @override
  String get feelHands =>
      'Elleriniz çalışıyor. Cümleler henüz şarkı söylemiyor.';

  @override
  String get feelRepeat => 'Her solo bir öncekine benziyor.';

  @override
  String get feelStuck => 'Çalışıyorsunuz ama hiçbir şey ilerlemiyor gibi.';

  @override
  String get yourDna => 'Guitar DNA\'nız';

  @override
  String get fineTuneOptional => 'İnce ayar (isteğe bağlı)';

  @override
  String get changeMyAnswers => 'Yanıtlarımı değiştir';

  @override
  String answerGuitar(String value) {
    return 'Gitar: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Çalma aracı: $value';
  }

  @override
  String answerWay(String value) {
    return 'Çalışma biçiminiz: $value';
  }

  @override
  String answerProblem(String value) {
    return 'Ters giden: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'Yaklaşan: $value';
  }

  @override
  String answerSong(String name) {
    return 'Şarkı: $name';
  }

  @override
  String get answerBreak => 'Eller: Aradan sonra dönüş';

  @override
  String get answerStretches => 'Eller: Geniş açılış yok';

  @override
  String get yourPath => 'Çalışma yolunuz';

  @override
  String shapedBy(String names) {
    return 'İlham verenler: $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'haftada $days gün',
      one: 'haftada $days gün',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Değişikliklerden vazgeçilsin mi?';

  @override
  String get fineTune => 'İnce ayar';

  @override
  String get wayQuestion => 'Nasıl çalışmak istersiniz?';

  @override
  String get wayDetail =>
      'Bu sayfadaki her şey isteğe bağlı. Kayıtlı programları değil, yenilerini değiştirir.';

  @override
  String get wayMix => 'Benim için karıştır';

  @override
  String get problemQuestion => 'Genelde ne ters gider?';

  @override
  String get comingUpQuestion => 'Yaklaşan bir şey var mı?';

  @override
  String get songQuestion => 'Hangi şarkıyı öğreniyorsunuz?';

  @override
  String get songName => 'Şarkı adı';

  @override
  String get handsQuestion => 'Elleriniz nasıl?';

  @override
  String get handsBreak => 'Bir aradan sonra dönüyorum';

  @override
  String get handsStretches => 'Geniş açılışlar beni zorluyor';

  @override
  String get handsPain =>
      'Çalmak acı veriyorsa durun ve bir doktora ya da öğretmene danışın.';

  @override
  String get resetDnaTitle => 'Guitar DNA sıfırlansın mı?';

  @override
  String get resetDnaMessage =>
      'Yanıtlarınız unutulacak. Kayıtlı programlar ve geçmişteki her şey olduğu gibi kalır.';

  @override
  String get reset => 'Sıfırla';

  @override
  String get dnaUnanswered => 'Guitar DNA sorularını henüz yanıtlamadınız.';

  @override
  String get dnaOptional =>
      'İsteğe bağlı. Uygulama bu olmadan da aynı şekilde çalışır.';

  @override
  String get answerQuestions => 'Soruları yanıtla';

  @override
  String get viewDna => 'DNA\'mı gör';

  @override
  String get changeAnswers => 'Yanıtlarımı değiştir';

  @override
  String get anotherRoutine => 'Başka bir program üret';

  @override
  String get name => 'Ad';

  @override
  String get nameRequired => 'Programa bir ad verin';

  @override
  String get changeSection => 'Bölümü değiştir';

  @override
  String whyNamed(String name) {
    return 'Neden $name?';
  }

  @override
  String get addedYourself => 'Bu bölümü siz eklediniz.';

  @override
  String get close => 'Kapat';

  @override
  String get discardRoutine => 'Bu programdan vazgeçilsin mi?';

  @override
  String get yourRoutine => 'Programınız';

  @override
  String get regenerate => 'Yeniden üret';

  @override
  String get nothingLeft => 'Hiçbir şey kalmadı';

  @override
  String get nothingLeftDetail =>
      'Bir bölüm ekleyin ya da yanıtlarınızdan yeniden üretin.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dakika',
      one: '$n dakika',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dakika',
      one: '$n dakika',
    );
    return '$_temp0 · $asked demiştiniz';
  }

  @override
  String reorderNamed(String name) {
    return '$name yerini değiştir';
  }

  @override
  String get changeTopics => 'Konuları değiştir';

  @override
  String get whyThis => 'Neden bu?';

  @override
  String get remove => 'Kaldır';

  @override
  String get noTopics => 'Konu seçilmedi';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get saveRoutine => 'Programı kaydet';

  @override
  String get shorter => 'Daha kısa';

  @override
  String get longer => 'Daha uzun';

  @override
  String get set => 'Ayarla';

  @override
  String get topics => 'Konular';

  @override
  String get done => 'Bitti';

  @override
  String dnaSpoken(String levels) {
    return 'Guitar DNA\'nız. $levels';
  }

  @override
  String get history => 'Geçmiş';

  @override
  String get historyLoading => 'Geçmiş yükleniyor…';

  @override
  String get historyUnavailable => 'Geçmiş kullanılamıyor';

  @override
  String get noSessions => 'Henüz oturum yok';

  @override
  String get noSessionsDetail =>
      'Çalışma sekmesinden bir oturumu bitirin, burada görünür.';

  @override
  String get olderSessions => 'Daha eski oturumları göster';

  @override
  String get sectionPractice => 'bölüm çalışması';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n deneme',
      one: '$n deneme',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n dk duraklatıldı';
  }

  @override
  String get sessionNote => 'Oturum notu';

  @override
  String get sessionNoteAsk => 'Oturum nasıl geçti?';

  @override
  String get detailAsk => 'Ne çalıştınız?';

  @override
  String get observation => 'Gözlem';

  @override
  String get observationAsk => 'Ne fark ettiniz?';

  @override
  String get deleteObservation => 'Gözlem silinsin mi?';

  @override
  String get deleteObservationDetail =>
      'Gözlem değerlendirmeden kaldırılır. Çalıştıklarınız etkilenmez.';

  @override
  String get sessionReview => 'Oturum değerlendirmesi';

  @override
  String get sessionMissing => 'Oturum bulunamadı';

  @override
  String get sessionMissingDetail => 'Bu oturum artık kullanılamıyor.';

  @override
  String get sections => 'Bölümler';

  @override
  String get nextTime => 'Bir dahaki sefere';

  @override
  String get notes => 'Notlar';

  @override
  String get observations => 'Gözlemler';

  @override
  String get addObservation => 'Gözlem ekle';

  @override
  String overBy(String time) {
    return '$time fazla';
  }

  @override
  String get sectionPracticeOnly => 'Bölüm çalışması, egzersiz denemesi yok';

  @override
  String targetShort(String value) {
    return 'hedef $value';
  }

  @override
  String get addDetail => 'Ayrıntı ekle';

  @override
  String get editDetail => 'Ayrıntıyı düzenle';

  @override
  String get observe => 'Gözlemle';

  @override
  String atTarget(int bpm) {
    return 'Hedefte: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return '$bpm BPM\'e geçmeye hazır';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$bpm BPM\'de $n / $total temiz';
  }

  @override
  String get placementOnly => 'yalnızca burada';

  @override
  String get addSessionNote => 'Bu oturum hakkında bir not ekleyin';

  @override
  String get discardSession => 'Bu oturumdan vazgeçilsin mi?';

  @override
  String get discardSessionDetail =>
      'İçindeki çalışma geçmişte görünmez. Bu geri alınamaz.';

  @override
  String get interrupted => 'Oturumunuz yarıda kesildi';

  @override
  String get interruptedNotSaved => 'Bu oturum kaydedilemedi. Hâlâ burada.';

  @override
  String get saveAndFinish => 'Kaydet ve bitir';

  @override
  String get interruptedLast => 'Son oturumunuz yarıda kesildi';

  @override
  String get interruptedUnreadable =>
      'Exercio kaydedilen kısmı okuyamadı, bu yüzden devam edilemiyor. Geçmişiniz etkilenmedi.';

  @override
  String get ok => 'Tamam';

  @override
  String get ranLong => 'Bu oturum uzun sürdü';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name için planlanan $planned, süren $actual.';
  }

  @override
  String get usePlanned => 'Planlanan süreyi kullan';

  @override
  String get keepFull => 'Tüm süreyi tut';

  @override
  String get addSectionFirst => 'Çalışmadan önce bir bölüm ekleyin.';

  @override
  String get endSessionTitle => 'Bu oturum bitirilsin mi?';

  @override
  String get endSessionDetail =>
      'Şimdiye kadar çalıştığınız her şey geçmişe kaydedilir. Oturuma devam edilemez.';

  @override
  String get endSession => 'Oturumu bitir';

  @override
  String get sessionNotSaved => 'Bu oturum kaydedilemedi.';

  @override
  String get pausedBig => 'DURAKLATILDI';

  @override
  String get breakNote =>
      'Beş dakikalık mola zamanı. Duraklatın ve ellerinizi dinlendirin.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Bölüm süresi $time';
  }

  @override
  String overTarget(String over, String time) {
    return '$time hedefinin $over üstünde';
  }

  @override
  String ofTarget(String time) {
    return 'hedef $time';
  }

  @override
  String focusNamed(String name) {
    return 'Odak: $name';
  }

  @override
  String get sessionProgress => 'Oturum ilerlemesi';

  @override
  String percentSpoken(int n) {
    return 'yüzde $n';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Bölüm $n / $total';
  }

  @override
  String nextNamed(String name) {
    return 'Sırada: $name';
  }

  @override
  String get nothingLost =>
      'Hiçbir şey kaybolmadı, çalışmanız hâlâ burada. Yeniden deneyin.';

  @override
  String get retryEnding => 'Bitirmeyi yeniden dene';

  @override
  String get finishingSession => 'Oturum bitiriliyor…';

  @override
  String get justPlay =>
      'Yalnızca çalın. Geçmeye hazır olunca Sonraki\'ye basın.';

  @override
  String get exercises => 'Egzersizler';

  @override
  String get startFocus => 'Odağı başlat';

  @override
  String selectedNamed(String name) {
    return '$name, seçili';
  }

  @override
  String targetReached(int bpm) {
    return 'Hedefe ulaşıldı: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$bpm hızında $n/$total temiz · sonra $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$bpm BPM\'de $n/$total temiz';
  }

  @override
  String get tempoDown => 'Egzersiz temposunu azalt';

  @override
  String get exerciseTempo => 'Egzersiz temposu';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: 'dakikada $bpm vuruş',
      one: 'dakikada $bpm vuruş',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Egzersiz temposunu artır';

  @override
  String targetTime(String time) {
    return 'hedef $time';
  }

  @override
  String get finishFocus => 'Odağı bitir';

  @override
  String get howDidThatGo => 'Nasıl gitti?';

  @override
  String get clean => 'Temiz';

  @override
  String get shaky => 'Sallantılı';

  @override
  String get failed => 'Olmadı';

  @override
  String get skip => 'Atla';

  @override
  String get quality => 'Kalite';

  @override
  String get fatigue => 'Yorgunluk';

  @override
  String get previous => 'Önceki';

  @override
  String get resume => 'Sürdür';

  @override
  String get pause => 'Duraklat';

  @override
  String get next => 'Sonraki';

  @override
  String get finishing => 'Bitiriliyor…';

  @override
  String get retryEnd => 'Bitirmeyi yeniden dene';

  @override
  String get beforeStart => 'Başlamadan önce';

  @override
  String plannedTime(String time) {
    return 'planlanan $time';
  }

  @override
  String get advanceAuto => 'Bölümler kendiliğinden ilerler';

  @override
  String get advanceManual => 'Bölümleri siz ilerletirsiniz';

  @override
  String get startSession => 'Oturumu başlat';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n egzersiz',
      one: '$n egzersiz',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Oturum tamamlandı';

  @override
  String get practised => 'Çalışılan';

  @override
  String get paused => 'Duraklatılan';

  @override
  String visitedOf(int n, int total) {
    return '$n / $total';
  }

  @override
  String get exerciseAttempts => 'Egzersiz denemeleri';

  @override
  String get current => 'Şu an';

  @override
  String get target => 'Hedef';

  @override
  String get difficulty => 'Zorluk';

  @override
  String cleanCount(int n) {
    return '$n temiz';
  }

  @override
  String get tempoHistory => 'Tempo geçmişi';

  @override
  String get noTempo => 'Henüz kayıtlı tempo yok';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n deneme',
      one: '$n deneme',
    );
    return '$_temp0, $from - $to BPM';
  }

  @override
  String get metronome => 'Metronom';

  @override
  String get starting => 'Başlatılıyor…';

  @override
  String get couldntStart => 'Başlatılamadı';

  @override
  String get metronomeTempo => 'Metronom temposu';

  @override
  String get lockedFocus => 'Odak sırasında kilitli';

  @override
  String get metronomeDown => 'Metronom temposunu azalt';

  @override
  String get metronomeUp => 'Metronom temposunu artır';

  @override
  String useBpm(int bpm) {
    return '$bpm BPM kullan';
  }

  @override
  String get off => 'Kapalı';

  @override
  String get language => 'Dil';

  @override
  String get languagePhone => 'Telefonla aynı';

  @override
  String get languageNote =>
      'Yanlış yazılmış bir şey mi var? Aşağıdaki \"Hata bildir\" ile bize yazın.';

  @override
  String typeWord(String word) {
    return '$word yazın';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Onaylamak için $word yazın';
  }

  @override
  String get deleteWord => 'sil';

  @override
  String get updateToOpen => 'Açmak için uygulamayı güncelleyin.';

  @override
  String hours(int n) {
    return '$n sa';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h sa $m dk';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n saat',
      one: '$n saat',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dakika',
      one: '$n dakika',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n saniye',
      one: '$n saniye',
    );
    return '$_temp0';
  }

  @override
  String get buildUp =>
      'Buna yavaş yavaş ulaşın. Her gün yaklaşık 10 dakika ekleyin.';

  @override
  String get dayOff => 'Haftada bir günü boş bırakın.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Dengeli bir çalışma yolu.';

  @override
  String pathSummary(String names) {
    return 'Bu yolun odağı: $names.';
  }

  @override
  String todayAt(String time) {
    return 'bugün $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'dün $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day $time';
  }

  @override
  String startsAt(int bpm) {
    return '$bpm BPM ile başlar';
  }

  @override
  String get sessions => 'Oturumlar';

  @override
  String get attempts => 'Denemeler';

  @override
  String get playing => 'Çalıyor';

  @override
  String get stop => 'Durdur';

  @override
  String get focus => 'Odak';
}
