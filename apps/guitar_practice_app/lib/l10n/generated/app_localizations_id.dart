// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get failTitle => 'Exercio tidak bisa membuka data latihanmu';

  @override
  String get failRetry => 'Coba lagi';

  @override
  String get failSaveCopy => 'Simpan salinan dataku';

  @override
  String get reportBug => 'Laporkan masalah';

  @override
  String get failCopied => 'Salinan datamu sudah disimpan.';

  @override
  String get failAction => 'Tidak berhasil. Tidak ada yang berubah.';

  @override
  String get browserFailed => 'Browser tidak bisa dibuka.';

  @override
  String get failCopyNote =>
      'Impor tidak bisa membaca salinan ini. Salinan ini menjaga datamu agar bisa dipulihkan secara manual. Jangan lampirkan ke laporan masalah: laporan bersifat publik dan salinan ini berisi catatanmu.';

  @override
  String get failNothingDeleted => 'Tidak ada yang dihapus.';

  @override
  String get failDontUninstall =>
      'Tolong jangan copot aplikasi ini. Datanya akan ikut terhapus.';

  @override
  String get systemFailed => 'Terjadi kesalahan. Tidak ada yang berubah.';

  @override
  String get exported => 'Datamu sudah diekspor.';

  @override
  String get imported => 'Datamu sudah diimpor.';

  @override
  String get importTitle => 'Ganti semuanya?';

  @override
  String get importMessage =>
      'Rutinitas, riwayat, dan pengaturan di ponsel ini akan diganti dengan isi cadangan. Ini tidak bisa dibatalkan.';

  @override
  String get importConfirm => 'Ganti';

  @override
  String get wipeTitle => 'Hapus semuanya?';

  @override
  String get wipeMessage =>
      'Ini menghapus semua rutinitas, latihan, sesi, dan pengaturan di ponsel ini. Tidak bisa dibatalkan. Ekspor datamu dulu kalau mungkin masih diperlukan.';

  @override
  String get continueLabel => 'Lanjut';

  @override
  String get areYouSure => 'Kamu yakin?';

  @override
  String get deleteEverything => 'Hapus semuanya';

  @override
  String get wiped => 'Semuanya sudah dihapus.';

  @override
  String get about => 'Tentang';

  @override
  String get whatsNew => 'Yang baru';

  @override
  String get enjoying => 'Suka aplikasinya?';

  @override
  String get exportData => 'Ekspor data';

  @override
  String get importData => 'Impor data';

  @override
  String versionLabel(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutText =>
      'Latihan gitar yang jalan tanpa internet. Gratis dan sumber terbuka, tanpa akun dan tanpa iklan.';

  @override
  String get sourceCode => 'Kode sumber';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get licences => 'Lisensi sumber terbuka';

  @override
  String get settings => 'Pengaturan';

  @override
  String get settingsLoading => 'Memuat pengaturan…';

  @override
  String get theme => 'Tema';

  @override
  String get practiceFields => 'Info latihan';

  @override
  String get metronomeSound => 'Suara metronom';

  @override
  String get practice => 'Latihan';

  @override
  String get system => 'Sistem';

  @override
  String get tempo => 'Tempo';

  @override
  String get targetBpm => 'Target BPM';

  @override
  String get currentBpm => 'BPM saat ini';

  @override
  String get progressGraph => 'Grafik kemajuan';

  @override
  String get streak => 'Beruntun';

  @override
  String get exerciseInfo => 'Info latihan ini';

  @override
  String get techniquesTrained => 'Teknik yang dilatih';

  @override
  String get afterPractice => 'Setelah latihan';

  @override
  String get fatigueRating => 'Nilai kelelahan';

  @override
  String get qualityScore => 'Nilai kualitas';

  @override
  String get outcomeRating => 'Bersih / Goyah / Gagal';

  @override
  String get outcomeNote =>
      'Kenaikan tempo mengikuti penilaian Bersih / Goyah / Gagal. Kalau dimatikan, percobaan tidak dinilai dan tempo tidak naik.';

  @override
  String get hidingNote =>
      'Menyembunyikan info tidak pernah menghapus yang sudah kamu catat.';

  @override
  String get preview => 'Dengarkan';

  @override
  String get packNote => 'Berlaku saat metronom dimulai lagi.';

  @override
  String get sectionCompletion => 'Akhir bagian';

  @override
  String get manual => 'Manual';

  @override
  String get manualDetail =>
      'Tanda berbunyi, waktu terus berjalan, dan kamu menekan Berikutnya.';

  @override
  String get autoAdvance => 'Lanjut otomatis';

  @override
  String get autoAdvanceDetail =>
      'Lanjut saat target tercapai, tapi tidak pernah memotong percobaan yang sedang berjalan.';

  @override
  String get on => 'Aktif';

  @override
  String get needsPermission => 'Perlu izin';

  @override
  String get notAvailable => 'Tidak tersedia di perangkat ini';

  @override
  String get backgroundCues => 'Tanda di latar belakang';

  @override
  String get backgroundCuesOn =>
      'Suara target bagian dan fokus tetap berbunyi saat layar terkunci.';

  @override
  String get backgroundCuesOff =>
      'Izinkan alarm tepat waktu agar suara target bagian dan fokus berbunyi saat layar terkunci. Tanpa itu, layar terkunci bisa tetap senyap kecuali metronom sedang berbunyi. Latihan tetap berjalan dalam kedua keadaan.';

  @override
  String get backgroundCuesEnable => 'Nyalakan tanda di latar belakang';

  @override
  String get suggestBreaks => 'Sarankan istirahat';

  @override
  String get suggestBreaksDetail =>
      'Satu baris kecil setelah 45 menit tanpa istirahat, atau 25 menit kalau kamu bercerita soal tanganmu ke Guitar DNA. Waktu tidak pernah dihentikan.';

  @override
  String get keepAwake => 'Biarkan layar menyala saat latihan';

  @override
  String get keepAwakeDetail =>
      'Hanya selama sesi berjalan. Waktu dan suara tidak terpengaruh.';

  @override
  String get newRoutine => 'Rutinitas baru';

  @override
  String get buildRoutine => 'Buatkan rutinitasku';

  @override
  String get buildRoutineDetail =>
      'Beberapa pertanyaan, lalu rutinitas dari jawabanmu.';

  @override
  String get createManually => 'Buat sendiri';

  @override
  String get createManuallyDetail => 'Mulai dengan rutinitas kosong.';

  @override
  String get routineName => 'Nama rutinitas';

  @override
  String get create => 'Buat';

  @override
  String get renameRoutine => 'Ganti nama rutinitas';

  @override
  String get deleteRoutineTitle => 'Hapus rutinitas?';

  @override
  String deleteRoutineMessage(String name) {
    return '\"$name\" akan dihapus dari rutinitasmu.';
  }

  @override
  String get routines => 'Rutinitas';

  @override
  String get somethingWrong => 'Terjadi kesalahan';

  @override
  String get noRoutines => 'Belum ada rutinitas';

  @override
  String get noRoutinesDetail =>
      'Buat rutinitas untuk membagi waktu latihanmu.';

  @override
  String get addRoutine => 'Rutinitas';

  @override
  String get needHelp => 'Perlu bantuan membuat rutinitas?';

  @override
  String get needHelpDetail =>
      'Jawab beberapa pertanyaan dan dapatkan rutinitas sesuai yang benar-benar ingin kamu mainkan.';

  @override
  String get noSections => 'Belum ada bagian';

  @override
  String sectionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bagian',
    );
    return '$_temp0';
  }

  @override
  String get startPractice => 'Mulai latihan';

  @override
  String get rename => 'Ganti nama';

  @override
  String get delete => 'Hapus';

  @override
  String get discard => 'Buang';

  @override
  String get keepEditing => 'Lanjut mengedit';

  @override
  String get discardTyped => 'Buang yang sudah kamu tulis?';

  @override
  String get cancel => 'Batal';

  @override
  String get addSection => 'Tambah bagian';

  @override
  String placementAddTo(String name) {
    return 'Tambahkan ke \"$name\"';
  }

  @override
  String get placementAddToDetail => 'Bagian yang ada tetap dipakai';

  @override
  String placementBoth(String section, String exercise) {
    return 'Bagian: $section, latihan: $exercise';
  }

  @override
  String placementAnother(String name) {
    return 'Buat bagian \"$name\" lagi';
  }

  @override
  String get placementBothDetail => 'Kategori tetap jadi bagian';

  @override
  String placementTopic(String name) {
    return 'Jadikan \"$name\" bagian';
  }

  @override
  String get placementTopicDetail => 'Topiknya sendiri jadi bagian';

  @override
  String get howLong => 'Berapa lama?';

  @override
  String get minutes => 'Menit';

  @override
  String get add => 'Tambah';

  @override
  String get renameSection => 'Ganti nama bagian';

  @override
  String get sectionName => 'Nama bagian';

  @override
  String get sectionLength => 'Durasi bagian';

  @override
  String get deleteSectionTitle => 'Hapus bagian?';

  @override
  String deleteSectionMessage(String name) {
    return '\"$name\" dan latihan di dalamnya akan dihapus dari rutinitas ini.';
  }

  @override
  String removedName(String name) {
    return '$name dihapus';
  }

  @override
  String get undo => 'Urungkan';

  @override
  String get addExercise => 'Tambah latihan';

  @override
  String get routineMissing => 'Rutinitas tidak ditemukan';

  @override
  String get routineMissingDetail => 'Mungkin sudah dihapus dari layar lain.';

  @override
  String get noSectionsDetail =>
      'Tambahkan bagian untuk mulai menyusun rutinitas ini.';

  @override
  String get addSectionShort => 'Bagian';

  @override
  String totalTime(String time) {
    return 'Total $time';
  }

  @override
  String get changeLength => 'Ubah durasi';

  @override
  String get noExercises =>
      'Tanpa latihan, bagian ini hanya mengikuti waktunya.';

  @override
  String bpmValue(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get progression => 'Kenaikan';

  @override
  String get slotHelp =>
      'Pengaturan di sini hanya untuk tempat ini dalam rutinitas. Kosongkan kolom untuk memakai nilai dari latihannya.';

  @override
  String get bpm => 'BPM';

  @override
  String get notSet => 'Belum diatur';

  @override
  String defaultValue(String value) {
    return 'Bawaan: $value';
  }

  @override
  String get focusMinutes => 'Target fokus (menit)';

  @override
  String get optional => 'Opsional';

  @override
  String get tuning => 'Setelan senar';

  @override
  String get tempoProgression => 'Kenaikan tempo';

  @override
  String get tempoProgressionDetail =>
      'Naikkan tempo lewat percobaan bersih yang berulang';

  @override
  String get startBpm => 'BPM awal';

  @override
  String get increaseBy => 'Naikkan sebesar';

  @override
  String get afterClean => 'Setelah sekian percobaan bersih';

  @override
  String get save => 'Simpan';

  @override
  String get yourExercises => 'Latihanmu';

  @override
  String get recentExercises => 'Latihan terbaru';

  @override
  String recentIn(String name) {
    return 'Terbaru di $name';
  }

  @override
  String get allCategories => 'Semua kategori';

  @override
  String get searchHint => 'Cari atau ketik apa saja…';

  @override
  String createNamed(String name) {
    return 'Buat \"$name\"';
  }

  @override
  String useAsSection(String name) {
    return 'Jadikan $name bagian';
  }

  @override
  String get nothingMatches =>
      'Tidak ada hasil. Ketik nama untuk membuat milikmu sendiri.';

  @override
  String recommendedFor(String name) {
    return 'Disarankan untuk $name';
  }

  @override
  String get recommended => 'Disarankan';

  @override
  String get fromOther => 'Dari latihanmu yang lain';

  @override
  String get showLess => 'Tampilkan lebih sedikit';

  @override
  String showAll(int n) {
    return 'Tampilkan semua ($n)';
  }

  @override
  String get back => 'Kembali';

  @override
  String questionOf(int n, int total) {
    return 'Pertanyaan $n dari $total';
  }

  @override
  String get seeDna => 'Lihat Guitar DNA-ku';

  @override
  String get q1 =>
      'Tiga tahun lagi, kamu ingin orang bilang apa soal permainanmu?';

  @override
  String get q1Detail => 'Pilih yang membuatmu langsung ingin mengambil gitar.';

  @override
  String get q2 => 'Gitar apa yang kamu mainkan?';

  @override
  String get q2Detail =>
      'Melewatkan hal yang tidak bisa dilakukan gitar atau tanganmu. Boleh dilewati.';

  @override
  String get q2With => 'Kamu bermain dengan apa?';

  @override
  String get q7 => 'Apa yang sudah bisa kamu mainkan dengan bersih?';

  @override
  String get q7Detail =>
      'Centang semua yang cocok. Ini menentukan tempo awal. Boleh dilewati.';

  @override
  String get noneYet => 'Belum ada';

  @override
  String get q3 => 'Gitaris mana yang membuatmu ingin berlatih?';

  @override
  String q3Detail(int n) {
    return 'Paling banyak $n. Tidak ada di daftar? Ketik nama siapa saja. Boleh juga dilewati.';
  }

  @override
  String get searchName => 'Cari atau ketik nama';

  @override
  String addNamed(String name) {
    return 'Tambah \"$name\"';
  }

  @override
  String get chosen => 'Dipilih';

  @override
  String noneBuiltIn(String name) {
    return 'Tidak ada nama itu di daftar. Tambahkan \"$name\" dan ceritakan apa yang menginspirasimu.';
  }

  @override
  String get q4 => 'Apa yang kamu suka dari mereka?';

  @override
  String get q4Skipped =>
      'Kamu tidak memilih gitaris, jadi tidak ada yang perlu dijawab di sini. Lanjut saja.';

  @override
  String get q4Detail =>
      'Ini lebih penting daripada namanya. Pilih semua yang cocok.';

  @override
  String get q4None =>
      'Pilih minimal satu, kalau tidak rutinitasmu tidak berubah.';

  @override
  String get q5 => 'Berapa lama sesi yang realistis?';

  @override
  String get q5Detail =>
      'Lebih baik jujur daripada muluk. Rutinitas yang kamu selesaikan lebih berharga daripada yang kamu tinggalkan.';

  @override
  String minutesShort(int n) {
    return '$n mnt';
  }

  @override
  String hoursLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jam',
    );
    return '$_temp0';
  }

  @override
  String get daysPerWeek => 'Hari per minggu';

  @override
  String get q6 => 'Kamu ada di mana sekarang?';

  @override
  String get q6Detail => 'Bukan tingkatan. Hanya rasanya saat ini.';

  @override
  String get q8 => 'Apa yang paling mengganggumu dari permainanmu?';

  @override
  String get q8Detail => 'Satu jawaban. Bobotnya besar.';

  @override
  String get q9 => 'Dunia musik mana yang menarikmu?';

  @override
  String get q9Detail =>
      'Sebanyak yang kamu mau, atau tidak sama sekali. Ini ketertarikan, bukan label: tidak ada yang menentukan kamu \"siapa\".';

  @override
  String get q10 => 'Kalau satu hal bisa beres dalam semalam, apa itu?';

  @override
  String get q10Detail =>
      'Jawaban dengan bobot terbesar di seluruh pertanyaan.';

  @override
  String get feelNotes => 'Kamu masih mencari letak nadanya.';

  @override
  String get feelShapes =>
      'Kamu hafal bentuknya, tapi belum tersambung ke musik.';

  @override
  String get feelHands => 'Tangannya sudah jalan. Frasanya belum bernyanyi.';

  @override
  String get feelRepeat => 'Setiap solo berakhir mirip yang sebelumnya.';

  @override
  String get feelStuck =>
      'Kamu berlatih, tapi rasanya tidak ada yang bergerak.';

  @override
  String get yourDna => 'Guitar DNA-mu';

  @override
  String get fineTuneOptional => 'Setelan halus (opsional)';

  @override
  String get changeMyAnswers => 'Ubah jawabanku';

  @override
  String answerGuitar(String value) {
    return 'Gitar: $value';
  }

  @override
  String answerPlayedWith(String value) {
    return 'Bermain dengan: $value';
  }

  @override
  String answerWay(String value) {
    return 'Caramu berlatih: $value';
  }

  @override
  String answerProblem(String value) {
    return 'Yang sering salah: $value';
  }

  @override
  String answerComingUp(String value) {
    return 'Akan datang: $value';
  }

  @override
  String answerSong(String name) {
    return 'Lagu yang dipelajari: $name';
  }

  @override
  String get answerBreak => 'Tangan: Kembali setelah jeda';

  @override
  String get answerStretches => 'Tangan: Tanpa regangan lebar';

  @override
  String get yourPath => 'Jalur latihanmu';

  @override
  String shapedBy(String names) {
    return 'Terinspirasi oleh $names';
  }

  @override
  String minutesAndDays(int minutes, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari per minggu',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get discardChanges => 'Buang perubahan?';

  @override
  String get fineTune => 'Setelan halus';

  @override
  String get wayQuestion => 'Kamu mau berlatih dengan cara apa?';

  @override
  String get wayDetail =>
      'Semua di halaman ini opsional. Yang berubah rutinitas baru, bukan yang tersimpan.';

  @override
  String get wayMix => 'Campurkan untukku';

  @override
  String get problemQuestion => 'Apa yang biasanya salah?';

  @override
  String get comingUpQuestion => 'Ada acara dalam waktu dekat?';

  @override
  String get songQuestion => 'Lagu apa yang sedang kamu pelajari?';

  @override
  String get songName => 'Nama lagu';

  @override
  String get handsQuestion => 'Bagaimana tanganmu?';

  @override
  String get handsBreak => 'Aku kembali setelah jeda';

  @override
  String get handsStretches => 'Regangan lebar menggangguku';

  @override
  String get handsPain =>
      'Kalau bermain terasa sakit, berhenti dan tanyakan ke dokter atau guru.';

  @override
  String get resetDnaTitle => 'Atur ulang Guitar DNA?';

  @override
  String get resetDnaMessage =>
      'Jawabanmu akan dilupakan. Rutinitas tersimpan dan semua riwayat tetap seperti semula.';

  @override
  String get reset => 'Atur ulang';

  @override
  String get dnaUnanswered => 'Kamu belum menjawab pertanyaan Guitar DNA.';

  @override
  String get dnaOptional => 'Opsional. Aplikasi berjalan sama persis tanpanya.';

  @override
  String get answerQuestions => 'Jawab pertanyaannya';

  @override
  String get viewDna => 'Lihat DNA-ku';

  @override
  String get changeAnswers => 'Ubah jawabanku';

  @override
  String get anotherRoutine => 'Buat rutinitas lain';

  @override
  String get name => 'Nama';

  @override
  String get nameRequired => 'Beri nama rutinitasnya';

  @override
  String get changeSection => 'Ganti bagian';

  @override
  String whyNamed(String name) {
    return 'Kenapa $name?';
  }

  @override
  String get addedYourself => 'Kamu menambahkan bagian ini sendiri.';

  @override
  String get close => 'Tutup';

  @override
  String get discardRoutine => 'Buang rutinitas ini?';

  @override
  String get yourRoutine => 'Rutinitasmu';

  @override
  String get regenerate => 'Susun ulang';

  @override
  String get nothingLeft => 'Tidak ada yang tersisa';

  @override
  String get nothingLeftDetail =>
      'Tambahkan bagian, atau susun ulang dari jawabanmu.';

  @override
  String minutesLong(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n menit',
    );
    return '$_temp0';
  }

  @override
  String minutesAsked(int n, int asked) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n menit',
    );
    return '$_temp0 · kamu bilang $asked';
  }

  @override
  String reorderNamed(String name) {
    return 'Pindahkan $name';
  }

  @override
  String get changeTopics => 'Ubah topik';

  @override
  String get whyThis => 'Kenapa ini?';

  @override
  String get remove => 'Keluarkan';

  @override
  String get noTopics => 'Belum ada topik dipilih';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get saveRoutine => 'Simpan rutinitas';

  @override
  String get shorter => 'Lebih singkat';

  @override
  String get longer => 'Lebih lama';

  @override
  String get set => 'Terapkan';

  @override
  String get topics => 'Topik';

  @override
  String get done => 'Selesai';

  @override
  String dnaSpoken(String levels) {
    return 'Guitar DNA-mu. $levels';
  }

  @override
  String get history => 'Riwayat';

  @override
  String get historyLoading => 'Memuat riwayat…';

  @override
  String get historyUnavailable => 'Riwayat tidak tersedia';

  @override
  String get noSessions => 'Belum ada sesi';

  @override
  String get noSessionsDetail =>
      'Selesaikan satu sesi dari tab Latihan, nanti muncul di sini.';

  @override
  String get olderSessions => 'Tampilkan sesi lama';

  @override
  String get sectionPractice => 'latihan bagian';

  @override
  String attemptCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n percobaan',
    );
    return '$_temp0';
  }

  @override
  String minutesPaused(int n) {
    return '$n mnt dijeda';
  }

  @override
  String get sessionNote => 'Catatan sesi';

  @override
  String get sessionNoteAsk => 'Bagaimana sesinya?';

  @override
  String get detailAsk => 'Apa yang kamu latih?';

  @override
  String get observation => 'Pengamatan';

  @override
  String get observationAsk => 'Apa yang kamu perhatikan?';

  @override
  String get deleteObservation => 'Hapus pengamatan?';

  @override
  String get deleteObservationDetail =>
      'Pengamatan ini dihapus dari ulasan. Yang sudah kamu latih tidak terpengaruh.';

  @override
  String get sessionReview => 'Ulasan sesi';

  @override
  String get sessionMissing => 'Sesi tidak ditemukan';

  @override
  String get sessionMissingDetail => 'Sesi ini sudah tidak tersedia.';

  @override
  String get sections => 'Bagian';

  @override
  String get nextTime => 'Lain kali';

  @override
  String get notes => 'Catatan';

  @override
  String get observations => 'Pengamatan';

  @override
  String get addObservation => 'Tambah pengamatan';

  @override
  String overBy(String time) {
    return 'lebih $time';
  }

  @override
  String get sectionPracticeOnly => 'Latihan bagian, tanpa percobaan';

  @override
  String targetShort(String value) {
    return 'target $value';
  }

  @override
  String get addDetail => 'Tambah detail';

  @override
  String get editDetail => 'Ubah detail';

  @override
  String get observe => 'Amati';

  @override
  String atTarget(int bpm) {
    return 'Target tercapai: $bpm BPM';
  }

  @override
  String readyFor(int bpm) {
    return 'Siap naik ke $bpm BPM';
  }

  @override
  String cleanOf(int n, int total, int bpm) {
    return '$n dari $total bersih di $bpm BPM';
  }

  @override
  String get placementOnly => 'hanya di tempat ini';

  @override
  String get addSessionNote => 'Tambahkan catatan tentang sesi ini';

  @override
  String get discardSession => 'Buang sesi ini?';

  @override
  String get discardSessionDetail =>
      'Latihan di dalamnya tidak akan muncul di riwayat. Ini tidak bisa dibatalkan.';

  @override
  String get interrupted => 'Sesimu terputus';

  @override
  String get interruptedNotSaved =>
      'Sesi ini tidak bisa disimpan. Sesinya masih ada di sini.';

  @override
  String get saveAndFinish => 'Simpan dan akhiri';

  @override
  String get interruptedLast => 'Sesi terakhirmu terputus';

  @override
  String get interruptedUnreadable =>
      'Exercio tidak bisa membaca yang tersimpan, jadi sesinya tidak bisa dilanjutkan. Riwayatmu tidak terpengaruh.';

  @override
  String get ok => 'OK';

  @override
  String get ranLong => 'Sesi ini berjalan lama';

  @override
  String ranLongDetail(String name, String planned, String actual) {
    return '$name direncanakan $planned dan berjalan $actual.';
  }

  @override
  String get usePlanned => 'Pakai waktu rencana';

  @override
  String get keepFull => 'Simpan seluruh waktu';

  @override
  String get addSectionFirst => 'Tambahkan bagian sebelum berlatih.';

  @override
  String get endSessionTitle => 'Akhiri sesi ini?';

  @override
  String get endSessionDetail =>
      'Semua yang sudah kamu latih disimpan ke riwayat. Sesi ini tidak bisa dilanjutkan.';

  @override
  String get endSession => 'Akhiri sesi';

  @override
  String get sessionNotSaved => 'Sesi ini tidak bisa disimpan.';

  @override
  String get pausedBig => 'DIJEDA';

  @override
  String get breakNote =>
      'Waktunya istirahat lima menit. Jeda dan istirahatkan tanganmu.';

  @override
  String sectionTimeSpoken(String time) {
    return 'Waktu bagian $time';
  }

  @override
  String overTarget(String over, String time) {
    return '+$over melewati target $time';
  }

  @override
  String ofTarget(String time) {
    return 'target $time';
  }

  @override
  String focusNamed(String name) {
    return 'Fokus: $name';
  }

  @override
  String get sessionProgress => 'Kemajuan sesi';

  @override
  String percentSpoken(int n) {
    return '$n persen';
  }

  @override
  String sectionOf(int n, int total) {
    return 'Bagian $n dari $total';
  }

  @override
  String nextNamed(String name) {
    return 'Berikutnya: $name';
  }

  @override
  String get nothingLost =>
      'Tidak ada yang hilang, latihanmu masih di sini. Coba lagi.';

  @override
  String get retryEnding => 'Coba akhiri lagi';

  @override
  String get finishingSession => 'Mengakhiri sesi…';

  @override
  String get justPlay => 'Main saja. Tekan Berikutnya kalau siap lanjut.';

  @override
  String get exercises => 'Latihan';

  @override
  String get startFocus => 'Mulai fokus';

  @override
  String selectedNamed(String name) {
    return '$name, dipilih';
  }

  @override
  String targetReached(int bpm) {
    return 'Target tercapai: $bpm BPM';
  }

  @override
  String cleanNext(int n, int total, int bpm, int next) {
    return '$n/$total bersih di $bpm · lalu $next BPM';
  }

  @override
  String cleanAt(int n, int total, int bpm) {
    return '$n/$total bersih di $bpm BPM';
  }

  @override
  String get tempoDown => 'Turunkan tempo latihan';

  @override
  String get exerciseTempo => 'Tempo latihan';

  @override
  String bpmSpoken(int bpm) {
    String _temp0 = intl.Intl.pluralLogic(
      bpm,
      locale: localeName,
      other: '$bpm ketukan per menit',
    );
    return '$_temp0';
  }

  @override
  String get tempoUp => 'Naikkan tempo latihan';

  @override
  String targetTime(String time) {
    return 'target $time';
  }

  @override
  String get finishFocus => 'Akhiri fokus';

  @override
  String get howDidThatGo => 'Bagaimana rasanya?';

  @override
  String get clean => 'Bersih';

  @override
  String get shaky => 'Goyah';

  @override
  String get failed => 'Gagal';

  @override
  String get skip => 'Lewati';

  @override
  String get quality => 'Kualitas';

  @override
  String get fatigue => 'Kelelahan';

  @override
  String get previous => 'Sebelumnya';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get pause => 'Jeda';

  @override
  String get next => 'Berikutnya';

  @override
  String get finishing => 'Mengakhiri…';

  @override
  String get retryEnd => 'Coba akhiri lagi';

  @override
  String get beforeStart => 'Sebelum mulai';

  @override
  String plannedTime(String time) {
    return 'rencana $time';
  }

  @override
  String get advanceAuto => 'Bagian berganti sendiri';

  @override
  String get advanceManual => 'Kamu yang mengganti bagian';

  @override
  String get startSession => 'Mulai sesi';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n latihan',
    );
    return '$_temp0';
  }

  @override
  String get sessionComplete => 'Sesi selesai';

  @override
  String get practised => 'Dilatih';

  @override
  String get paused => 'Dijeda';

  @override
  String visitedOf(int n, int total) {
    return '$n dari $total';
  }

  @override
  String get exerciseAttempts => 'Percobaan latihan';

  @override
  String get current => 'Saat ini';

  @override
  String get target => 'Target';

  @override
  String get difficulty => 'Kesulitan';

  @override
  String cleanCount(int n) {
    return '$n bersih';
  }

  @override
  String get tempoHistory => 'Riwayat tempo';

  @override
  String get noTempo => 'Belum ada tempo tercatat';

  @override
  String tempoRange(int n, int from, int to) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n percobaan',
    );
    return '$_temp0, $from sampai $to BPM';
  }

  @override
  String get metronome => 'Metronom';

  @override
  String get starting => 'Memulai…';

  @override
  String get couldntStart => 'Gagal memulai';

  @override
  String get metronomeTempo => 'Tempo metronom';

  @override
  String get lockedFocus => 'Terkunci selama fokus';

  @override
  String get metronomeDown => 'Turunkan tempo metronom';

  @override
  String get metronomeUp => 'Naikkan tempo metronom';

  @override
  String useBpm(int bpm) {
    return 'Pakai $bpm BPM';
  }

  @override
  String get off => 'Nonaktif';

  @override
  String get language => 'Bahasa';

  @override
  String get languagePhone => 'Ikuti ponsel';

  @override
  String get languageNote =>
      'Ada kata yang salah? Beri tahu kami lewat \"Laporkan masalah\" di bawah.';

  @override
  String typeWord(String word) {
    return 'Ketik $word';
  }

  @override
  String typeWordConfirm(String word) {
    return 'Ketik $word untuk konfirmasi';
  }

  @override
  String get deleteWord => 'HAPUS';

  @override
  String get updateToOpen => 'Perbarui aplikasi untuk membukanya.';

  @override
  String hours(int n) {
    return '$n jam';
  }

  @override
  String hoursMinutes(int h, int m) {
    return '$h jam $m mnt';
  }

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jam',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n menit',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n detik',
    );
    return '$_temp0';
  }

  @override
  String get buildUp => 'Capai pelan-pelan. Tambah sekitar 10 menit per hari.';

  @override
  String get dayOff => 'Sisakan satu hari libur setiap minggu.';

  @override
  String get listComma => ', ';

  @override
  String get pathBalanced => 'Jalur latihan yang seimbang.';

  @override
  String pathSummary(String names) {
    return 'Jalur ini menekankan: $names.';
  }

  @override
  String todayAt(String time) {
    return 'hari ini pukul $time';
  }

  @override
  String yesterdayAt(String time) {
    return 'kemarin pukul $time';
  }

  @override
  String dayAt(String day, String time) {
    return '$day pukul $time';
  }

  @override
  String startsAt(int bpm) {
    return 'Mulai dari $bpm BPM';
  }

  @override
  String get sessions => 'Sesi';

  @override
  String get attempts => 'Percobaan';

  @override
  String get playing => 'Berbunyi';

  @override
  String get stop => 'Berhenti';

  @override
  String get focus => 'Fokus';
}
