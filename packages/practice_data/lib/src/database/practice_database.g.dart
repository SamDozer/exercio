// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'practice_database.dart';

// ignore_for_file: type=lint
class $GuitarDnaProfilesTable extends GuitarDnaProfiles
    with TableInfo<$GuitarDnaProfilesTable, GuitarDnaProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GuitarDnaProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _missionMeta =
      const VerificationMeta('mission');
  @override
  late final GeneratedColumn<String> mission = GeneratedColumn<String>(
      'mission', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _durationMinutesMeta =
      const VerificationMeta('durationMinutes');
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
      'duration_minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _daysPerWeekMeta =
      const VerificationMeta('daysPerWeek');
  @override
  late final GeneratedColumn<int> daysPerWeek = GeneratedColumn<int>(
      'days_per_week', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _experienceMeta =
      const VerificationMeta('experience');
  @override
  late final GeneratedColumn<String> experience = GeneratedColumn<String>(
      'experience', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _weaknessMeta =
      const VerificationMeta('weakness');
  @override
  late final GeneratedColumn<String> weakness = GeneratedColumn<String>(
      'weakness', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dreamSkillMeta =
      const VerificationMeta('dreamSkill');
  @override
  late final GeneratedColumn<String> dreamSkill = GeneratedColumn<String>(
      'dream_skill', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _generatedPathNameMeta =
      const VerificationMeta('generatedPathName');
  @override
  late final GeneratedColumn<String> generatedPathName =
      GeneratedColumn<String>('generated_path_name', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _generatedSummaryMeta =
      const VerificationMeta('generatedSummary');
  @override
  late final GeneratedColumn<String> generatedSummary = GeneratedColumn<String>(
      'generated_summary', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _computedWeightsMeta =
      const VerificationMeta('computedWeights');
  @override
  late final GeneratedColumn<String> computedWeights = GeneratedColumn<String>(
      'computed_weights', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _profileVersionMeta =
      const VerificationMeta('profileVersion');
  @override
  late final GeneratedColumn<int> profileVersion = GeneratedColumn<int>(
      'profile_version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _guitarMeta = const VerificationMeta('guitar');
  @override
  late final GeneratedColumn<String> guitar = GeneratedColumn<String>(
      'guitar', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _playedWithMeta =
      const VerificationMeta('playedWith');
  @override
  late final GeneratedColumn<String> playedWith = GeneratedColumn<String>(
      'played_with', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cleanSkillsMeta =
      const VerificationMeta('cleanSkills');
  @override
  late final GeneratedColumn<String> cleanSkills = GeneratedColumn<String>(
      'clean_skills', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _problemMeta =
      const VerificationMeta('problem');
  @override
  late final GeneratedColumn<String> problem = GeneratedColumn<String>(
      'problem', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _comingUpMeta =
      const VerificationMeta('comingUp');
  @override
  late final GeneratedColumn<String> comingUp = GeneratedColumn<String>(
      'coming_up', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _currentSongMeta =
      const VerificationMeta('currentSong');
  @override
  late final GeneratedColumn<String> currentSong = GeneratedColumn<String>(
      'current_song', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _backAfterBreakMeta =
      const VerificationMeta('backAfterBreak');
  @override
  late final GeneratedColumn<bool> backAfterBreak = GeneratedColumn<bool>(
      'back_after_break', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("back_after_break" IN (0, 1))'));
  static const VerificationMeta _stretchesBotherMeta =
      const VerificationMeta('stretchesBother');
  @override
  late final GeneratedColumn<bool> stretchesBother = GeneratedColumn<bool>(
      'stretches_bother', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("stretches_bother" IN (0, 1))'));
  static const VerificationMeta _practiceWayMeta =
      const VerificationMeta('practiceWay');
  @override
  late final GeneratedColumn<String> practiceWay = GeneratedColumn<String>(
      'practice_way', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        mission,
        durationMinutes,
        daysPerWeek,
        experience,
        weakness,
        dreamSkill,
        generatedPathName,
        generatedSummary,
        computedWeights,
        profileVersion,
        guitar,
        playedWith,
        cleanSkills,
        problem,
        comingUp,
        currentSong,
        backAfterBreak,
        stretchesBother,
        practiceWay,
        createdAtUtc,
        updatedAtUtc
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'guitar_dna_profiles';
  @override
  VerificationContext validateIntegrity(
      Insertable<GuitarDnaProfileRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mission')) {
      context.handle(_missionMeta,
          mission.isAcceptableOrUnknown(data['mission']!, _missionMeta));
    } else if (isInserting) {
      context.missing(_missionMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
          _durationMinutesMeta,
          durationMinutes.isAcceptableOrUnknown(
              data['duration_minutes']!, _durationMinutesMeta));
    } else if (isInserting) {
      context.missing(_durationMinutesMeta);
    }
    if (data.containsKey('days_per_week')) {
      context.handle(
          _daysPerWeekMeta,
          daysPerWeek.isAcceptableOrUnknown(
              data['days_per_week']!, _daysPerWeekMeta));
    } else if (isInserting) {
      context.missing(_daysPerWeekMeta);
    }
    if (data.containsKey('experience')) {
      context.handle(
          _experienceMeta,
          experience.isAcceptableOrUnknown(
              data['experience']!, _experienceMeta));
    } else if (isInserting) {
      context.missing(_experienceMeta);
    }
    if (data.containsKey('weakness')) {
      context.handle(_weaknessMeta,
          weakness.isAcceptableOrUnknown(data['weakness']!, _weaknessMeta));
    } else if (isInserting) {
      context.missing(_weaknessMeta);
    }
    if (data.containsKey('dream_skill')) {
      context.handle(
          _dreamSkillMeta,
          dreamSkill.isAcceptableOrUnknown(
              data['dream_skill']!, _dreamSkillMeta));
    } else if (isInserting) {
      context.missing(_dreamSkillMeta);
    }
    if (data.containsKey('generated_path_name')) {
      context.handle(
          _generatedPathNameMeta,
          generatedPathName.isAcceptableOrUnknown(
              data['generated_path_name']!, _generatedPathNameMeta));
    }
    if (data.containsKey('generated_summary')) {
      context.handle(
          _generatedSummaryMeta,
          generatedSummary.isAcceptableOrUnknown(
              data['generated_summary']!, _generatedSummaryMeta));
    }
    if (data.containsKey('computed_weights')) {
      context.handle(
          _computedWeightsMeta,
          computedWeights.isAcceptableOrUnknown(
              data['computed_weights']!, _computedWeightsMeta));
    }
    if (data.containsKey('profile_version')) {
      context.handle(
          _profileVersionMeta,
          profileVersion.isAcceptableOrUnknown(
              data['profile_version']!, _profileVersionMeta));
    }
    if (data.containsKey('guitar')) {
      context.handle(_guitarMeta,
          guitar.isAcceptableOrUnknown(data['guitar']!, _guitarMeta));
    }
    if (data.containsKey('played_with')) {
      context.handle(
          _playedWithMeta,
          playedWith.isAcceptableOrUnknown(
              data['played_with']!, _playedWithMeta));
    }
    if (data.containsKey('clean_skills')) {
      context.handle(
          _cleanSkillsMeta,
          cleanSkills.isAcceptableOrUnknown(
              data['clean_skills']!, _cleanSkillsMeta));
    }
    if (data.containsKey('problem')) {
      context.handle(_problemMeta,
          problem.isAcceptableOrUnknown(data['problem']!, _problemMeta));
    }
    if (data.containsKey('coming_up')) {
      context.handle(_comingUpMeta,
          comingUp.isAcceptableOrUnknown(data['coming_up']!, _comingUpMeta));
    }
    if (data.containsKey('current_song')) {
      context.handle(
          _currentSongMeta,
          currentSong.isAcceptableOrUnknown(
              data['current_song']!, _currentSongMeta));
    }
    if (data.containsKey('back_after_break')) {
      context.handle(
          _backAfterBreakMeta,
          backAfterBreak.isAcceptableOrUnknown(
              data['back_after_break']!, _backAfterBreakMeta));
    }
    if (data.containsKey('stretches_bother')) {
      context.handle(
          _stretchesBotherMeta,
          stretchesBother.isAcceptableOrUnknown(
              data['stretches_bother']!, _stretchesBotherMeta));
    }
    if (data.containsKey('practice_way')) {
      context.handle(
          _practiceWayMeta,
          practiceWay.isAcceptableOrUnknown(
              data['practice_way']!, _practiceWayMeta));
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GuitarDnaProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GuitarDnaProfileRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      mission: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mission'])!,
      durationMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_minutes'])!,
      daysPerWeek: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}days_per_week'])!,
      experience: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}experience'])!,
      weakness: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}weakness'])!,
      dreamSkill: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dream_skill'])!,
      generatedPathName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}generated_path_name']),
      generatedSummary: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}generated_summary']),
      computedWeights: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}computed_weights']),
      profileVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}profile_version'])!,
      guitar: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}guitar']),
      playedWith: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}played_with']),
      cleanSkills: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}clean_skills']),
      problem: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}problem']),
      comingUp: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}coming_up']),
      currentSong: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}current_song']),
      backAfterBreak: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}back_after_break']),
      stretchesBother: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}stretches_bother']),
      practiceWay: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}practice_way']),
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
    );
  }

  @override
  $GuitarDnaProfilesTable createAlias(String alias) {
    return $GuitarDnaProfilesTable(attachedDatabase, alias);
  }
}

class GuitarDnaProfileRow extends DataClass
    implements Insertable<GuitarDnaProfileRow> {
  final String id;
  final String mission;
  final int durationMinutes;
  final int daysPerWeek;
  final String experience;
  final String weakness;
  final String dreamSkill;
  final String? generatedPathName;
  final String? generatedSummary;

  /// Comma-separated `categoryId=score`. A cache, never the truth.
  final String? computedWeights;

  /// Which shape of answers this row holds, so a future question set can be
  /// read rather than discarded.
  final int profileVersion;
  final String? guitar;
  final String? playedWith;

  /// Comma-separated names. Empty means "none of these yet", which is an
  /// answer; null is not.
  final String? cleanSkills;
  final String? problem;
  final String? comingUp;
  final String? currentSong;
  final bool? backAfterBreak;
  final bool? stretchesBother;
  final String? practiceWay;
  final int createdAtUtc;
  final int updatedAtUtc;
  const GuitarDnaProfileRow(
      {required this.id,
      required this.mission,
      required this.durationMinutes,
      required this.daysPerWeek,
      required this.experience,
      required this.weakness,
      required this.dreamSkill,
      this.generatedPathName,
      this.generatedSummary,
      this.computedWeights,
      required this.profileVersion,
      this.guitar,
      this.playedWith,
      this.cleanSkills,
      this.problem,
      this.comingUp,
      this.currentSong,
      this.backAfterBreak,
      this.stretchesBother,
      this.practiceWay,
      required this.createdAtUtc,
      required this.updatedAtUtc});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mission'] = Variable<String>(mission);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['days_per_week'] = Variable<int>(daysPerWeek);
    map['experience'] = Variable<String>(experience);
    map['weakness'] = Variable<String>(weakness);
    map['dream_skill'] = Variable<String>(dreamSkill);
    if (!nullToAbsent || generatedPathName != null) {
      map['generated_path_name'] = Variable<String>(generatedPathName);
    }
    if (!nullToAbsent || generatedSummary != null) {
      map['generated_summary'] = Variable<String>(generatedSummary);
    }
    if (!nullToAbsent || computedWeights != null) {
      map['computed_weights'] = Variable<String>(computedWeights);
    }
    map['profile_version'] = Variable<int>(profileVersion);
    if (!nullToAbsent || guitar != null) {
      map['guitar'] = Variable<String>(guitar);
    }
    if (!nullToAbsent || playedWith != null) {
      map['played_with'] = Variable<String>(playedWith);
    }
    if (!nullToAbsent || cleanSkills != null) {
      map['clean_skills'] = Variable<String>(cleanSkills);
    }
    if (!nullToAbsent || problem != null) {
      map['problem'] = Variable<String>(problem);
    }
    if (!nullToAbsent || comingUp != null) {
      map['coming_up'] = Variable<String>(comingUp);
    }
    if (!nullToAbsent || currentSong != null) {
      map['current_song'] = Variable<String>(currentSong);
    }
    if (!nullToAbsent || backAfterBreak != null) {
      map['back_after_break'] = Variable<bool>(backAfterBreak);
    }
    if (!nullToAbsent || stretchesBother != null) {
      map['stretches_bother'] = Variable<bool>(stretchesBother);
    }
    if (!nullToAbsent || practiceWay != null) {
      map['practice_way'] = Variable<String>(practiceWay);
    }
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    return map;
  }

  GuitarDnaProfilesCompanion toCompanion(bool nullToAbsent) {
    return GuitarDnaProfilesCompanion(
      id: Value(id),
      mission: Value(mission),
      durationMinutes: Value(durationMinutes),
      daysPerWeek: Value(daysPerWeek),
      experience: Value(experience),
      weakness: Value(weakness),
      dreamSkill: Value(dreamSkill),
      generatedPathName: generatedPathName == null && nullToAbsent
          ? const Value.absent()
          : Value(generatedPathName),
      generatedSummary: generatedSummary == null && nullToAbsent
          ? const Value.absent()
          : Value(generatedSummary),
      computedWeights: computedWeights == null && nullToAbsent
          ? const Value.absent()
          : Value(computedWeights),
      profileVersion: Value(profileVersion),
      guitar:
          guitar == null && nullToAbsent ? const Value.absent() : Value(guitar),
      playedWith: playedWith == null && nullToAbsent
          ? const Value.absent()
          : Value(playedWith),
      cleanSkills: cleanSkills == null && nullToAbsent
          ? const Value.absent()
          : Value(cleanSkills),
      problem: problem == null && nullToAbsent
          ? const Value.absent()
          : Value(problem),
      comingUp: comingUp == null && nullToAbsent
          ? const Value.absent()
          : Value(comingUp),
      currentSong: currentSong == null && nullToAbsent
          ? const Value.absent()
          : Value(currentSong),
      backAfterBreak: backAfterBreak == null && nullToAbsent
          ? const Value.absent()
          : Value(backAfterBreak),
      stretchesBother: stretchesBother == null && nullToAbsent
          ? const Value.absent()
          : Value(stretchesBother),
      practiceWay: practiceWay == null && nullToAbsent
          ? const Value.absent()
          : Value(practiceWay),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory GuitarDnaProfileRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GuitarDnaProfileRow(
      id: serializer.fromJson<String>(json['id']),
      mission: serializer.fromJson<String>(json['mission']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      daysPerWeek: serializer.fromJson<int>(json['daysPerWeek']),
      experience: serializer.fromJson<String>(json['experience']),
      weakness: serializer.fromJson<String>(json['weakness']),
      dreamSkill: serializer.fromJson<String>(json['dreamSkill']),
      generatedPathName:
          serializer.fromJson<String?>(json['generatedPathName']),
      generatedSummary: serializer.fromJson<String?>(json['generatedSummary']),
      computedWeights: serializer.fromJson<String?>(json['computedWeights']),
      profileVersion: serializer.fromJson<int>(json['profileVersion']),
      guitar: serializer.fromJson<String?>(json['guitar']),
      playedWith: serializer.fromJson<String?>(json['playedWith']),
      cleanSkills: serializer.fromJson<String?>(json['cleanSkills']),
      problem: serializer.fromJson<String?>(json['problem']),
      comingUp: serializer.fromJson<String?>(json['comingUp']),
      currentSong: serializer.fromJson<String?>(json['currentSong']),
      backAfterBreak: serializer.fromJson<bool?>(json['backAfterBreak']),
      stretchesBother: serializer.fromJson<bool?>(json['stretchesBother']),
      practiceWay: serializer.fromJson<String?>(json['practiceWay']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mission': serializer.toJson<String>(mission),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'daysPerWeek': serializer.toJson<int>(daysPerWeek),
      'experience': serializer.toJson<String>(experience),
      'weakness': serializer.toJson<String>(weakness),
      'dreamSkill': serializer.toJson<String>(dreamSkill),
      'generatedPathName': serializer.toJson<String?>(generatedPathName),
      'generatedSummary': serializer.toJson<String?>(generatedSummary),
      'computedWeights': serializer.toJson<String?>(computedWeights),
      'profileVersion': serializer.toJson<int>(profileVersion),
      'guitar': serializer.toJson<String?>(guitar),
      'playedWith': serializer.toJson<String?>(playedWith),
      'cleanSkills': serializer.toJson<String?>(cleanSkills),
      'problem': serializer.toJson<String?>(problem),
      'comingUp': serializer.toJson<String?>(comingUp),
      'currentSong': serializer.toJson<String?>(currentSong),
      'backAfterBreak': serializer.toJson<bool?>(backAfterBreak),
      'stretchesBother': serializer.toJson<bool?>(stretchesBother),
      'practiceWay': serializer.toJson<String?>(practiceWay),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
    };
  }

  GuitarDnaProfileRow copyWith(
          {String? id,
          String? mission,
          int? durationMinutes,
          int? daysPerWeek,
          String? experience,
          String? weakness,
          String? dreamSkill,
          Value<String?> generatedPathName = const Value.absent(),
          Value<String?> generatedSummary = const Value.absent(),
          Value<String?> computedWeights = const Value.absent(),
          int? profileVersion,
          Value<String?> guitar = const Value.absent(),
          Value<String?> playedWith = const Value.absent(),
          Value<String?> cleanSkills = const Value.absent(),
          Value<String?> problem = const Value.absent(),
          Value<String?> comingUp = const Value.absent(),
          Value<String?> currentSong = const Value.absent(),
          Value<bool?> backAfterBreak = const Value.absent(),
          Value<bool?> stretchesBother = const Value.absent(),
          Value<String?> practiceWay = const Value.absent(),
          int? createdAtUtc,
          int? updatedAtUtc}) =>
      GuitarDnaProfileRow(
        id: id ?? this.id,
        mission: mission ?? this.mission,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        daysPerWeek: daysPerWeek ?? this.daysPerWeek,
        experience: experience ?? this.experience,
        weakness: weakness ?? this.weakness,
        dreamSkill: dreamSkill ?? this.dreamSkill,
        generatedPathName: generatedPathName.present
            ? generatedPathName.value
            : this.generatedPathName,
        generatedSummary: generatedSummary.present
            ? generatedSummary.value
            : this.generatedSummary,
        computedWeights: computedWeights.present
            ? computedWeights.value
            : this.computedWeights,
        profileVersion: profileVersion ?? this.profileVersion,
        guitar: guitar.present ? guitar.value : this.guitar,
        playedWith: playedWith.present ? playedWith.value : this.playedWith,
        cleanSkills: cleanSkills.present ? cleanSkills.value : this.cleanSkills,
        problem: problem.present ? problem.value : this.problem,
        comingUp: comingUp.present ? comingUp.value : this.comingUp,
        currentSong: currentSong.present ? currentSong.value : this.currentSong,
        backAfterBreak:
            backAfterBreak.present ? backAfterBreak.value : this.backAfterBreak,
        stretchesBother: stretchesBother.present
            ? stretchesBother.value
            : this.stretchesBother,
        practiceWay: practiceWay.present ? practiceWay.value : this.practiceWay,
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      );
  GuitarDnaProfileRow copyWithCompanion(GuitarDnaProfilesCompanion data) {
    return GuitarDnaProfileRow(
      id: data.id.present ? data.id.value : this.id,
      mission: data.mission.present ? data.mission.value : this.mission,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      daysPerWeek:
          data.daysPerWeek.present ? data.daysPerWeek.value : this.daysPerWeek,
      experience:
          data.experience.present ? data.experience.value : this.experience,
      weakness: data.weakness.present ? data.weakness.value : this.weakness,
      dreamSkill:
          data.dreamSkill.present ? data.dreamSkill.value : this.dreamSkill,
      generatedPathName: data.generatedPathName.present
          ? data.generatedPathName.value
          : this.generatedPathName,
      generatedSummary: data.generatedSummary.present
          ? data.generatedSummary.value
          : this.generatedSummary,
      computedWeights: data.computedWeights.present
          ? data.computedWeights.value
          : this.computedWeights,
      profileVersion: data.profileVersion.present
          ? data.profileVersion.value
          : this.profileVersion,
      guitar: data.guitar.present ? data.guitar.value : this.guitar,
      playedWith:
          data.playedWith.present ? data.playedWith.value : this.playedWith,
      cleanSkills:
          data.cleanSkills.present ? data.cleanSkills.value : this.cleanSkills,
      problem: data.problem.present ? data.problem.value : this.problem,
      comingUp: data.comingUp.present ? data.comingUp.value : this.comingUp,
      currentSong:
          data.currentSong.present ? data.currentSong.value : this.currentSong,
      backAfterBreak: data.backAfterBreak.present
          ? data.backAfterBreak.value
          : this.backAfterBreak,
      stretchesBother: data.stretchesBother.present
          ? data.stretchesBother.value
          : this.stretchesBother,
      practiceWay:
          data.practiceWay.present ? data.practiceWay.value : this.practiceWay,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GuitarDnaProfileRow(')
          ..write('id: $id, ')
          ..write('mission: $mission, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('experience: $experience, ')
          ..write('weakness: $weakness, ')
          ..write('dreamSkill: $dreamSkill, ')
          ..write('generatedPathName: $generatedPathName, ')
          ..write('generatedSummary: $generatedSummary, ')
          ..write('computedWeights: $computedWeights, ')
          ..write('profileVersion: $profileVersion, ')
          ..write('guitar: $guitar, ')
          ..write('playedWith: $playedWith, ')
          ..write('cleanSkills: $cleanSkills, ')
          ..write('problem: $problem, ')
          ..write('comingUp: $comingUp, ')
          ..write('currentSong: $currentSong, ')
          ..write('backAfterBreak: $backAfterBreak, ')
          ..write('stretchesBother: $stretchesBother, ')
          ..write('practiceWay: $practiceWay, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        mission,
        durationMinutes,
        daysPerWeek,
        experience,
        weakness,
        dreamSkill,
        generatedPathName,
        generatedSummary,
        computedWeights,
        profileVersion,
        guitar,
        playedWith,
        cleanSkills,
        problem,
        comingUp,
        currentSong,
        backAfterBreak,
        stretchesBother,
        practiceWay,
        createdAtUtc,
        updatedAtUtc
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GuitarDnaProfileRow &&
          other.id == this.id &&
          other.mission == this.mission &&
          other.durationMinutes == this.durationMinutes &&
          other.daysPerWeek == this.daysPerWeek &&
          other.experience == this.experience &&
          other.weakness == this.weakness &&
          other.dreamSkill == this.dreamSkill &&
          other.generatedPathName == this.generatedPathName &&
          other.generatedSummary == this.generatedSummary &&
          other.computedWeights == this.computedWeights &&
          other.profileVersion == this.profileVersion &&
          other.guitar == this.guitar &&
          other.playedWith == this.playedWith &&
          other.cleanSkills == this.cleanSkills &&
          other.problem == this.problem &&
          other.comingUp == this.comingUp &&
          other.currentSong == this.currentSong &&
          other.backAfterBreak == this.backAfterBreak &&
          other.stretchesBother == this.stretchesBother &&
          other.practiceWay == this.practiceWay &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class GuitarDnaProfilesCompanion extends UpdateCompanion<GuitarDnaProfileRow> {
  final Value<String> id;
  final Value<String> mission;
  final Value<int> durationMinutes;
  final Value<int> daysPerWeek;
  final Value<String> experience;
  final Value<String> weakness;
  final Value<String> dreamSkill;
  final Value<String?> generatedPathName;
  final Value<String?> generatedSummary;
  final Value<String?> computedWeights;
  final Value<int> profileVersion;
  final Value<String?> guitar;
  final Value<String?> playedWith;
  final Value<String?> cleanSkills;
  final Value<String?> problem;
  final Value<String?> comingUp;
  final Value<String?> currentSong;
  final Value<bool?> backAfterBreak;
  final Value<bool?> stretchesBother;
  final Value<String?> practiceWay;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int> rowid;
  const GuitarDnaProfilesCompanion({
    this.id = const Value.absent(),
    this.mission = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.daysPerWeek = const Value.absent(),
    this.experience = const Value.absent(),
    this.weakness = const Value.absent(),
    this.dreamSkill = const Value.absent(),
    this.generatedPathName = const Value.absent(),
    this.generatedSummary = const Value.absent(),
    this.computedWeights = const Value.absent(),
    this.profileVersion = const Value.absent(),
    this.guitar = const Value.absent(),
    this.playedWith = const Value.absent(),
    this.cleanSkills = const Value.absent(),
    this.problem = const Value.absent(),
    this.comingUp = const Value.absent(),
    this.currentSong = const Value.absent(),
    this.backAfterBreak = const Value.absent(),
    this.stretchesBother = const Value.absent(),
    this.practiceWay = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GuitarDnaProfilesCompanion.insert({
    required String id,
    required String mission,
    required int durationMinutes,
    required int daysPerWeek,
    required String experience,
    required String weakness,
    required String dreamSkill,
    this.generatedPathName = const Value.absent(),
    this.generatedSummary = const Value.absent(),
    this.computedWeights = const Value.absent(),
    this.profileVersion = const Value.absent(),
    this.guitar = const Value.absent(),
    this.playedWith = const Value.absent(),
    this.cleanSkills = const Value.absent(),
    this.problem = const Value.absent(),
    this.comingUp = const Value.absent(),
    this.currentSong = const Value.absent(),
    this.backAfterBreak = const Value.absent(),
    this.stretchesBother = const Value.absent(),
    this.practiceWay = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        mission = Value(mission),
        durationMinutes = Value(durationMinutes),
        daysPerWeek = Value(daysPerWeek),
        experience = Value(experience),
        weakness = Value(weakness),
        dreamSkill = Value(dreamSkill),
        createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc);
  static Insertable<GuitarDnaProfileRow> custom({
    Expression<String>? id,
    Expression<String>? mission,
    Expression<int>? durationMinutes,
    Expression<int>? daysPerWeek,
    Expression<String>? experience,
    Expression<String>? weakness,
    Expression<String>? dreamSkill,
    Expression<String>? generatedPathName,
    Expression<String>? generatedSummary,
    Expression<String>? computedWeights,
    Expression<int>? profileVersion,
    Expression<String>? guitar,
    Expression<String>? playedWith,
    Expression<String>? cleanSkills,
    Expression<String>? problem,
    Expression<String>? comingUp,
    Expression<String>? currentSong,
    Expression<bool>? backAfterBreak,
    Expression<bool>? stretchesBother,
    Expression<String>? practiceWay,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mission != null) 'mission': mission,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      if (experience != null) 'experience': experience,
      if (weakness != null) 'weakness': weakness,
      if (dreamSkill != null) 'dream_skill': dreamSkill,
      if (generatedPathName != null) 'generated_path_name': generatedPathName,
      if (generatedSummary != null) 'generated_summary': generatedSummary,
      if (computedWeights != null) 'computed_weights': computedWeights,
      if (profileVersion != null) 'profile_version': profileVersion,
      if (guitar != null) 'guitar': guitar,
      if (playedWith != null) 'played_with': playedWith,
      if (cleanSkills != null) 'clean_skills': cleanSkills,
      if (problem != null) 'problem': problem,
      if (comingUp != null) 'coming_up': comingUp,
      if (currentSong != null) 'current_song': currentSong,
      if (backAfterBreak != null) 'back_after_break': backAfterBreak,
      if (stretchesBother != null) 'stretches_bother': stretchesBother,
      if (practiceWay != null) 'practice_way': practiceWay,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GuitarDnaProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? mission,
      Value<int>? durationMinutes,
      Value<int>? daysPerWeek,
      Value<String>? experience,
      Value<String>? weakness,
      Value<String>? dreamSkill,
      Value<String?>? generatedPathName,
      Value<String?>? generatedSummary,
      Value<String?>? computedWeights,
      Value<int>? profileVersion,
      Value<String?>? guitar,
      Value<String?>? playedWith,
      Value<String?>? cleanSkills,
      Value<String?>? problem,
      Value<String?>? comingUp,
      Value<String?>? currentSong,
      Value<bool?>? backAfterBreak,
      Value<bool?>? stretchesBother,
      Value<String?>? practiceWay,
      Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int>? rowid}) {
    return GuitarDnaProfilesCompanion(
      id: id ?? this.id,
      mission: mission ?? this.mission,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      experience: experience ?? this.experience,
      weakness: weakness ?? this.weakness,
      dreamSkill: dreamSkill ?? this.dreamSkill,
      generatedPathName: generatedPathName ?? this.generatedPathName,
      generatedSummary: generatedSummary ?? this.generatedSummary,
      computedWeights: computedWeights ?? this.computedWeights,
      profileVersion: profileVersion ?? this.profileVersion,
      guitar: guitar ?? this.guitar,
      playedWith: playedWith ?? this.playedWith,
      cleanSkills: cleanSkills ?? this.cleanSkills,
      problem: problem ?? this.problem,
      comingUp: comingUp ?? this.comingUp,
      currentSong: currentSong ?? this.currentSong,
      backAfterBreak: backAfterBreak ?? this.backAfterBreak,
      stretchesBother: stretchesBother ?? this.stretchesBother,
      practiceWay: practiceWay ?? this.practiceWay,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mission.present) {
      map['mission'] = Variable<String>(mission.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (daysPerWeek.present) {
      map['days_per_week'] = Variable<int>(daysPerWeek.value);
    }
    if (experience.present) {
      map['experience'] = Variable<String>(experience.value);
    }
    if (weakness.present) {
      map['weakness'] = Variable<String>(weakness.value);
    }
    if (dreamSkill.present) {
      map['dream_skill'] = Variable<String>(dreamSkill.value);
    }
    if (generatedPathName.present) {
      map['generated_path_name'] = Variable<String>(generatedPathName.value);
    }
    if (generatedSummary.present) {
      map['generated_summary'] = Variable<String>(generatedSummary.value);
    }
    if (computedWeights.present) {
      map['computed_weights'] = Variable<String>(computedWeights.value);
    }
    if (profileVersion.present) {
      map['profile_version'] = Variable<int>(profileVersion.value);
    }
    if (guitar.present) {
      map['guitar'] = Variable<String>(guitar.value);
    }
    if (playedWith.present) {
      map['played_with'] = Variable<String>(playedWith.value);
    }
    if (cleanSkills.present) {
      map['clean_skills'] = Variable<String>(cleanSkills.value);
    }
    if (problem.present) {
      map['problem'] = Variable<String>(problem.value);
    }
    if (comingUp.present) {
      map['coming_up'] = Variable<String>(comingUp.value);
    }
    if (currentSong.present) {
      map['current_song'] = Variable<String>(currentSong.value);
    }
    if (backAfterBreak.present) {
      map['back_after_break'] = Variable<bool>(backAfterBreak.value);
    }
    if (stretchesBother.present) {
      map['stretches_bother'] = Variable<bool>(stretchesBother.value);
    }
    if (practiceWay.present) {
      map['practice_way'] = Variable<String>(practiceWay.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GuitarDnaProfilesCompanion(')
          ..write('id: $id, ')
          ..write('mission: $mission, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('daysPerWeek: $daysPerWeek, ')
          ..write('experience: $experience, ')
          ..write('weakness: $weakness, ')
          ..write('dreamSkill: $dreamSkill, ')
          ..write('generatedPathName: $generatedPathName, ')
          ..write('generatedSummary: $generatedSummary, ')
          ..write('computedWeights: $computedWeights, ')
          ..write('profileVersion: $profileVersion, ')
          ..write('guitar: $guitar, ')
          ..write('playedWith: $playedWith, ')
          ..write('cleanSkills: $cleanSkills, ')
          ..write('problem: $problem, ')
          ..write('comingUp: $comingUp, ')
          ..write('currentSong: $currentSong, ')
          ..write('backAfterBreak: $backAfterBreak, ')
          ..write('stretchesBother: $stretchesBother, ')
          ..write('practiceWay: $practiceWay, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfileInspirationsTable extends ProfileInspirations
    with TableInfo<$ProfileInspirationsTable, ProfileInspirationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileInspirationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES guitar_dna_profiles (id) ON DELETE CASCADE'));
  static const VerificationMeta _inspirationIdMeta =
      const VerificationMeta('inspirationId');
  @override
  late final GeneratedColumn<String> inspirationId = GeneratedColumn<String>(
      'inspiration_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customDisplayNameMeta =
      const VerificationMeta('customDisplayName');
  @override
  late final GeneratedColumn<String> customDisplayName =
      GeneratedColumn<String>('custom_display_name', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
      'position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [profileId, inspirationId, customDisplayName, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_inspirations';
  @override
  VerificationContext validateIntegrity(
      Insertable<ProfileInspirationRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('inspiration_id')) {
      context.handle(
          _inspirationIdMeta,
          inspirationId.isAcceptableOrUnknown(
              data['inspiration_id']!, _inspirationIdMeta));
    } else if (isInserting) {
      context.missing(_inspirationIdMeta);
    }
    if (data.containsKey('custom_display_name')) {
      context.handle(
          _customDisplayNameMeta,
          customDisplayName.isAcceptableOrUnknown(
              data['custom_display_name']!, _customDisplayNameMeta));
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, inspirationId, position};
  @override
  ProfileInspirationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileInspirationRow(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      inspirationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}inspiration_id'])!,
      customDisplayName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}custom_display_name']),
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}position'])!,
    );
  }

  @override
  $ProfileInspirationsTable createAlias(String alias) {
    return $ProfileInspirationsTable(attachedDatabase, alias);
  }
}

class ProfileInspirationRow extends DataClass
    implements Insertable<ProfileInspirationRow> {
  final String profileId;
  final String inspirationId;
  final String? customDisplayName;
  final int position;
  const ProfileInspirationRow(
      {required this.profileId,
      required this.inspirationId,
      this.customDisplayName,
      required this.position});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['inspiration_id'] = Variable<String>(inspirationId);
    if (!nullToAbsent || customDisplayName != null) {
      map['custom_display_name'] = Variable<String>(customDisplayName);
    }
    map['position'] = Variable<int>(position);
    return map;
  }

  ProfileInspirationsCompanion toCompanion(bool nullToAbsent) {
    return ProfileInspirationsCompanion(
      profileId: Value(profileId),
      inspirationId: Value(inspirationId),
      customDisplayName: customDisplayName == null && nullToAbsent
          ? const Value.absent()
          : Value(customDisplayName),
      position: Value(position),
    );
  }

  factory ProfileInspirationRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileInspirationRow(
      profileId: serializer.fromJson<String>(json['profileId']),
      inspirationId: serializer.fromJson<String>(json['inspirationId']),
      customDisplayName:
          serializer.fromJson<String?>(json['customDisplayName']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'inspirationId': serializer.toJson<String>(inspirationId),
      'customDisplayName': serializer.toJson<String?>(customDisplayName),
      'position': serializer.toJson<int>(position),
    };
  }

  ProfileInspirationRow copyWith(
          {String? profileId,
          String? inspirationId,
          Value<String?> customDisplayName = const Value.absent(),
          int? position}) =>
      ProfileInspirationRow(
        profileId: profileId ?? this.profileId,
        inspirationId: inspirationId ?? this.inspirationId,
        customDisplayName: customDisplayName.present
            ? customDisplayName.value
            : this.customDisplayName,
        position: position ?? this.position,
      );
  ProfileInspirationRow copyWithCompanion(ProfileInspirationsCompanion data) {
    return ProfileInspirationRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      inspirationId: data.inspirationId.present
          ? data.inspirationId.value
          : this.inspirationId,
      customDisplayName: data.customDisplayName.present
          ? data.customDisplayName.value
          : this.customDisplayName,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileInspirationRow(')
          ..write('profileId: $profileId, ')
          ..write('inspirationId: $inspirationId, ')
          ..write('customDisplayName: $customDisplayName, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(profileId, inspirationId, customDisplayName, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileInspirationRow &&
          other.profileId == this.profileId &&
          other.inspirationId == this.inspirationId &&
          other.customDisplayName == this.customDisplayName &&
          other.position == this.position);
}

class ProfileInspirationsCompanion
    extends UpdateCompanion<ProfileInspirationRow> {
  final Value<String> profileId;
  final Value<String> inspirationId;
  final Value<String?> customDisplayName;
  final Value<int> position;
  final Value<int> rowid;
  const ProfileInspirationsCompanion({
    this.profileId = const Value.absent(),
    this.inspirationId = const Value.absent(),
    this.customDisplayName = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileInspirationsCompanion.insert({
    required String profileId,
    required String inspirationId,
    this.customDisplayName = const Value.absent(),
    required int position,
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        inspirationId = Value(inspirationId),
        position = Value(position);
  static Insertable<ProfileInspirationRow> custom({
    Expression<String>? profileId,
    Expression<String>? inspirationId,
    Expression<String>? customDisplayName,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (inspirationId != null) 'inspiration_id': inspirationId,
      if (customDisplayName != null) 'custom_display_name': customDisplayName,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileInspirationsCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? inspirationId,
      Value<String?>? customDisplayName,
      Value<int>? position,
      Value<int>? rowid}) {
    return ProfileInspirationsCompanion(
      profileId: profileId ?? this.profileId,
      inspirationId: inspirationId ?? this.inspirationId,
      customDisplayName: customDisplayName ?? this.customDisplayName,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (inspirationId.present) {
      map['inspiration_id'] = Variable<String>(inspirationId.value);
    }
    if (customDisplayName.present) {
      map['custom_display_name'] = Variable<String>(customDisplayName.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileInspirationsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('inspirationId: $inspirationId, ')
          ..write('customDisplayName: $customDisplayName, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfileInspirationTraitsTable extends ProfileInspirationTraits
    with TableInfo<$ProfileInspirationTraitsTable, ProfileInspirationTraitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileInspirationTraitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES guitar_dna_profiles (id) ON DELETE CASCADE'));
  static const VerificationMeta _inspirationIdMeta =
      const VerificationMeta('inspirationId');
  @override
  late final GeneratedColumn<String> inspirationId = GeneratedColumn<String>(
      'inspiration_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _traitIdMeta =
      const VerificationMeta('traitId');
  @override
  late final GeneratedColumn<String> traitId = GeneratedColumn<String>(
      'trait_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [profileId, inspirationId, traitId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_inspiration_traits';
  @override
  VerificationContext validateIntegrity(
      Insertable<ProfileInspirationTraitRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('inspiration_id')) {
      context.handle(
          _inspirationIdMeta,
          inspirationId.isAcceptableOrUnknown(
              data['inspiration_id']!, _inspirationIdMeta));
    } else if (isInserting) {
      context.missing(_inspirationIdMeta);
    }
    if (data.containsKey('trait_id')) {
      context.handle(_traitIdMeta,
          traitId.isAcceptableOrUnknown(data['trait_id']!, _traitIdMeta));
    } else if (isInserting) {
      context.missing(_traitIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, inspirationId, traitId};
  @override
  ProfileInspirationTraitRow map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileInspirationTraitRow(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      inspirationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}inspiration_id'])!,
      traitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}trait_id'])!,
    );
  }

  @override
  $ProfileInspirationTraitsTable createAlias(String alias) {
    return $ProfileInspirationTraitsTable(attachedDatabase, alias);
  }
}

class ProfileInspirationTraitRow extends DataClass
    implements Insertable<ProfileInspirationTraitRow> {
  final String profileId;
  final String inspirationId;
  final String traitId;
  const ProfileInspirationTraitRow(
      {required this.profileId,
      required this.inspirationId,
      required this.traitId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['inspiration_id'] = Variable<String>(inspirationId);
    map['trait_id'] = Variable<String>(traitId);
    return map;
  }

  ProfileInspirationTraitsCompanion toCompanion(bool nullToAbsent) {
    return ProfileInspirationTraitsCompanion(
      profileId: Value(profileId),
      inspirationId: Value(inspirationId),
      traitId: Value(traitId),
    );
  }

  factory ProfileInspirationTraitRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileInspirationTraitRow(
      profileId: serializer.fromJson<String>(json['profileId']),
      inspirationId: serializer.fromJson<String>(json['inspirationId']),
      traitId: serializer.fromJson<String>(json['traitId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'inspirationId': serializer.toJson<String>(inspirationId),
      'traitId': serializer.toJson<String>(traitId),
    };
  }

  ProfileInspirationTraitRow copyWith(
          {String? profileId, String? inspirationId, String? traitId}) =>
      ProfileInspirationTraitRow(
        profileId: profileId ?? this.profileId,
        inspirationId: inspirationId ?? this.inspirationId,
        traitId: traitId ?? this.traitId,
      );
  ProfileInspirationTraitRow copyWithCompanion(
      ProfileInspirationTraitsCompanion data) {
    return ProfileInspirationTraitRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      inspirationId: data.inspirationId.present
          ? data.inspirationId.value
          : this.inspirationId,
      traitId: data.traitId.present ? data.traitId.value : this.traitId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileInspirationTraitRow(')
          ..write('profileId: $profileId, ')
          ..write('inspirationId: $inspirationId, ')
          ..write('traitId: $traitId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, inspirationId, traitId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileInspirationTraitRow &&
          other.profileId == this.profileId &&
          other.inspirationId == this.inspirationId &&
          other.traitId == this.traitId);
}

class ProfileInspirationTraitsCompanion
    extends UpdateCompanion<ProfileInspirationTraitRow> {
  final Value<String> profileId;
  final Value<String> inspirationId;
  final Value<String> traitId;
  final Value<int> rowid;
  const ProfileInspirationTraitsCompanion({
    this.profileId = const Value.absent(),
    this.inspirationId = const Value.absent(),
    this.traitId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileInspirationTraitsCompanion.insert({
    required String profileId,
    required String inspirationId,
    required String traitId,
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        inspirationId = Value(inspirationId),
        traitId = Value(traitId);
  static Insertable<ProfileInspirationTraitRow> custom({
    Expression<String>? profileId,
    Expression<String>? inspirationId,
    Expression<String>? traitId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (inspirationId != null) 'inspiration_id': inspirationId,
      if (traitId != null) 'trait_id': traitId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileInspirationTraitsCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? inspirationId,
      Value<String>? traitId,
      Value<int>? rowid}) {
    return ProfileInspirationTraitsCompanion(
      profileId: profileId ?? this.profileId,
      inspirationId: inspirationId ?? this.inspirationId,
      traitId: traitId ?? this.traitId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (inspirationId.present) {
      map['inspiration_id'] = Variable<String>(inspirationId.value);
    }
    if (traitId.present) {
      map['trait_id'] = Variable<String>(traitId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileInspirationTraitsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('inspirationId: $inspirationId, ')
          ..write('traitId: $traitId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfileStylesTable extends ProfileStyles
    with TableInfo<$ProfileStylesTable, ProfileStyleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileStylesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES guitar_dna_profiles (id) ON DELETE CASCADE'));
  static const VerificationMeta _styleIdMeta =
      const VerificationMeta('styleId');
  @override
  late final GeneratedColumn<String> styleId = GeneratedColumn<String>(
      'style_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [profileId, styleId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_styles';
  @override
  VerificationContext validateIntegrity(Insertable<ProfileStyleRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('style_id')) {
      context.handle(_styleIdMeta,
          styleId.isAcceptableOrUnknown(data['style_id']!, _styleIdMeta));
    } else if (isInserting) {
      context.missing(_styleIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, styleId};
  @override
  ProfileStyleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileStyleRow(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      styleId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}style_id'])!,
    );
  }

  @override
  $ProfileStylesTable createAlias(String alias) {
    return $ProfileStylesTable(attachedDatabase, alias);
  }
}

class ProfileStyleRow extends DataClass implements Insertable<ProfileStyleRow> {
  final String profileId;
  final String styleId;
  const ProfileStyleRow({required this.profileId, required this.styleId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['style_id'] = Variable<String>(styleId);
    return map;
  }

  ProfileStylesCompanion toCompanion(bool nullToAbsent) {
    return ProfileStylesCompanion(
      profileId: Value(profileId),
      styleId: Value(styleId),
    );
  }

  factory ProfileStyleRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileStyleRow(
      profileId: serializer.fromJson<String>(json['profileId']),
      styleId: serializer.fromJson<String>(json['styleId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'styleId': serializer.toJson<String>(styleId),
    };
  }

  ProfileStyleRow copyWith({String? profileId, String? styleId}) =>
      ProfileStyleRow(
        profileId: profileId ?? this.profileId,
        styleId: styleId ?? this.styleId,
      );
  ProfileStyleRow copyWithCompanion(ProfileStylesCompanion data) {
    return ProfileStyleRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      styleId: data.styleId.present ? data.styleId.value : this.styleId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileStyleRow(')
          ..write('profileId: $profileId, ')
          ..write('styleId: $styleId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, styleId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileStyleRow &&
          other.profileId == this.profileId &&
          other.styleId == this.styleId);
}

class ProfileStylesCompanion extends UpdateCompanion<ProfileStyleRow> {
  final Value<String> profileId;
  final Value<String> styleId;
  final Value<int> rowid;
  const ProfileStylesCompanion({
    this.profileId = const Value.absent(),
    this.styleId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileStylesCompanion.insert({
    required String profileId,
    required String styleId,
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        styleId = Value(styleId);
  static Insertable<ProfileStyleRow> custom({
    Expression<String>? profileId,
    Expression<String>? styleId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (styleId != null) 'style_id': styleId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileStylesCompanion copyWith(
      {Value<String>? profileId, Value<String>? styleId, Value<int>? rowid}) {
    return ProfileStylesCompanion(
      profileId: profileId ?? this.profileId,
      styleId: styleId ?? this.styleId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (styleId.present) {
      map['style_id'] = Variable<String>(styleId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileStylesCompanion(')
          ..write('profileId: $profileId, ')
          ..write('styleId: $styleId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PracticeTagsTable extends PracticeTags
    with TableInfo<$PracticeTagsTable, PracticeTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PracticeTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _normalizedNameMeta =
      const VerificationMeta('normalizedName');
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
      'normalized_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  @override
  List<GeneratedColumn> get $columns => [id, displayName, normalizedName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_tags';
  @override
  VerificationContext validateIntegrity(Insertable<PracticeTagRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
          _normalizedNameMeta,
          normalizedName.isAcceptableOrUnknown(
              data['normalized_name']!, _normalizedNameMeta));
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PracticeTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeTagRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      normalizedName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}normalized_name'])!,
    );
  }

  @override
  $PracticeTagsTable createAlias(String alias) {
    return $PracticeTagsTable(attachedDatabase, alias);
  }
}

class PracticeTagRow extends DataClass implements Insertable<PracticeTagRow> {
  final String id;
  final String displayName;
  final String normalizedName;
  const PracticeTagRow(
      {required this.id,
      required this.displayName,
      required this.normalizedName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    map['normalized_name'] = Variable<String>(normalizedName);
    return map;
  }

  PracticeTagsCompanion toCompanion(bool nullToAbsent) {
    return PracticeTagsCompanion(
      id: Value(id),
      displayName: Value(displayName),
      normalizedName: Value(normalizedName),
    );
  }

  factory PracticeTagRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeTagRow(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'normalizedName': serializer.toJson<String>(normalizedName),
    };
  }

  PracticeTagRow copyWith(
          {String? id, String? displayName, String? normalizedName}) =>
      PracticeTagRow(
        id: id ?? this.id,
        displayName: displayName ?? this.displayName,
        normalizedName: normalizedName ?? this.normalizedName,
      );
  PracticeTagRow copyWithCompanion(PracticeTagsCompanion data) {
    return PracticeTagRow(
      id: data.id.present ? data.id.value : this.id,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeTagRow(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('normalizedName: $normalizedName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, displayName, normalizedName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeTagRow &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.normalizedName == this.normalizedName);
}

class PracticeTagsCompanion extends UpdateCompanion<PracticeTagRow> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<String> normalizedName;
  final Value<int> rowid;
  const PracticeTagsCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PracticeTagsCompanion.insert({
    required String id,
    required String displayName,
    required String normalizedName,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        displayName = Value(displayName),
        normalizedName = Value(normalizedName);
  static Insertable<PracticeTagRow> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? normalizedName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PracticeTagsCompanion copyWith(
      {Value<String>? id,
      Value<String>? displayName,
      Value<String>? normalizedName,
      Value<int>? rowid}) {
    return PracticeTagsCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      normalizedName: normalizedName ?? this.normalizedName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeTagsCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, ExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _progressionStartBpmMeta =
      const VerificationMeta('progressionStartBpm');
  @override
  late final GeneratedColumn<int> progressionStartBpm = GeneratedColumn<int>(
      'progression_start_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _progressionTargetBpmMeta =
      const VerificationMeta('progressionTargetBpm');
  @override
  late final GeneratedColumn<int> progressionTargetBpm = GeneratedColumn<int>(
      'progression_target_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _progressionIncrementBpmMeta =
      const VerificationMeta('progressionIncrementBpm');
  @override
  late final GeneratedColumn<int> progressionIncrementBpm =
      GeneratedColumn<int>('progression_increment_bpm', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _progressionCleanAttemptsRequiredMeta =
      const VerificationMeta('progressionCleanAttemptsRequired');
  @override
  late final GeneratedColumn<int> progressionCleanAttemptsRequired =
      GeneratedColumn<int>(
          'progression_clean_attempts_required', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _defaultBpmMeta =
      const VerificationMeta('defaultBpm');
  @override
  late final GeneratedColumn<int> defaultBpm = GeneratedColumn<int>(
      'default_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _targetBpmMeta =
      const VerificationMeta('targetBpm');
  @override
  late final GeneratedColumn<int> targetBpm = GeneratedColumn<int>(
      'target_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _defaultFocusDurationUsMeta =
      const VerificationMeta('defaultFocusDurationUs');
  @override
  late final GeneratedColumn<int> defaultFocusDurationUs = GeneratedColumn<int>(
      'default_focus_duration_us', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _defaultTuningLabelMeta =
      const VerificationMeta('defaultTuningLabel');
  @override
  late final GeneratedColumn<String> defaultTuningLabel =
      GeneratedColumn<String>('default_tuning_label', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
      'difficulty', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _videoUrlMeta =
      const VerificationMeta('videoUrl');
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
      'video_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _videoLabelMeta =
      const VerificationMeta('videoLabel');
  @override
  late final GeneratedColumn<String> videoLabel = GeneratedColumn<String>(
      'video_label', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        progressionStartBpm,
        progressionTargetBpm,
        progressionIncrementBpm,
        progressionCleanAttemptsRequired,
        id,
        name,
        description,
        instructions,
        defaultBpm,
        targetBpm,
        defaultFocusDurationUs,
        defaultTuningLabel,
        difficulty,
        videoUrl,
        videoLabel
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(Insertable<ExerciseRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('progression_start_bpm')) {
      context.handle(
          _progressionStartBpmMeta,
          progressionStartBpm.isAcceptableOrUnknown(
              data['progression_start_bpm']!, _progressionStartBpmMeta));
    }
    if (data.containsKey('progression_target_bpm')) {
      context.handle(
          _progressionTargetBpmMeta,
          progressionTargetBpm.isAcceptableOrUnknown(
              data['progression_target_bpm']!, _progressionTargetBpmMeta));
    }
    if (data.containsKey('progression_increment_bpm')) {
      context.handle(
          _progressionIncrementBpmMeta,
          progressionIncrementBpm.isAcceptableOrUnknown(
              data['progression_increment_bpm']!,
              _progressionIncrementBpmMeta));
    }
    if (data.containsKey('progression_clean_attempts_required')) {
      context.handle(
          _progressionCleanAttemptsRequiredMeta,
          progressionCleanAttemptsRequired.isAcceptableOrUnknown(
              data['progression_clean_attempts_required']!,
              _progressionCleanAttemptsRequiredMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    }
    if (data.containsKey('default_bpm')) {
      context.handle(
          _defaultBpmMeta,
          defaultBpm.isAcceptableOrUnknown(
              data['default_bpm']!, _defaultBpmMeta));
    }
    if (data.containsKey('target_bpm')) {
      context.handle(_targetBpmMeta,
          targetBpm.isAcceptableOrUnknown(data['target_bpm']!, _targetBpmMeta));
    }
    if (data.containsKey('default_focus_duration_us')) {
      context.handle(
          _defaultFocusDurationUsMeta,
          defaultFocusDurationUs.isAcceptableOrUnknown(
              data['default_focus_duration_us']!, _defaultFocusDurationUsMeta));
    }
    if (data.containsKey('default_tuning_label')) {
      context.handle(
          _defaultTuningLabelMeta,
          defaultTuningLabel.isAcceptableOrUnknown(
              data['default_tuning_label']!, _defaultTuningLabelMeta));
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    }
    if (data.containsKey('video_url')) {
      context.handle(_videoUrlMeta,
          videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta));
    }
    if (data.containsKey('video_label')) {
      context.handle(
          _videoLabelMeta,
          videoLabel.isAcceptableOrUnknown(
              data['video_label']!, _videoLabelMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      progressionStartBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}progression_start_bpm']),
      progressionTargetBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}progression_target_bpm']),
      progressionIncrementBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}progression_increment_bpm']),
      progressionCleanAttemptsRequired: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}progression_clean_attempts_required']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions']),
      defaultBpm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}default_bpm']),
      targetBpm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_bpm']),
      defaultFocusDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}default_focus_duration_us']),
      defaultTuningLabel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}default_tuning_label']),
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}difficulty']),
      videoUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}video_url']),
      videoLabel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}video_label']),
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }
}

class ExerciseRow extends DataClass implements Insertable<ExerciseRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final int? progressionStartBpm;
  final int? progressionTargetBpm;
  final int? progressionIncrementBpm;
  final int? progressionCleanAttemptsRequired;
  final String id;
  final String name;
  final String? description;
  final String? instructions;
  final int? defaultBpm;
  final int? targetBpm;
  final int? defaultFocusDurationUs;

  /// Opaque free text: 'Standard', 'Drop D', 'D A D G A D'. Never parsed.
  final String? defaultTuningLabel;

  /// 1..5, descriptive only. Never an input to progression. Added in v4.
  final int? difficulty;

  /// An external reference, opened in the browser. Nothing is downloaded,
  /// embedded or cached. Added in v4.
  final String? videoUrl;
  final String? videoLabel;
  const ExerciseRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      this.progressionStartBpm,
      this.progressionTargetBpm,
      this.progressionIncrementBpm,
      this.progressionCleanAttemptsRequired,
      required this.id,
      required this.name,
      this.description,
      this.instructions,
      this.defaultBpm,
      this.targetBpm,
      this.defaultFocusDurationUs,
      this.defaultTuningLabel,
      this.difficulty,
      this.videoUrl,
      this.videoLabel});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || progressionStartBpm != null) {
      map['progression_start_bpm'] = Variable<int>(progressionStartBpm);
    }
    if (!nullToAbsent || progressionTargetBpm != null) {
      map['progression_target_bpm'] = Variable<int>(progressionTargetBpm);
    }
    if (!nullToAbsent || progressionIncrementBpm != null) {
      map['progression_increment_bpm'] = Variable<int>(progressionIncrementBpm);
    }
    if (!nullToAbsent || progressionCleanAttemptsRequired != null) {
      map['progression_clean_attempts_required'] =
          Variable<int>(progressionCleanAttemptsRequired);
    }
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || instructions != null) {
      map['instructions'] = Variable<String>(instructions);
    }
    if (!nullToAbsent || defaultBpm != null) {
      map['default_bpm'] = Variable<int>(defaultBpm);
    }
    if (!nullToAbsent || targetBpm != null) {
      map['target_bpm'] = Variable<int>(targetBpm);
    }
    if (!nullToAbsent || defaultFocusDurationUs != null) {
      map['default_focus_duration_us'] = Variable<int>(defaultFocusDurationUs);
    }
    if (!nullToAbsent || defaultTuningLabel != null) {
      map['default_tuning_label'] = Variable<String>(defaultTuningLabel);
    }
    if (!nullToAbsent || difficulty != null) {
      map['difficulty'] = Variable<int>(difficulty);
    }
    if (!nullToAbsent || videoUrl != null) {
      map['video_url'] = Variable<String>(videoUrl);
    }
    if (!nullToAbsent || videoLabel != null) {
      map['video_label'] = Variable<String>(videoLabel);
    }
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      progressionStartBpm: progressionStartBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(progressionStartBpm),
      progressionTargetBpm: progressionTargetBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(progressionTargetBpm),
      progressionIncrementBpm: progressionIncrementBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(progressionIncrementBpm),
      progressionCleanAttemptsRequired:
          progressionCleanAttemptsRequired == null && nullToAbsent
              ? const Value.absent()
              : Value(progressionCleanAttemptsRequired),
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      instructions: instructions == null && nullToAbsent
          ? const Value.absent()
          : Value(instructions),
      defaultBpm: defaultBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultBpm),
      targetBpm: targetBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(targetBpm),
      defaultFocusDurationUs: defaultFocusDurationUs == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultFocusDurationUs),
      defaultTuningLabel: defaultTuningLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultTuningLabel),
      difficulty: difficulty == null && nullToAbsent
          ? const Value.absent()
          : Value(difficulty),
      videoUrl: videoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(videoUrl),
      videoLabel: videoLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(videoLabel),
    );
  }

  factory ExerciseRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      progressionStartBpm:
          serializer.fromJson<int?>(json['progressionStartBpm']),
      progressionTargetBpm:
          serializer.fromJson<int?>(json['progressionTargetBpm']),
      progressionIncrementBpm:
          serializer.fromJson<int?>(json['progressionIncrementBpm']),
      progressionCleanAttemptsRequired:
          serializer.fromJson<int?>(json['progressionCleanAttemptsRequired']),
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      instructions: serializer.fromJson<String?>(json['instructions']),
      defaultBpm: serializer.fromJson<int?>(json['defaultBpm']),
      targetBpm: serializer.fromJson<int?>(json['targetBpm']),
      defaultFocusDurationUs:
          serializer.fromJson<int?>(json['defaultFocusDurationUs']),
      defaultTuningLabel:
          serializer.fromJson<String?>(json['defaultTuningLabel']),
      difficulty: serializer.fromJson<int?>(json['difficulty']),
      videoUrl: serializer.fromJson<String?>(json['videoUrl']),
      videoLabel: serializer.fromJson<String?>(json['videoLabel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'progressionStartBpm': serializer.toJson<int?>(progressionStartBpm),
      'progressionTargetBpm': serializer.toJson<int?>(progressionTargetBpm),
      'progressionIncrementBpm':
          serializer.toJson<int?>(progressionIncrementBpm),
      'progressionCleanAttemptsRequired':
          serializer.toJson<int?>(progressionCleanAttemptsRequired),
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'instructions': serializer.toJson<String?>(instructions),
      'defaultBpm': serializer.toJson<int?>(defaultBpm),
      'targetBpm': serializer.toJson<int?>(targetBpm),
      'defaultFocusDurationUs': serializer.toJson<int?>(defaultFocusDurationUs),
      'defaultTuningLabel': serializer.toJson<String?>(defaultTuningLabel),
      'difficulty': serializer.toJson<int?>(difficulty),
      'videoUrl': serializer.toJson<String?>(videoUrl),
      'videoLabel': serializer.toJson<String?>(videoLabel),
    };
  }

  ExerciseRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          Value<int?> progressionStartBpm = const Value.absent(),
          Value<int?> progressionTargetBpm = const Value.absent(),
          Value<int?> progressionIncrementBpm = const Value.absent(),
          Value<int?> progressionCleanAttemptsRequired = const Value.absent(),
          String? id,
          String? name,
          Value<String?> description = const Value.absent(),
          Value<String?> instructions = const Value.absent(),
          Value<int?> defaultBpm = const Value.absent(),
          Value<int?> targetBpm = const Value.absent(),
          Value<int?> defaultFocusDurationUs = const Value.absent(),
          Value<String?> defaultTuningLabel = const Value.absent(),
          Value<int?> difficulty = const Value.absent(),
          Value<String?> videoUrl = const Value.absent(),
          Value<String?> videoLabel = const Value.absent()}) =>
      ExerciseRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        progressionStartBpm: progressionStartBpm.present
            ? progressionStartBpm.value
            : this.progressionStartBpm,
        progressionTargetBpm: progressionTargetBpm.present
            ? progressionTargetBpm.value
            : this.progressionTargetBpm,
        progressionIncrementBpm: progressionIncrementBpm.present
            ? progressionIncrementBpm.value
            : this.progressionIncrementBpm,
        progressionCleanAttemptsRequired:
            progressionCleanAttemptsRequired.present
                ? progressionCleanAttemptsRequired.value
                : this.progressionCleanAttemptsRequired,
        id: id ?? this.id,
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        instructions:
            instructions.present ? instructions.value : this.instructions,
        defaultBpm: defaultBpm.present ? defaultBpm.value : this.defaultBpm,
        targetBpm: targetBpm.present ? targetBpm.value : this.targetBpm,
        defaultFocusDurationUs: defaultFocusDurationUs.present
            ? defaultFocusDurationUs.value
            : this.defaultFocusDurationUs,
        defaultTuningLabel: defaultTuningLabel.present
            ? defaultTuningLabel.value
            : this.defaultTuningLabel,
        difficulty: difficulty.present ? difficulty.value : this.difficulty,
        videoUrl: videoUrl.present ? videoUrl.value : this.videoUrl,
        videoLabel: videoLabel.present ? videoLabel.value : this.videoLabel,
      );
  ExerciseRow copyWithCompanion(ExercisesCompanion data) {
    return ExerciseRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      progressionStartBpm: data.progressionStartBpm.present
          ? data.progressionStartBpm.value
          : this.progressionStartBpm,
      progressionTargetBpm: data.progressionTargetBpm.present
          ? data.progressionTargetBpm.value
          : this.progressionTargetBpm,
      progressionIncrementBpm: data.progressionIncrementBpm.present
          ? data.progressionIncrementBpm.value
          : this.progressionIncrementBpm,
      progressionCleanAttemptsRequired:
          data.progressionCleanAttemptsRequired.present
              ? data.progressionCleanAttemptsRequired.value
              : this.progressionCleanAttemptsRequired,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      defaultBpm:
          data.defaultBpm.present ? data.defaultBpm.value : this.defaultBpm,
      targetBpm: data.targetBpm.present ? data.targetBpm.value : this.targetBpm,
      defaultFocusDurationUs: data.defaultFocusDurationUs.present
          ? data.defaultFocusDurationUs.value
          : this.defaultFocusDurationUs,
      defaultTuningLabel: data.defaultTuningLabel.present
          ? data.defaultTuningLabel.value
          : this.defaultTuningLabel,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      videoUrl: data.videoUrl.present ? data.videoUrl.value : this.videoUrl,
      videoLabel:
          data.videoLabel.present ? data.videoLabel.value : this.videoLabel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('progressionStartBpm: $progressionStartBpm, ')
          ..write('progressionTargetBpm: $progressionTargetBpm, ')
          ..write('progressionIncrementBpm: $progressionIncrementBpm, ')
          ..write(
              'progressionCleanAttemptsRequired: $progressionCleanAttemptsRequired, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('instructions: $instructions, ')
          ..write('defaultBpm: $defaultBpm, ')
          ..write('targetBpm: $targetBpm, ')
          ..write('defaultFocusDurationUs: $defaultFocusDurationUs, ')
          ..write('defaultTuningLabel: $defaultTuningLabel, ')
          ..write('difficulty: $difficulty, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('videoLabel: $videoLabel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      createdAtUtc,
      updatedAtUtc,
      deletedAtUtc,
      revision,
      progressionStartBpm,
      progressionTargetBpm,
      progressionIncrementBpm,
      progressionCleanAttemptsRequired,
      id,
      name,
      description,
      instructions,
      defaultBpm,
      targetBpm,
      defaultFocusDurationUs,
      defaultTuningLabel,
      difficulty,
      videoUrl,
      videoLabel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.progressionStartBpm == this.progressionStartBpm &&
          other.progressionTargetBpm == this.progressionTargetBpm &&
          other.progressionIncrementBpm == this.progressionIncrementBpm &&
          other.progressionCleanAttemptsRequired ==
              this.progressionCleanAttemptsRequired &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.instructions == this.instructions &&
          other.defaultBpm == this.defaultBpm &&
          other.targetBpm == this.targetBpm &&
          other.defaultFocusDurationUs == this.defaultFocusDurationUs &&
          other.defaultTuningLabel == this.defaultTuningLabel &&
          other.difficulty == this.difficulty &&
          other.videoUrl == this.videoUrl &&
          other.videoLabel == this.videoLabel);
}

class ExercisesCompanion extends UpdateCompanion<ExerciseRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<int?> progressionStartBpm;
  final Value<int?> progressionTargetBpm;
  final Value<int?> progressionIncrementBpm;
  final Value<int?> progressionCleanAttemptsRequired;
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> instructions;
  final Value<int?> defaultBpm;
  final Value<int?> targetBpm;
  final Value<int?> defaultFocusDurationUs;
  final Value<String?> defaultTuningLabel;
  final Value<int?> difficulty;
  final Value<String?> videoUrl;
  final Value<String?> videoLabel;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.progressionStartBpm = const Value.absent(),
    this.progressionTargetBpm = const Value.absent(),
    this.progressionIncrementBpm = const Value.absent(),
    this.progressionCleanAttemptsRequired = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.instructions = const Value.absent(),
    this.defaultBpm = const Value.absent(),
    this.targetBpm = const Value.absent(),
    this.defaultFocusDurationUs = const Value.absent(),
    this.defaultTuningLabel = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.videoLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.progressionStartBpm = const Value.absent(),
    this.progressionTargetBpm = const Value.absent(),
    this.progressionIncrementBpm = const Value.absent(),
    this.progressionCleanAttemptsRequired = const Value.absent(),
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.instructions = const Value.absent(),
    this.defaultBpm = const Value.absent(),
    this.targetBpm = const Value.absent(),
    this.defaultFocusDurationUs = const Value.absent(),
    this.defaultTuningLabel = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.videoLabel = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        name = Value(name);
  static Insertable<ExerciseRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<int>? progressionStartBpm,
    Expression<int>? progressionTargetBpm,
    Expression<int>? progressionIncrementBpm,
    Expression<int>? progressionCleanAttemptsRequired,
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? instructions,
    Expression<int>? defaultBpm,
    Expression<int>? targetBpm,
    Expression<int>? defaultFocusDurationUs,
    Expression<String>? defaultTuningLabel,
    Expression<int>? difficulty,
    Expression<String>? videoUrl,
    Expression<String>? videoLabel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (progressionStartBpm != null)
        'progression_start_bpm': progressionStartBpm,
      if (progressionTargetBpm != null)
        'progression_target_bpm': progressionTargetBpm,
      if (progressionIncrementBpm != null)
        'progression_increment_bpm': progressionIncrementBpm,
      if (progressionCleanAttemptsRequired != null)
        'progression_clean_attempts_required': progressionCleanAttemptsRequired,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (instructions != null) 'instructions': instructions,
      if (defaultBpm != null) 'default_bpm': defaultBpm,
      if (targetBpm != null) 'target_bpm': targetBpm,
      if (defaultFocusDurationUs != null)
        'default_focus_duration_us': defaultFocusDurationUs,
      if (defaultTuningLabel != null)
        'default_tuning_label': defaultTuningLabel,
      if (difficulty != null) 'difficulty': difficulty,
      if (videoUrl != null) 'video_url': videoUrl,
      if (videoLabel != null) 'video_label': videoLabel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<int?>? progressionStartBpm,
      Value<int?>? progressionTargetBpm,
      Value<int?>? progressionIncrementBpm,
      Value<int?>? progressionCleanAttemptsRequired,
      Value<String>? id,
      Value<String>? name,
      Value<String?>? description,
      Value<String?>? instructions,
      Value<int?>? defaultBpm,
      Value<int?>? targetBpm,
      Value<int?>? defaultFocusDurationUs,
      Value<String?>? defaultTuningLabel,
      Value<int?>? difficulty,
      Value<String?>? videoUrl,
      Value<String?>? videoLabel,
      Value<int>? rowid}) {
    return ExercisesCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      progressionStartBpm: progressionStartBpm ?? this.progressionStartBpm,
      progressionTargetBpm: progressionTargetBpm ?? this.progressionTargetBpm,
      progressionIncrementBpm:
          progressionIncrementBpm ?? this.progressionIncrementBpm,
      progressionCleanAttemptsRequired: progressionCleanAttemptsRequired ??
          this.progressionCleanAttemptsRequired,
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      defaultBpm: defaultBpm ?? this.defaultBpm,
      targetBpm: targetBpm ?? this.targetBpm,
      defaultFocusDurationUs:
          defaultFocusDurationUs ?? this.defaultFocusDurationUs,
      defaultTuningLabel: defaultTuningLabel ?? this.defaultTuningLabel,
      difficulty: difficulty ?? this.difficulty,
      videoUrl: videoUrl ?? this.videoUrl,
      videoLabel: videoLabel ?? this.videoLabel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (progressionStartBpm.present) {
      map['progression_start_bpm'] = Variable<int>(progressionStartBpm.value);
    }
    if (progressionTargetBpm.present) {
      map['progression_target_bpm'] = Variable<int>(progressionTargetBpm.value);
    }
    if (progressionIncrementBpm.present) {
      map['progression_increment_bpm'] =
          Variable<int>(progressionIncrementBpm.value);
    }
    if (progressionCleanAttemptsRequired.present) {
      map['progression_clean_attempts_required'] =
          Variable<int>(progressionCleanAttemptsRequired.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (defaultBpm.present) {
      map['default_bpm'] = Variable<int>(defaultBpm.value);
    }
    if (targetBpm.present) {
      map['target_bpm'] = Variable<int>(targetBpm.value);
    }
    if (defaultFocusDurationUs.present) {
      map['default_focus_duration_us'] =
          Variable<int>(defaultFocusDurationUs.value);
    }
    if (defaultTuningLabel.present) {
      map['default_tuning_label'] = Variable<String>(defaultTuningLabel.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (videoLabel.present) {
      map['video_label'] = Variable<String>(videoLabel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('progressionStartBpm: $progressionStartBpm, ')
          ..write('progressionTargetBpm: $progressionTargetBpm, ')
          ..write('progressionIncrementBpm: $progressionIncrementBpm, ')
          ..write(
              'progressionCleanAttemptsRequired: $progressionCleanAttemptsRequired, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('instructions: $instructions, ')
          ..write('defaultBpm: $defaultBpm, ')
          ..write('targetBpm: $targetBpm, ')
          ..write('defaultFocusDurationUs: $defaultFocusDurationUs, ')
          ..write('defaultTuningLabel: $defaultTuningLabel, ')
          ..write('difficulty: $difficulty, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('videoLabel: $videoLabel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseTagsTable extends ExerciseTags
    with TableInfo<$ExerciseTagsTable, ExerciseTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
      'exercise_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES exercises (id) ON DELETE CASCADE'));
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<String> tagId = GeneratedColumn<String>(
      'tag_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES practice_tags (id) ON DELETE CASCADE'));
  @override
  List<GeneratedColumn> get $columns => [exerciseId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_tags';
  @override
  VerificationContext validateIntegrity(Insertable<ExerciseTagRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
          _tagIdMeta, tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta));
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {exerciseId, tagId};
  @override
  ExerciseTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseTagRow(
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_id'])!,
      tagId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag_id'])!,
    );
  }

  @override
  $ExerciseTagsTable createAlias(String alias) {
    return $ExerciseTagsTable(attachedDatabase, alias);
  }
}

class ExerciseTagRow extends DataClass implements Insertable<ExerciseTagRow> {
  final String exerciseId;
  final String tagId;
  const ExerciseTagRow({required this.exerciseId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exercise_id'] = Variable<String>(exerciseId);
    map['tag_id'] = Variable<String>(tagId);
    return map;
  }

  ExerciseTagsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseTagsCompanion(
      exerciseId: Value(exerciseId),
      tagId: Value(tagId),
    );
  }

  factory ExerciseTagRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseTagRow(
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      tagId: serializer.fromJson<String>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exerciseId': serializer.toJson<String>(exerciseId),
      'tagId': serializer.toJson<String>(tagId),
    };
  }

  ExerciseTagRow copyWith({String? exerciseId, String? tagId}) =>
      ExerciseTagRow(
        exerciseId: exerciseId ?? this.exerciseId,
        tagId: tagId ?? this.tagId,
      );
  ExerciseTagRow copyWithCompanion(ExerciseTagsCompanion data) {
    return ExerciseTagRow(
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseTagRow(')
          ..write('exerciseId: $exerciseId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(exerciseId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseTagRow &&
          other.exerciseId == this.exerciseId &&
          other.tagId == this.tagId);
}

class ExerciseTagsCompanion extends UpdateCompanion<ExerciseTagRow> {
  final Value<String> exerciseId;
  final Value<String> tagId;
  final Value<int> rowid;
  const ExerciseTagsCompanion({
    this.exerciseId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseTagsCompanion.insert({
    required String exerciseId,
    required String tagId,
    this.rowid = const Value.absent(),
  })  : exerciseId = Value(exerciseId),
        tagId = Value(tagId);
  static Insertable<ExerciseTagRow> custom({
    Expression<String>? exerciseId,
    Expression<String>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseTagsCompanion copyWith(
      {Value<String>? exerciseId, Value<String>? tagId, Value<int>? rowid}) {
    return ExerciseTagsCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<String>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseTagsCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseTopicsTable extends ExerciseTopics
    with TableInfo<$ExerciseTopicsTable, ExerciseTopicRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseTopicsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
      'exercise_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES exercises (id) ON DELETE CASCADE'));
  static const VerificationMeta _topicIdMeta =
      const VerificationMeta('topicId');
  @override
  late final GeneratedColumn<String> topicId = GeneratedColumn<String>(
      'topic_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [exerciseId, topicId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_topics';
  @override
  VerificationContext validateIntegrity(Insertable<ExerciseTopicRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('topic_id')) {
      context.handle(_topicIdMeta,
          topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta));
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {exerciseId, topicId};
  @override
  ExerciseTopicRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseTopicRow(
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_id'])!,
      topicId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}topic_id'])!,
    );
  }

  @override
  $ExerciseTopicsTable createAlias(String alias) {
    return $ExerciseTopicsTable(attachedDatabase, alias);
  }
}

class ExerciseTopicRow extends DataClass
    implements Insertable<ExerciseTopicRow> {
  final String exerciseId;
  final String topicId;
  const ExerciseTopicRow({required this.exerciseId, required this.topicId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['exercise_id'] = Variable<String>(exerciseId);
    map['topic_id'] = Variable<String>(topicId);
    return map;
  }

  ExerciseTopicsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseTopicsCompanion(
      exerciseId: Value(exerciseId),
      topicId: Value(topicId),
    );
  }

  factory ExerciseTopicRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseTopicRow(
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      topicId: serializer.fromJson<String>(json['topicId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'exerciseId': serializer.toJson<String>(exerciseId),
      'topicId': serializer.toJson<String>(topicId),
    };
  }

  ExerciseTopicRow copyWith({String? exerciseId, String? topicId}) =>
      ExerciseTopicRow(
        exerciseId: exerciseId ?? this.exerciseId,
        topicId: topicId ?? this.topicId,
      );
  ExerciseTopicRow copyWithCompanion(ExerciseTopicsCompanion data) {
    return ExerciseTopicRow(
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseTopicRow(')
          ..write('exerciseId: $exerciseId, ')
          ..write('topicId: $topicId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(exerciseId, topicId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseTopicRow &&
          other.exerciseId == this.exerciseId &&
          other.topicId == this.topicId);
}

class ExerciseTopicsCompanion extends UpdateCompanion<ExerciseTopicRow> {
  final Value<String> exerciseId;
  final Value<String> topicId;
  final Value<int> rowid;
  const ExerciseTopicsCompanion({
    this.exerciseId = const Value.absent(),
    this.topicId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseTopicsCompanion.insert({
    required String exerciseId,
    required String topicId,
    this.rowid = const Value.absent(),
  })  : exerciseId = Value(exerciseId),
        topicId = Value(topicId);
  static Insertable<ExerciseTopicRow> custom({
    Expression<String>? exerciseId,
    Expression<String>? topicId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (topicId != null) 'topic_id': topicId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseTopicsCompanion copyWith(
      {Value<String>? exerciseId, Value<String>? topicId, Value<int>? rowid}) {
    return ExerciseTopicsCompanion(
      exerciseId: exerciseId ?? this.exerciseId,
      topicId: topicId ?? this.topicId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<String>(topicId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseTopicsCompanion(')
          ..write('exerciseId: $exerciseId, ')
          ..write('topicId: $topicId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionTemplatesTable extends SessionTemplates
    with TableInfo<$SessionTemplatesTable, SessionTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        id,
        name,
        description
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_templates';
  @override
  VerificationContext validateIntegrity(Insertable<SessionTemplateRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionTemplateRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
    );
  }

  @override
  $SessionTemplatesTable createAlias(String alias) {
    return $SessionTemplatesTable(attachedDatabase, alias);
  }
}

class SessionTemplateRow extends DataClass
    implements Insertable<SessionTemplateRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final String id;
  final String name;
  final String? description;
  const SessionTemplateRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      required this.id,
      required this.name,
      this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  SessionTemplatesCompanion toCompanion(bool nullToAbsent) {
    return SessionTemplatesCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory SessionTemplateRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionTemplateRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
    };
  }

  SessionTemplateRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          String? id,
          String? name,
          Value<String?> description = const Value.absent()}) =>
      SessionTemplateRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        id: id ?? this.id,
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
      );
  SessionTemplateRow copyWithCompanion(SessionTemplatesCompanion data) {
    return SessionTemplateRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionTemplateRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(createdAtUtc, updatedAtUtc, deletedAtUtc,
      revision, id, name, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionTemplateRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description);
}

class SessionTemplatesCompanion extends UpdateCompanion<SessionTemplateRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> rowid;
  const SessionTemplatesCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionTemplatesCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        name = Value(name);
  static Insertable<SessionTemplateRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionTemplatesCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<String>? id,
      Value<String>? name,
      Value<String?>? description,
      Value<int>? rowid}) {
    return SessionTemplatesCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionTemplatesCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SectionTemplatesTable extends SectionTemplates
    with TableInfo<$SectionTemplatesTable, SectionTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SectionTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sessionTemplateIdMeta =
      const VerificationMeta('sessionTemplateId');
  @override
  late final GeneratedColumn<String> sessionTemplateId =
      GeneratedColumn<String>('session_template_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _plannedDurationUsMeta =
      const VerificationMeta('plannedDurationUs');
  @override
  late final GeneratedColumn<int> plannedDurationUs = GeneratedColumn<int>(
      'planned_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
      'position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _catalogCategoryIdMeta =
      const VerificationMeta('catalogCategoryId');
  @override
  late final GeneratedColumn<String> catalogCategoryId =
      GeneratedColumn<String>('catalog_category_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _catalogTopicIdMeta =
      const VerificationMeta('catalogTopicId');
  @override
  late final GeneratedColumn<String> catalogTopicId = GeneratedColumn<String>(
      'catalog_topic_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        id,
        sessionTemplateId,
        name,
        plannedDurationUs,
        position,
        description,
        notes,
        catalogCategoryId,
        catalogTopicId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'section_templates';
  @override
  VerificationContext validateIntegrity(Insertable<SectionTemplateRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_template_id')) {
      context.handle(
          _sessionTemplateIdMeta,
          sessionTemplateId.isAcceptableOrUnknown(
              data['session_template_id']!, _sessionTemplateIdMeta));
    } else if (isInserting) {
      context.missing(_sessionTemplateIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('planned_duration_us')) {
      context.handle(
          _plannedDurationUsMeta,
          plannedDurationUs.isAcceptableOrUnknown(
              data['planned_duration_us']!, _plannedDurationUsMeta));
    } else if (isInserting) {
      context.missing(_plannedDurationUsMeta);
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('catalog_category_id')) {
      context.handle(
          _catalogCategoryIdMeta,
          catalogCategoryId.isAcceptableOrUnknown(
              data['catalog_category_id']!, _catalogCategoryIdMeta));
    }
    if (data.containsKey('catalog_topic_id')) {
      context.handle(
          _catalogTopicIdMeta,
          catalogTopicId.isAcceptableOrUnknown(
              data['catalog_topic_id']!, _catalogTopicIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SectionTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SectionTemplateRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sessionTemplateId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}session_template_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      plannedDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}planned_duration_us'])!,
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}position'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      catalogCategoryId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}catalog_category_id']),
      catalogTopicId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}catalog_topic_id']),
    );
  }

  @override
  $SectionTemplatesTable createAlias(String alias) {
    return $SectionTemplatesTable(attachedDatabase, alias);
  }
}

class SectionTemplateRow extends DataClass
    implements Insertable<SectionTemplateRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final String id;
  final String sessionTemplateId;

  /// Free text. Section kinds are deliberately not an enum — a user wanting
  /// 'Sight Reading' must not need a developer or a migration.
  final String name;

  /// The only input to the section timer.
  final int plannedDurationUs;
  final int position;
  final String? description;
  final String? notes;

  /// Which catalog entry suggested this section, if any.
  ///
  /// Recommendation provenance, not behaviour: nothing in the app branches on
  /// it. Null is entirely normal — a custom-named section has no catalog
  /// association and never needs one. Added in v4.
  final String? catalogCategoryId;
  final String? catalogTopicId;
  const SectionTemplateRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      required this.id,
      required this.sessionTemplateId,
      required this.name,
      required this.plannedDurationUs,
      required this.position,
      this.description,
      this.notes,
      this.catalogCategoryId,
      this.catalogTopicId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    map['id'] = Variable<String>(id);
    map['session_template_id'] = Variable<String>(sessionTemplateId);
    map['name'] = Variable<String>(name);
    map['planned_duration_us'] = Variable<int>(plannedDurationUs);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || catalogCategoryId != null) {
      map['catalog_category_id'] = Variable<String>(catalogCategoryId);
    }
    if (!nullToAbsent || catalogTopicId != null) {
      map['catalog_topic_id'] = Variable<String>(catalogTopicId);
    }
    return map;
  }

  SectionTemplatesCompanion toCompanion(bool nullToAbsent) {
    return SectionTemplatesCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      id: Value(id),
      sessionTemplateId: Value(sessionTemplateId),
      name: Value(name),
      plannedDurationUs: Value(plannedDurationUs),
      position: Value(position),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      catalogCategoryId: catalogCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogCategoryId),
      catalogTopicId: catalogTopicId == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogTopicId),
    );
  }

  factory SectionTemplateRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SectionTemplateRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      id: serializer.fromJson<String>(json['id']),
      sessionTemplateId: serializer.fromJson<String>(json['sessionTemplateId']),
      name: serializer.fromJson<String>(json['name']),
      plannedDurationUs: serializer.fromJson<int>(json['plannedDurationUs']),
      position: serializer.fromJson<int>(json['position']),
      description: serializer.fromJson<String?>(json['description']),
      notes: serializer.fromJson<String?>(json['notes']),
      catalogCategoryId:
          serializer.fromJson<String?>(json['catalogCategoryId']),
      catalogTopicId: serializer.fromJson<String?>(json['catalogTopicId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'id': serializer.toJson<String>(id),
      'sessionTemplateId': serializer.toJson<String>(sessionTemplateId),
      'name': serializer.toJson<String>(name),
      'plannedDurationUs': serializer.toJson<int>(plannedDurationUs),
      'position': serializer.toJson<int>(position),
      'description': serializer.toJson<String?>(description),
      'notes': serializer.toJson<String?>(notes),
      'catalogCategoryId': serializer.toJson<String?>(catalogCategoryId),
      'catalogTopicId': serializer.toJson<String?>(catalogTopicId),
    };
  }

  SectionTemplateRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          String? id,
          String? sessionTemplateId,
          String? name,
          int? plannedDurationUs,
          int? position,
          Value<String?> description = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> catalogCategoryId = const Value.absent(),
          Value<String?> catalogTopicId = const Value.absent()}) =>
      SectionTemplateRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        id: id ?? this.id,
        sessionTemplateId: sessionTemplateId ?? this.sessionTemplateId,
        name: name ?? this.name,
        plannedDurationUs: plannedDurationUs ?? this.plannedDurationUs,
        position: position ?? this.position,
        description: description.present ? description.value : this.description,
        notes: notes.present ? notes.value : this.notes,
        catalogCategoryId: catalogCategoryId.present
            ? catalogCategoryId.value
            : this.catalogCategoryId,
        catalogTopicId:
            catalogTopicId.present ? catalogTopicId.value : this.catalogTopicId,
      );
  SectionTemplateRow copyWithCompanion(SectionTemplatesCompanion data) {
    return SectionTemplateRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      id: data.id.present ? data.id.value : this.id,
      sessionTemplateId: data.sessionTemplateId.present
          ? data.sessionTemplateId.value
          : this.sessionTemplateId,
      name: data.name.present ? data.name.value : this.name,
      plannedDurationUs: data.plannedDurationUs.present
          ? data.plannedDurationUs.value
          : this.plannedDurationUs,
      position: data.position.present ? data.position.value : this.position,
      description:
          data.description.present ? data.description.value : this.description,
      notes: data.notes.present ? data.notes.value : this.notes,
      catalogCategoryId: data.catalogCategoryId.present
          ? data.catalogCategoryId.value
          : this.catalogCategoryId,
      catalogTopicId: data.catalogTopicId.present
          ? data.catalogTopicId.value
          : this.catalogTopicId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SectionTemplateRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('sessionTemplateId: $sessionTemplateId, ')
          ..write('name: $name, ')
          ..write('plannedDurationUs: $plannedDurationUs, ')
          ..write('position: $position, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('catalogCategoryId: $catalogCategoryId, ')
          ..write('catalogTopicId: $catalogTopicId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      createdAtUtc,
      updatedAtUtc,
      deletedAtUtc,
      revision,
      id,
      sessionTemplateId,
      name,
      plannedDurationUs,
      position,
      description,
      notes,
      catalogCategoryId,
      catalogTopicId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SectionTemplateRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.id == this.id &&
          other.sessionTemplateId == this.sessionTemplateId &&
          other.name == this.name &&
          other.plannedDurationUs == this.plannedDurationUs &&
          other.position == this.position &&
          other.description == this.description &&
          other.notes == this.notes &&
          other.catalogCategoryId == this.catalogCategoryId &&
          other.catalogTopicId == this.catalogTopicId);
}

class SectionTemplatesCompanion extends UpdateCompanion<SectionTemplateRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<String> id;
  final Value<String> sessionTemplateId;
  final Value<String> name;
  final Value<int> plannedDurationUs;
  final Value<int> position;
  final Value<String?> description;
  final Value<String?> notes;
  final Value<String?> catalogCategoryId;
  final Value<String?> catalogTopicId;
  final Value<int> rowid;
  const SectionTemplatesCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.id = const Value.absent(),
    this.sessionTemplateId = const Value.absent(),
    this.name = const Value.absent(),
    this.plannedDurationUs = const Value.absent(),
    this.position = const Value.absent(),
    this.description = const Value.absent(),
    this.notes = const Value.absent(),
    this.catalogCategoryId = const Value.absent(),
    this.catalogTopicId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SectionTemplatesCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    required String id,
    required String sessionTemplateId,
    required String name,
    required int plannedDurationUs,
    required int position,
    this.description = const Value.absent(),
    this.notes = const Value.absent(),
    this.catalogCategoryId = const Value.absent(),
    this.catalogTopicId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        sessionTemplateId = Value(sessionTemplateId),
        name = Value(name),
        plannedDurationUs = Value(plannedDurationUs),
        position = Value(position);
  static Insertable<SectionTemplateRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<String>? id,
    Expression<String>? sessionTemplateId,
    Expression<String>? name,
    Expression<int>? plannedDurationUs,
    Expression<int>? position,
    Expression<String>? description,
    Expression<String>? notes,
    Expression<String>? catalogCategoryId,
    Expression<String>? catalogTopicId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (id != null) 'id': id,
      if (sessionTemplateId != null) 'session_template_id': sessionTemplateId,
      if (name != null) 'name': name,
      if (plannedDurationUs != null) 'planned_duration_us': plannedDurationUs,
      if (position != null) 'position': position,
      if (description != null) 'description': description,
      if (notes != null) 'notes': notes,
      if (catalogCategoryId != null) 'catalog_category_id': catalogCategoryId,
      if (catalogTopicId != null) 'catalog_topic_id': catalogTopicId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SectionTemplatesCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<String>? id,
      Value<String>? sessionTemplateId,
      Value<String>? name,
      Value<int>? plannedDurationUs,
      Value<int>? position,
      Value<String?>? description,
      Value<String?>? notes,
      Value<String?>? catalogCategoryId,
      Value<String?>? catalogTopicId,
      Value<int>? rowid}) {
    return SectionTemplatesCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      id: id ?? this.id,
      sessionTemplateId: sessionTemplateId ?? this.sessionTemplateId,
      name: name ?? this.name,
      plannedDurationUs: plannedDurationUs ?? this.plannedDurationUs,
      position: position ?? this.position,
      description: description ?? this.description,
      notes: notes ?? this.notes,
      catalogCategoryId: catalogCategoryId ?? this.catalogCategoryId,
      catalogTopicId: catalogTopicId ?? this.catalogTopicId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionTemplateId.present) {
      map['session_template_id'] = Variable<String>(sessionTemplateId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (plannedDurationUs.present) {
      map['planned_duration_us'] = Variable<int>(plannedDurationUs.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (catalogCategoryId.present) {
      map['catalog_category_id'] = Variable<String>(catalogCategoryId.value);
    }
    if (catalogTopicId.present) {
      map['catalog_topic_id'] = Variable<String>(catalogTopicId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SectionTemplatesCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('sessionTemplateId: $sessionTemplateId, ')
          ..write('name: $name, ')
          ..write('plannedDurationUs: $plannedDurationUs, ')
          ..write('position: $position, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('catalogCategoryId: $catalogCategoryId, ')
          ..write('catalogTopicId: $catalogTopicId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseSlotsTable extends ExerciseSlots
    with TableInfo<$ExerciseSlotsTable, ExerciseSlotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseSlotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _progressionStartBpmMeta =
      const VerificationMeta('progressionStartBpm');
  @override
  late final GeneratedColumn<int> progressionStartBpm = GeneratedColumn<int>(
      'progression_start_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _progressionTargetBpmMeta =
      const VerificationMeta('progressionTargetBpm');
  @override
  late final GeneratedColumn<int> progressionTargetBpm = GeneratedColumn<int>(
      'progression_target_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _progressionIncrementBpmMeta =
      const VerificationMeta('progressionIncrementBpm');
  @override
  late final GeneratedColumn<int> progressionIncrementBpm =
      GeneratedColumn<int>('progression_increment_bpm', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _progressionCleanAttemptsRequiredMeta =
      const VerificationMeta('progressionCleanAttemptsRequired');
  @override
  late final GeneratedColumn<int> progressionCleanAttemptsRequired =
      GeneratedColumn<int>(
          'progression_clean_attempts_required', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionTemplateIdMeta =
      const VerificationMeta('sectionTemplateId');
  @override
  late final GeneratedColumn<String> sectionTemplateId =
      GeneratedColumn<String>('section_template_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
      'exercise_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
      'position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _bpmOverrideMeta =
      const VerificationMeta('bpmOverride');
  @override
  late final GeneratedColumn<int> bpmOverride = GeneratedColumn<int>(
      'bpm_override', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _targetBpmOverrideMeta =
      const VerificationMeta('targetBpmOverride');
  @override
  late final GeneratedColumn<int> targetBpmOverride = GeneratedColumn<int>(
      'target_bpm_override', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _focusTargetDurationUsMeta =
      const VerificationMeta('focusTargetDurationUs');
  @override
  late final GeneratedColumn<int> focusTargetDurationUs = GeneratedColumn<int>(
      'focus_target_duration_us', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _tuningOverrideMeta =
      const VerificationMeta('tuningOverride');
  @override
  late final GeneratedColumn<String> tuningOverride = GeneratedColumn<String>(
      'tuning_override', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        progressionStartBpm,
        progressionTargetBpm,
        progressionIncrementBpm,
        progressionCleanAttemptsRequired,
        id,
        sectionTemplateId,
        exerciseId,
        position,
        bpmOverride,
        targetBpmOverride,
        focusTargetDurationUs,
        tuningOverride
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_slots';
  @override
  VerificationContext validateIntegrity(Insertable<ExerciseSlotRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('progression_start_bpm')) {
      context.handle(
          _progressionStartBpmMeta,
          progressionStartBpm.isAcceptableOrUnknown(
              data['progression_start_bpm']!, _progressionStartBpmMeta));
    }
    if (data.containsKey('progression_target_bpm')) {
      context.handle(
          _progressionTargetBpmMeta,
          progressionTargetBpm.isAcceptableOrUnknown(
              data['progression_target_bpm']!, _progressionTargetBpmMeta));
    }
    if (data.containsKey('progression_increment_bpm')) {
      context.handle(
          _progressionIncrementBpmMeta,
          progressionIncrementBpm.isAcceptableOrUnknown(
              data['progression_increment_bpm']!,
              _progressionIncrementBpmMeta));
    }
    if (data.containsKey('progression_clean_attempts_required')) {
      context.handle(
          _progressionCleanAttemptsRequiredMeta,
          progressionCleanAttemptsRequired.isAcceptableOrUnknown(
              data['progression_clean_attempts_required']!,
              _progressionCleanAttemptsRequiredMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('section_template_id')) {
      context.handle(
          _sectionTemplateIdMeta,
          sectionTemplateId.isAcceptableOrUnknown(
              data['section_template_id']!, _sectionTemplateIdMeta));
    } else if (isInserting) {
      context.missing(_sectionTemplateIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('bpm_override')) {
      context.handle(
          _bpmOverrideMeta,
          bpmOverride.isAcceptableOrUnknown(
              data['bpm_override']!, _bpmOverrideMeta));
    }
    if (data.containsKey('target_bpm_override')) {
      context.handle(
          _targetBpmOverrideMeta,
          targetBpmOverride.isAcceptableOrUnknown(
              data['target_bpm_override']!, _targetBpmOverrideMeta));
    }
    if (data.containsKey('focus_target_duration_us')) {
      context.handle(
          _focusTargetDurationUsMeta,
          focusTargetDurationUs.isAcceptableOrUnknown(
              data['focus_target_duration_us']!, _focusTargetDurationUsMeta));
    }
    if (data.containsKey('tuning_override')) {
      context.handle(
          _tuningOverrideMeta,
          tuningOverride.isAcceptableOrUnknown(
              data['tuning_override']!, _tuningOverrideMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseSlotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseSlotRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      progressionStartBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}progression_start_bpm']),
      progressionTargetBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}progression_target_bpm']),
      progressionIncrementBpm: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}progression_increment_bpm']),
      progressionCleanAttemptsRequired: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}progression_clean_attempts_required']),
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sectionTemplateId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}section_template_id'])!,
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_id'])!,
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}position'])!,
      bpmOverride: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bpm_override']),
      targetBpmOverride: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}target_bpm_override']),
      focusTargetDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}focus_target_duration_us']),
      tuningOverride: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tuning_override']),
    );
  }

  @override
  $ExerciseSlotsTable createAlias(String alias) {
    return $ExerciseSlotsTable(attachedDatabase, alias);
  }
}

class ExerciseSlotRow extends DataClass implements Insertable<ExerciseSlotRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final int? progressionStartBpm;
  final int? progressionTargetBpm;
  final int? progressionIncrementBpm;
  final int? progressionCleanAttemptsRequired;
  final String id;
  final String sectionTemplateId;
  final String exerciseId;
  final int position;
  final int? bpmOverride;
  final int? targetBpmOverride;
  final int? focusTargetDurationUs;
  final String? tuningOverride;
  const ExerciseSlotRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      this.progressionStartBpm,
      this.progressionTargetBpm,
      this.progressionIncrementBpm,
      this.progressionCleanAttemptsRequired,
      required this.id,
      required this.sectionTemplateId,
      required this.exerciseId,
      required this.position,
      this.bpmOverride,
      this.targetBpmOverride,
      this.focusTargetDurationUs,
      this.tuningOverride});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || progressionStartBpm != null) {
      map['progression_start_bpm'] = Variable<int>(progressionStartBpm);
    }
    if (!nullToAbsent || progressionTargetBpm != null) {
      map['progression_target_bpm'] = Variable<int>(progressionTargetBpm);
    }
    if (!nullToAbsent || progressionIncrementBpm != null) {
      map['progression_increment_bpm'] = Variable<int>(progressionIncrementBpm);
    }
    if (!nullToAbsent || progressionCleanAttemptsRequired != null) {
      map['progression_clean_attempts_required'] =
          Variable<int>(progressionCleanAttemptsRequired);
    }
    map['id'] = Variable<String>(id);
    map['section_template_id'] = Variable<String>(sectionTemplateId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || bpmOverride != null) {
      map['bpm_override'] = Variable<int>(bpmOverride);
    }
    if (!nullToAbsent || targetBpmOverride != null) {
      map['target_bpm_override'] = Variable<int>(targetBpmOverride);
    }
    if (!nullToAbsent || focusTargetDurationUs != null) {
      map['focus_target_duration_us'] = Variable<int>(focusTargetDurationUs);
    }
    if (!nullToAbsent || tuningOverride != null) {
      map['tuning_override'] = Variable<String>(tuningOverride);
    }
    return map;
  }

  ExerciseSlotsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseSlotsCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      progressionStartBpm: progressionStartBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(progressionStartBpm),
      progressionTargetBpm: progressionTargetBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(progressionTargetBpm),
      progressionIncrementBpm: progressionIncrementBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(progressionIncrementBpm),
      progressionCleanAttemptsRequired:
          progressionCleanAttemptsRequired == null && nullToAbsent
              ? const Value.absent()
              : Value(progressionCleanAttemptsRequired),
      id: Value(id),
      sectionTemplateId: Value(sectionTemplateId),
      exerciseId: Value(exerciseId),
      position: Value(position),
      bpmOverride: bpmOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(bpmOverride),
      targetBpmOverride: targetBpmOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(targetBpmOverride),
      focusTargetDurationUs: focusTargetDurationUs == null && nullToAbsent
          ? const Value.absent()
          : Value(focusTargetDurationUs),
      tuningOverride: tuningOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(tuningOverride),
    );
  }

  factory ExerciseSlotRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseSlotRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      progressionStartBpm:
          serializer.fromJson<int?>(json['progressionStartBpm']),
      progressionTargetBpm:
          serializer.fromJson<int?>(json['progressionTargetBpm']),
      progressionIncrementBpm:
          serializer.fromJson<int?>(json['progressionIncrementBpm']),
      progressionCleanAttemptsRequired:
          serializer.fromJson<int?>(json['progressionCleanAttemptsRequired']),
      id: serializer.fromJson<String>(json['id']),
      sectionTemplateId: serializer.fromJson<String>(json['sectionTemplateId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      position: serializer.fromJson<int>(json['position']),
      bpmOverride: serializer.fromJson<int?>(json['bpmOverride']),
      targetBpmOverride: serializer.fromJson<int?>(json['targetBpmOverride']),
      focusTargetDurationUs:
          serializer.fromJson<int?>(json['focusTargetDurationUs']),
      tuningOverride: serializer.fromJson<String?>(json['tuningOverride']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'progressionStartBpm': serializer.toJson<int?>(progressionStartBpm),
      'progressionTargetBpm': serializer.toJson<int?>(progressionTargetBpm),
      'progressionIncrementBpm':
          serializer.toJson<int?>(progressionIncrementBpm),
      'progressionCleanAttemptsRequired':
          serializer.toJson<int?>(progressionCleanAttemptsRequired),
      'id': serializer.toJson<String>(id),
      'sectionTemplateId': serializer.toJson<String>(sectionTemplateId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'position': serializer.toJson<int>(position),
      'bpmOverride': serializer.toJson<int?>(bpmOverride),
      'targetBpmOverride': serializer.toJson<int?>(targetBpmOverride),
      'focusTargetDurationUs': serializer.toJson<int?>(focusTargetDurationUs),
      'tuningOverride': serializer.toJson<String?>(tuningOverride),
    };
  }

  ExerciseSlotRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          Value<int?> progressionStartBpm = const Value.absent(),
          Value<int?> progressionTargetBpm = const Value.absent(),
          Value<int?> progressionIncrementBpm = const Value.absent(),
          Value<int?> progressionCleanAttemptsRequired = const Value.absent(),
          String? id,
          String? sectionTemplateId,
          String? exerciseId,
          int? position,
          Value<int?> bpmOverride = const Value.absent(),
          Value<int?> targetBpmOverride = const Value.absent(),
          Value<int?> focusTargetDurationUs = const Value.absent(),
          Value<String?> tuningOverride = const Value.absent()}) =>
      ExerciseSlotRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        progressionStartBpm: progressionStartBpm.present
            ? progressionStartBpm.value
            : this.progressionStartBpm,
        progressionTargetBpm: progressionTargetBpm.present
            ? progressionTargetBpm.value
            : this.progressionTargetBpm,
        progressionIncrementBpm: progressionIncrementBpm.present
            ? progressionIncrementBpm.value
            : this.progressionIncrementBpm,
        progressionCleanAttemptsRequired:
            progressionCleanAttemptsRequired.present
                ? progressionCleanAttemptsRequired.value
                : this.progressionCleanAttemptsRequired,
        id: id ?? this.id,
        sectionTemplateId: sectionTemplateId ?? this.sectionTemplateId,
        exerciseId: exerciseId ?? this.exerciseId,
        position: position ?? this.position,
        bpmOverride: bpmOverride.present ? bpmOverride.value : this.bpmOverride,
        targetBpmOverride: targetBpmOverride.present
            ? targetBpmOverride.value
            : this.targetBpmOverride,
        focusTargetDurationUs: focusTargetDurationUs.present
            ? focusTargetDurationUs.value
            : this.focusTargetDurationUs,
        tuningOverride:
            tuningOverride.present ? tuningOverride.value : this.tuningOverride,
      );
  ExerciseSlotRow copyWithCompanion(ExerciseSlotsCompanion data) {
    return ExerciseSlotRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      progressionStartBpm: data.progressionStartBpm.present
          ? data.progressionStartBpm.value
          : this.progressionStartBpm,
      progressionTargetBpm: data.progressionTargetBpm.present
          ? data.progressionTargetBpm.value
          : this.progressionTargetBpm,
      progressionIncrementBpm: data.progressionIncrementBpm.present
          ? data.progressionIncrementBpm.value
          : this.progressionIncrementBpm,
      progressionCleanAttemptsRequired:
          data.progressionCleanAttemptsRequired.present
              ? data.progressionCleanAttemptsRequired.value
              : this.progressionCleanAttemptsRequired,
      id: data.id.present ? data.id.value : this.id,
      sectionTemplateId: data.sectionTemplateId.present
          ? data.sectionTemplateId.value
          : this.sectionTemplateId,
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      position: data.position.present ? data.position.value : this.position,
      bpmOverride:
          data.bpmOverride.present ? data.bpmOverride.value : this.bpmOverride,
      targetBpmOverride: data.targetBpmOverride.present
          ? data.targetBpmOverride.value
          : this.targetBpmOverride,
      focusTargetDurationUs: data.focusTargetDurationUs.present
          ? data.focusTargetDurationUs.value
          : this.focusTargetDurationUs,
      tuningOverride: data.tuningOverride.present
          ? data.tuningOverride.value
          : this.tuningOverride,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseSlotRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('progressionStartBpm: $progressionStartBpm, ')
          ..write('progressionTargetBpm: $progressionTargetBpm, ')
          ..write('progressionIncrementBpm: $progressionIncrementBpm, ')
          ..write(
              'progressionCleanAttemptsRequired: $progressionCleanAttemptsRequired, ')
          ..write('id: $id, ')
          ..write('sectionTemplateId: $sectionTemplateId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('bpmOverride: $bpmOverride, ')
          ..write('targetBpmOverride: $targetBpmOverride, ')
          ..write('focusTargetDurationUs: $focusTargetDurationUs, ')
          ..write('tuningOverride: $tuningOverride')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      createdAtUtc,
      updatedAtUtc,
      deletedAtUtc,
      revision,
      progressionStartBpm,
      progressionTargetBpm,
      progressionIncrementBpm,
      progressionCleanAttemptsRequired,
      id,
      sectionTemplateId,
      exerciseId,
      position,
      bpmOverride,
      targetBpmOverride,
      focusTargetDurationUs,
      tuningOverride);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseSlotRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.progressionStartBpm == this.progressionStartBpm &&
          other.progressionTargetBpm == this.progressionTargetBpm &&
          other.progressionIncrementBpm == this.progressionIncrementBpm &&
          other.progressionCleanAttemptsRequired ==
              this.progressionCleanAttemptsRequired &&
          other.id == this.id &&
          other.sectionTemplateId == this.sectionTemplateId &&
          other.exerciseId == this.exerciseId &&
          other.position == this.position &&
          other.bpmOverride == this.bpmOverride &&
          other.targetBpmOverride == this.targetBpmOverride &&
          other.focusTargetDurationUs == this.focusTargetDurationUs &&
          other.tuningOverride == this.tuningOverride);
}

class ExerciseSlotsCompanion extends UpdateCompanion<ExerciseSlotRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<int?> progressionStartBpm;
  final Value<int?> progressionTargetBpm;
  final Value<int?> progressionIncrementBpm;
  final Value<int?> progressionCleanAttemptsRequired;
  final Value<String> id;
  final Value<String> sectionTemplateId;
  final Value<String> exerciseId;
  final Value<int> position;
  final Value<int?> bpmOverride;
  final Value<int?> targetBpmOverride;
  final Value<int?> focusTargetDurationUs;
  final Value<String?> tuningOverride;
  final Value<int> rowid;
  const ExerciseSlotsCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.progressionStartBpm = const Value.absent(),
    this.progressionTargetBpm = const Value.absent(),
    this.progressionIncrementBpm = const Value.absent(),
    this.progressionCleanAttemptsRequired = const Value.absent(),
    this.id = const Value.absent(),
    this.sectionTemplateId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.bpmOverride = const Value.absent(),
    this.targetBpmOverride = const Value.absent(),
    this.focusTargetDurationUs = const Value.absent(),
    this.tuningOverride = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseSlotsCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.progressionStartBpm = const Value.absent(),
    this.progressionTargetBpm = const Value.absent(),
    this.progressionIncrementBpm = const Value.absent(),
    this.progressionCleanAttemptsRequired = const Value.absent(),
    required String id,
    required String sectionTemplateId,
    required String exerciseId,
    required int position,
    this.bpmOverride = const Value.absent(),
    this.targetBpmOverride = const Value.absent(),
    this.focusTargetDurationUs = const Value.absent(),
    this.tuningOverride = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        sectionTemplateId = Value(sectionTemplateId),
        exerciseId = Value(exerciseId),
        position = Value(position);
  static Insertable<ExerciseSlotRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<int>? progressionStartBpm,
    Expression<int>? progressionTargetBpm,
    Expression<int>? progressionIncrementBpm,
    Expression<int>? progressionCleanAttemptsRequired,
    Expression<String>? id,
    Expression<String>? sectionTemplateId,
    Expression<String>? exerciseId,
    Expression<int>? position,
    Expression<int>? bpmOverride,
    Expression<int>? targetBpmOverride,
    Expression<int>? focusTargetDurationUs,
    Expression<String>? tuningOverride,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (progressionStartBpm != null)
        'progression_start_bpm': progressionStartBpm,
      if (progressionTargetBpm != null)
        'progression_target_bpm': progressionTargetBpm,
      if (progressionIncrementBpm != null)
        'progression_increment_bpm': progressionIncrementBpm,
      if (progressionCleanAttemptsRequired != null)
        'progression_clean_attempts_required': progressionCleanAttemptsRequired,
      if (id != null) 'id': id,
      if (sectionTemplateId != null) 'section_template_id': sectionTemplateId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (position != null) 'position': position,
      if (bpmOverride != null) 'bpm_override': bpmOverride,
      if (targetBpmOverride != null) 'target_bpm_override': targetBpmOverride,
      if (focusTargetDurationUs != null)
        'focus_target_duration_us': focusTargetDurationUs,
      if (tuningOverride != null) 'tuning_override': tuningOverride,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseSlotsCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<int?>? progressionStartBpm,
      Value<int?>? progressionTargetBpm,
      Value<int?>? progressionIncrementBpm,
      Value<int?>? progressionCleanAttemptsRequired,
      Value<String>? id,
      Value<String>? sectionTemplateId,
      Value<String>? exerciseId,
      Value<int>? position,
      Value<int?>? bpmOverride,
      Value<int?>? targetBpmOverride,
      Value<int?>? focusTargetDurationUs,
      Value<String?>? tuningOverride,
      Value<int>? rowid}) {
    return ExerciseSlotsCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      progressionStartBpm: progressionStartBpm ?? this.progressionStartBpm,
      progressionTargetBpm: progressionTargetBpm ?? this.progressionTargetBpm,
      progressionIncrementBpm:
          progressionIncrementBpm ?? this.progressionIncrementBpm,
      progressionCleanAttemptsRequired: progressionCleanAttemptsRequired ??
          this.progressionCleanAttemptsRequired,
      id: id ?? this.id,
      sectionTemplateId: sectionTemplateId ?? this.sectionTemplateId,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      bpmOverride: bpmOverride ?? this.bpmOverride,
      targetBpmOverride: targetBpmOverride ?? this.targetBpmOverride,
      focusTargetDurationUs:
          focusTargetDurationUs ?? this.focusTargetDurationUs,
      tuningOverride: tuningOverride ?? this.tuningOverride,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (progressionStartBpm.present) {
      map['progression_start_bpm'] = Variable<int>(progressionStartBpm.value);
    }
    if (progressionTargetBpm.present) {
      map['progression_target_bpm'] = Variable<int>(progressionTargetBpm.value);
    }
    if (progressionIncrementBpm.present) {
      map['progression_increment_bpm'] =
          Variable<int>(progressionIncrementBpm.value);
    }
    if (progressionCleanAttemptsRequired.present) {
      map['progression_clean_attempts_required'] =
          Variable<int>(progressionCleanAttemptsRequired.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sectionTemplateId.present) {
      map['section_template_id'] = Variable<String>(sectionTemplateId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (bpmOverride.present) {
      map['bpm_override'] = Variable<int>(bpmOverride.value);
    }
    if (targetBpmOverride.present) {
      map['target_bpm_override'] = Variable<int>(targetBpmOverride.value);
    }
    if (focusTargetDurationUs.present) {
      map['focus_target_duration_us'] =
          Variable<int>(focusTargetDurationUs.value);
    }
    if (tuningOverride.present) {
      map['tuning_override'] = Variable<String>(tuningOverride.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseSlotsCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('progressionStartBpm: $progressionStartBpm, ')
          ..write('progressionTargetBpm: $progressionTargetBpm, ')
          ..write('progressionIncrementBpm: $progressionIncrementBpm, ')
          ..write(
              'progressionCleanAttemptsRequired: $progressionCleanAttemptsRequired, ')
          ..write('id: $id, ')
          ..write('sectionTemplateId: $sectionTemplateId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('bpmOverride: $bpmOverride, ')
          ..write('targetBpmOverride: $targetBpmOverride, ')
          ..write('focusTargetDurationUs: $focusTargetDurationUs, ')
          ..write('tuningOverride: $tuningOverride, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionRunsTable extends SessionRuns
    with TableInfo<$SessionRunsTable, SessionRunRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _templateIdMeta =
      const VerificationMeta('templateId');
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
      'template_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _templateNameSnapshotMeta =
      const VerificationMeta('templateNameSnapshot');
  @override
  late final GeneratedColumn<String> templateNameSnapshot =
      GeneratedColumn<String>('template_name_snapshot', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startedAtUtcMeta =
      const VerificationMeta('startedAtUtc');
  @override
  late final GeneratedColumn<int> startedAtUtc = GeneratedColumn<int>(
      'started_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _endedAtUtcMeta =
      const VerificationMeta('endedAtUtc');
  @override
  late final GeneratedColumn<int> endedAtUtc = GeneratedColumn<int>(
      'ended_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _practiceLocalDateMeta =
      const VerificationMeta('practiceLocalDate');
  @override
  late final GeneratedColumn<int> practiceLocalDate = GeneratedColumn<int>(
      'practice_local_date', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _timezoneOffsetMinutesMeta =
      const VerificationMeta('timezoneOffsetMinutes');
  @override
  late final GeneratedColumn<int> timezoneOffsetMinutes = GeneratedColumn<int>(
      'timezone_offset_minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _plannedDurationUsMeta =
      const VerificationMeta('plannedDurationUs');
  @override
  late final GeneratedColumn<int> plannedDurationUs = GeneratedColumn<int>(
      'planned_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _activeDurationUsMeta =
      const VerificationMeta('activeDurationUs');
  @override
  late final GeneratedColumn<int> activeDurationUs = GeneratedColumn<int>(
      'active_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pausedDurationUsMeta =
      const VerificationMeta('pausedDurationUs');
  @override
  late final GeneratedColumn<int> pausedDurationUs = GeneratedColumn<int>(
      'paused_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _completionStatusMeta =
      const VerificationMeta('completionStatus');
  @override
  late final GeneratedColumn<String> completionStatus = GeneratedColumn<String>(
      'completion_status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        templateId,
        templateNameSnapshot,
        startedAtUtc,
        endedAtUtc,
        practiceLocalDate,
        timezoneOffsetMinutes,
        plannedDurationUs,
        activeDurationUs,
        pausedDurationUs,
        completionStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_runs';
  @override
  VerificationContext validateIntegrity(Insertable<SessionRunRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
          _templateIdMeta,
          templateId.isAcceptableOrUnknown(
              data['template_id']!, _templateIdMeta));
    }
    if (data.containsKey('template_name_snapshot')) {
      context.handle(
          _templateNameSnapshotMeta,
          templateNameSnapshot.isAcceptableOrUnknown(
              data['template_name_snapshot']!, _templateNameSnapshotMeta));
    } else if (isInserting) {
      context.missing(_templateNameSnapshotMeta);
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
          _startedAtUtcMeta,
          startedAtUtc.isAcceptableOrUnknown(
              data['started_at_utc']!, _startedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_startedAtUtcMeta);
    }
    if (data.containsKey('ended_at_utc')) {
      context.handle(
          _endedAtUtcMeta,
          endedAtUtc.isAcceptableOrUnknown(
              data['ended_at_utc']!, _endedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_endedAtUtcMeta);
    }
    if (data.containsKey('practice_local_date')) {
      context.handle(
          _practiceLocalDateMeta,
          practiceLocalDate.isAcceptableOrUnknown(
              data['practice_local_date']!, _practiceLocalDateMeta));
    } else if (isInserting) {
      context.missing(_practiceLocalDateMeta);
    }
    if (data.containsKey('timezone_offset_minutes')) {
      context.handle(
          _timezoneOffsetMinutesMeta,
          timezoneOffsetMinutes.isAcceptableOrUnknown(
              data['timezone_offset_minutes']!, _timezoneOffsetMinutesMeta));
    } else if (isInserting) {
      context.missing(_timezoneOffsetMinutesMeta);
    }
    if (data.containsKey('planned_duration_us')) {
      context.handle(
          _plannedDurationUsMeta,
          plannedDurationUs.isAcceptableOrUnknown(
              data['planned_duration_us']!, _plannedDurationUsMeta));
    } else if (isInserting) {
      context.missing(_plannedDurationUsMeta);
    }
    if (data.containsKey('active_duration_us')) {
      context.handle(
          _activeDurationUsMeta,
          activeDurationUs.isAcceptableOrUnknown(
              data['active_duration_us']!, _activeDurationUsMeta));
    } else if (isInserting) {
      context.missing(_activeDurationUsMeta);
    }
    if (data.containsKey('paused_duration_us')) {
      context.handle(
          _pausedDurationUsMeta,
          pausedDurationUs.isAcceptableOrUnknown(
              data['paused_duration_us']!, _pausedDurationUsMeta));
    } else if (isInserting) {
      context.missing(_pausedDurationUsMeta);
    }
    if (data.containsKey('completion_status')) {
      context.handle(
          _completionStatusMeta,
          completionStatus.isAcceptableOrUnknown(
              data['completion_status']!, _completionStatusMeta));
    } else if (isInserting) {
      context.missing(_completionStatusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionRunRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionRunRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      templateId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}template_id']),
      templateNameSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}template_name_snapshot'])!,
      startedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at_utc'])!,
      endedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ended_at_utc'])!,
      practiceLocalDate: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}practice_local_date'])!,
      timezoneOffsetMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}timezone_offset_minutes'])!,
      plannedDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}planned_duration_us'])!,
      activeDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}active_duration_us'])!,
      pausedDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}paused_duration_us'])!,
      completionStatus: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}completion_status'])!,
    );
  }

  @override
  $SessionRunsTable createAlias(String alias) {
    return $SessionRunsTable(attachedDatabase, alias);
  }
}

class SessionRunRow extends DataClass implements Insertable<SessionRunRow> {
  final String id;

  /// Nullable soft reference. The snapshot below keeps the row readable if the
  /// template is renamed or deleted.
  final String? templateId;
  final String templateNameSnapshot;
  final int startedAtUtc;
  final int endedAtUtc;

  /// `yyyymmdd` in the user's local terms. Indexed: 'which days did I
  /// practise' is a query, not a scan.
  final int practiceLocalDate;
  final int timezoneOffsetMinutes;
  final int plannedDurationUs;
  final int activeDurationUs;
  final int pausedDurationUs;
  final String completionStatus;
  const SessionRunRow(
      {required this.id,
      this.templateId,
      required this.templateNameSnapshot,
      required this.startedAtUtc,
      required this.endedAtUtc,
      required this.practiceLocalDate,
      required this.timezoneOffsetMinutes,
      required this.plannedDurationUs,
      required this.activeDurationUs,
      required this.pausedDurationUs,
      required this.completionStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || templateId != null) {
      map['template_id'] = Variable<String>(templateId);
    }
    map['template_name_snapshot'] = Variable<String>(templateNameSnapshot);
    map['started_at_utc'] = Variable<int>(startedAtUtc);
    map['ended_at_utc'] = Variable<int>(endedAtUtc);
    map['practice_local_date'] = Variable<int>(practiceLocalDate);
    map['timezone_offset_minutes'] = Variable<int>(timezoneOffsetMinutes);
    map['planned_duration_us'] = Variable<int>(plannedDurationUs);
    map['active_duration_us'] = Variable<int>(activeDurationUs);
    map['paused_duration_us'] = Variable<int>(pausedDurationUs);
    map['completion_status'] = Variable<String>(completionStatus);
    return map;
  }

  SessionRunsCompanion toCompanion(bool nullToAbsent) {
    return SessionRunsCompanion(
      id: Value(id),
      templateId: templateId == null && nullToAbsent
          ? const Value.absent()
          : Value(templateId),
      templateNameSnapshot: Value(templateNameSnapshot),
      startedAtUtc: Value(startedAtUtc),
      endedAtUtc: Value(endedAtUtc),
      practiceLocalDate: Value(practiceLocalDate),
      timezoneOffsetMinutes: Value(timezoneOffsetMinutes),
      plannedDurationUs: Value(plannedDurationUs),
      activeDurationUs: Value(activeDurationUs),
      pausedDurationUs: Value(pausedDurationUs),
      completionStatus: Value(completionStatus),
    );
  }

  factory SessionRunRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionRunRow(
      id: serializer.fromJson<String>(json['id']),
      templateId: serializer.fromJson<String?>(json['templateId']),
      templateNameSnapshot:
          serializer.fromJson<String>(json['templateNameSnapshot']),
      startedAtUtc: serializer.fromJson<int>(json['startedAtUtc']),
      endedAtUtc: serializer.fromJson<int>(json['endedAtUtc']),
      practiceLocalDate: serializer.fromJson<int>(json['practiceLocalDate']),
      timezoneOffsetMinutes:
          serializer.fromJson<int>(json['timezoneOffsetMinutes']),
      plannedDurationUs: serializer.fromJson<int>(json['plannedDurationUs']),
      activeDurationUs: serializer.fromJson<int>(json['activeDurationUs']),
      pausedDurationUs: serializer.fromJson<int>(json['pausedDurationUs']),
      completionStatus: serializer.fromJson<String>(json['completionStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateId': serializer.toJson<String?>(templateId),
      'templateNameSnapshot': serializer.toJson<String>(templateNameSnapshot),
      'startedAtUtc': serializer.toJson<int>(startedAtUtc),
      'endedAtUtc': serializer.toJson<int>(endedAtUtc),
      'practiceLocalDate': serializer.toJson<int>(practiceLocalDate),
      'timezoneOffsetMinutes': serializer.toJson<int>(timezoneOffsetMinutes),
      'plannedDurationUs': serializer.toJson<int>(plannedDurationUs),
      'activeDurationUs': serializer.toJson<int>(activeDurationUs),
      'pausedDurationUs': serializer.toJson<int>(pausedDurationUs),
      'completionStatus': serializer.toJson<String>(completionStatus),
    };
  }

  SessionRunRow copyWith(
          {String? id,
          Value<String?> templateId = const Value.absent(),
          String? templateNameSnapshot,
          int? startedAtUtc,
          int? endedAtUtc,
          int? practiceLocalDate,
          int? timezoneOffsetMinutes,
          int? plannedDurationUs,
          int? activeDurationUs,
          int? pausedDurationUs,
          String? completionStatus}) =>
      SessionRunRow(
        id: id ?? this.id,
        templateId: templateId.present ? templateId.value : this.templateId,
        templateNameSnapshot: templateNameSnapshot ?? this.templateNameSnapshot,
        startedAtUtc: startedAtUtc ?? this.startedAtUtc,
        endedAtUtc: endedAtUtc ?? this.endedAtUtc,
        practiceLocalDate: practiceLocalDate ?? this.practiceLocalDate,
        timezoneOffsetMinutes:
            timezoneOffsetMinutes ?? this.timezoneOffsetMinutes,
        plannedDurationUs: plannedDurationUs ?? this.plannedDurationUs,
        activeDurationUs: activeDurationUs ?? this.activeDurationUs,
        pausedDurationUs: pausedDurationUs ?? this.pausedDurationUs,
        completionStatus: completionStatus ?? this.completionStatus,
      );
  SessionRunRow copyWithCompanion(SessionRunsCompanion data) {
    return SessionRunRow(
      id: data.id.present ? data.id.value : this.id,
      templateId:
          data.templateId.present ? data.templateId.value : this.templateId,
      templateNameSnapshot: data.templateNameSnapshot.present
          ? data.templateNameSnapshot.value
          : this.templateNameSnapshot,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      endedAtUtc:
          data.endedAtUtc.present ? data.endedAtUtc.value : this.endedAtUtc,
      practiceLocalDate: data.practiceLocalDate.present
          ? data.practiceLocalDate.value
          : this.practiceLocalDate,
      timezoneOffsetMinutes: data.timezoneOffsetMinutes.present
          ? data.timezoneOffsetMinutes.value
          : this.timezoneOffsetMinutes,
      plannedDurationUs: data.plannedDurationUs.present
          ? data.plannedDurationUs.value
          : this.plannedDurationUs,
      activeDurationUs: data.activeDurationUs.present
          ? data.activeDurationUs.value
          : this.activeDurationUs,
      pausedDurationUs: data.pausedDurationUs.present
          ? data.pausedDurationUs.value
          : this.pausedDurationUs,
      completionStatus: data.completionStatus.present
          ? data.completionStatus.value
          : this.completionStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionRunRow(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('templateNameSnapshot: $templateNameSnapshot, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('practiceLocalDate: $practiceLocalDate, ')
          ..write('timezoneOffsetMinutes: $timezoneOffsetMinutes, ')
          ..write('plannedDurationUs: $plannedDurationUs, ')
          ..write('activeDurationUs: $activeDurationUs, ')
          ..write('pausedDurationUs: $pausedDurationUs, ')
          ..write('completionStatus: $completionStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      templateId,
      templateNameSnapshot,
      startedAtUtc,
      endedAtUtc,
      practiceLocalDate,
      timezoneOffsetMinutes,
      plannedDurationUs,
      activeDurationUs,
      pausedDurationUs,
      completionStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionRunRow &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.templateNameSnapshot == this.templateNameSnapshot &&
          other.startedAtUtc == this.startedAtUtc &&
          other.endedAtUtc == this.endedAtUtc &&
          other.practiceLocalDate == this.practiceLocalDate &&
          other.timezoneOffsetMinutes == this.timezoneOffsetMinutes &&
          other.plannedDurationUs == this.plannedDurationUs &&
          other.activeDurationUs == this.activeDurationUs &&
          other.pausedDurationUs == this.pausedDurationUs &&
          other.completionStatus == this.completionStatus);
}

class SessionRunsCompanion extends UpdateCompanion<SessionRunRow> {
  final Value<String> id;
  final Value<String?> templateId;
  final Value<String> templateNameSnapshot;
  final Value<int> startedAtUtc;
  final Value<int> endedAtUtc;
  final Value<int> practiceLocalDate;
  final Value<int> timezoneOffsetMinutes;
  final Value<int> plannedDurationUs;
  final Value<int> activeDurationUs;
  final Value<int> pausedDurationUs;
  final Value<String> completionStatus;
  final Value<int> rowid;
  const SessionRunsCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.templateNameSnapshot = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.endedAtUtc = const Value.absent(),
    this.practiceLocalDate = const Value.absent(),
    this.timezoneOffsetMinutes = const Value.absent(),
    this.plannedDurationUs = const Value.absent(),
    this.activeDurationUs = const Value.absent(),
    this.pausedDurationUs = const Value.absent(),
    this.completionStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionRunsCompanion.insert({
    required String id,
    this.templateId = const Value.absent(),
    required String templateNameSnapshot,
    required int startedAtUtc,
    required int endedAtUtc,
    required int practiceLocalDate,
    required int timezoneOffsetMinutes,
    required int plannedDurationUs,
    required int activeDurationUs,
    required int pausedDurationUs,
    required String completionStatus,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        templateNameSnapshot = Value(templateNameSnapshot),
        startedAtUtc = Value(startedAtUtc),
        endedAtUtc = Value(endedAtUtc),
        practiceLocalDate = Value(practiceLocalDate),
        timezoneOffsetMinutes = Value(timezoneOffsetMinutes),
        plannedDurationUs = Value(plannedDurationUs),
        activeDurationUs = Value(activeDurationUs),
        pausedDurationUs = Value(pausedDurationUs),
        completionStatus = Value(completionStatus);
  static Insertable<SessionRunRow> custom({
    Expression<String>? id,
    Expression<String>? templateId,
    Expression<String>? templateNameSnapshot,
    Expression<int>? startedAtUtc,
    Expression<int>? endedAtUtc,
    Expression<int>? practiceLocalDate,
    Expression<int>? timezoneOffsetMinutes,
    Expression<int>? plannedDurationUs,
    Expression<int>? activeDurationUs,
    Expression<int>? pausedDurationUs,
    Expression<String>? completionStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (templateNameSnapshot != null)
        'template_name_snapshot': templateNameSnapshot,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (endedAtUtc != null) 'ended_at_utc': endedAtUtc,
      if (practiceLocalDate != null) 'practice_local_date': practiceLocalDate,
      if (timezoneOffsetMinutes != null)
        'timezone_offset_minutes': timezoneOffsetMinutes,
      if (plannedDurationUs != null) 'planned_duration_us': plannedDurationUs,
      if (activeDurationUs != null) 'active_duration_us': activeDurationUs,
      if (pausedDurationUs != null) 'paused_duration_us': pausedDurationUs,
      if (completionStatus != null) 'completion_status': completionStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionRunsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? templateId,
      Value<String>? templateNameSnapshot,
      Value<int>? startedAtUtc,
      Value<int>? endedAtUtc,
      Value<int>? practiceLocalDate,
      Value<int>? timezoneOffsetMinutes,
      Value<int>? plannedDurationUs,
      Value<int>? activeDurationUs,
      Value<int>? pausedDurationUs,
      Value<String>? completionStatus,
      Value<int>? rowid}) {
    return SessionRunsCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      templateNameSnapshot: templateNameSnapshot ?? this.templateNameSnapshot,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      endedAtUtc: endedAtUtc ?? this.endedAtUtc,
      practiceLocalDate: practiceLocalDate ?? this.practiceLocalDate,
      timezoneOffsetMinutes:
          timezoneOffsetMinutes ?? this.timezoneOffsetMinutes,
      plannedDurationUs: plannedDurationUs ?? this.plannedDurationUs,
      activeDurationUs: activeDurationUs ?? this.activeDurationUs,
      pausedDurationUs: pausedDurationUs ?? this.pausedDurationUs,
      completionStatus: completionStatus ?? this.completionStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (templateNameSnapshot.present) {
      map['template_name_snapshot'] =
          Variable<String>(templateNameSnapshot.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (endedAtUtc.present) {
      map['ended_at_utc'] = Variable<int>(endedAtUtc.value);
    }
    if (practiceLocalDate.present) {
      map['practice_local_date'] = Variable<int>(practiceLocalDate.value);
    }
    if (timezoneOffsetMinutes.present) {
      map['timezone_offset_minutes'] =
          Variable<int>(timezoneOffsetMinutes.value);
    }
    if (plannedDurationUs.present) {
      map['planned_duration_us'] = Variable<int>(plannedDurationUs.value);
    }
    if (activeDurationUs.present) {
      map['active_duration_us'] = Variable<int>(activeDurationUs.value);
    }
    if (pausedDurationUs.present) {
      map['paused_duration_us'] = Variable<int>(pausedDurationUs.value);
    }
    if (completionStatus.present) {
      map['completion_status'] = Variable<String>(completionStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionRunsCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('templateNameSnapshot: $templateNameSnapshot, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('practiceLocalDate: $practiceLocalDate, ')
          ..write('timezoneOffsetMinutes: $timezoneOffsetMinutes, ')
          ..write('plannedDurationUs: $plannedDurationUs, ')
          ..write('activeDurationUs: $activeDurationUs, ')
          ..write('pausedDurationUs: $pausedDurationUs, ')
          ..write('completionStatus: $completionStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SectionRunsTable extends SectionRuns
    with TableInfo<$SectionRunsTable, SectionRunRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SectionRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sessionRunIdMeta =
      const VerificationMeta('sessionRunId');
  @override
  late final GeneratedColumn<String> sessionRunId = GeneratedColumn<String>(
      'session_run_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionTemplateIdMeta =
      const VerificationMeta('sectionTemplateId');
  @override
  late final GeneratedColumn<String> sectionTemplateId =
      GeneratedColumn<String>('section_template_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sectionNameSnapshotMeta =
      const VerificationMeta('sectionNameSnapshot');
  @override
  late final GeneratedColumn<String> sectionNameSnapshot =
      GeneratedColumn<String>('section_name_snapshot', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
      'position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _plannedDurationUsMeta =
      const VerificationMeta('plannedDurationUs');
  @override
  late final GeneratedColumn<int> plannedDurationUs = GeneratedColumn<int>(
      'planned_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _activeDurationUsMeta =
      const VerificationMeta('activeDurationUs');
  @override
  late final GeneratedColumn<int> activeDurationUs = GeneratedColumn<int>(
      'active_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pausedDurationUsMeta =
      const VerificationMeta('pausedDurationUs');
  @override
  late final GeneratedColumn<int> pausedDurationUs = GeneratedColumn<int>(
      'paused_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sessionRunId,
        sectionTemplateId,
        sectionNameSnapshot,
        position,
        plannedDurationUs,
        activeDurationUs,
        pausedDurationUs,
        status
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'section_runs';
  @override
  VerificationContext validateIntegrity(Insertable<SectionRunRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_run_id')) {
      context.handle(
          _sessionRunIdMeta,
          sessionRunId.isAcceptableOrUnknown(
              data['session_run_id']!, _sessionRunIdMeta));
    } else if (isInserting) {
      context.missing(_sessionRunIdMeta);
    }
    if (data.containsKey('section_template_id')) {
      context.handle(
          _sectionTemplateIdMeta,
          sectionTemplateId.isAcceptableOrUnknown(
              data['section_template_id']!, _sectionTemplateIdMeta));
    }
    if (data.containsKey('section_name_snapshot')) {
      context.handle(
          _sectionNameSnapshotMeta,
          sectionNameSnapshot.isAcceptableOrUnknown(
              data['section_name_snapshot']!, _sectionNameSnapshotMeta));
    } else if (isInserting) {
      context.missing(_sectionNameSnapshotMeta);
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('planned_duration_us')) {
      context.handle(
          _plannedDurationUsMeta,
          plannedDurationUs.isAcceptableOrUnknown(
              data['planned_duration_us']!, _plannedDurationUsMeta));
    } else if (isInserting) {
      context.missing(_plannedDurationUsMeta);
    }
    if (data.containsKey('active_duration_us')) {
      context.handle(
          _activeDurationUsMeta,
          activeDurationUs.isAcceptableOrUnknown(
              data['active_duration_us']!, _activeDurationUsMeta));
    } else if (isInserting) {
      context.missing(_activeDurationUsMeta);
    }
    if (data.containsKey('paused_duration_us')) {
      context.handle(
          _pausedDurationUsMeta,
          pausedDurationUs.isAcceptableOrUnknown(
              data['paused_duration_us']!, _pausedDurationUsMeta));
    } else if (isInserting) {
      context.missing(_pausedDurationUsMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SectionRunRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SectionRunRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sessionRunId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_run_id'])!,
      sectionTemplateId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}section_template_id']),
      sectionNameSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}section_name_snapshot'])!,
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}position'])!,
      plannedDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}planned_duration_us'])!,
      activeDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}active_duration_us'])!,
      pausedDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}paused_duration_us'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $SectionRunsTable createAlias(String alias) {
    return $SectionRunsTable(attachedDatabase, alias);
  }
}

class SectionRunRow extends DataClass implements Insertable<SectionRunRow> {
  final String id;
  final String sessionRunId;
  final String? sectionTemplateId;
  final String sectionNameSnapshot;
  final int position;
  final int plannedDurationUs;
  final int activeDurationUs;
  final int pausedDurationUs;
  final String status;
  const SectionRunRow(
      {required this.id,
      required this.sessionRunId,
      this.sectionTemplateId,
      required this.sectionNameSnapshot,
      required this.position,
      required this.plannedDurationUs,
      required this.activeDurationUs,
      required this.pausedDurationUs,
      required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_run_id'] = Variable<String>(sessionRunId);
    if (!nullToAbsent || sectionTemplateId != null) {
      map['section_template_id'] = Variable<String>(sectionTemplateId);
    }
    map['section_name_snapshot'] = Variable<String>(sectionNameSnapshot);
    map['position'] = Variable<int>(position);
    map['planned_duration_us'] = Variable<int>(plannedDurationUs);
    map['active_duration_us'] = Variable<int>(activeDurationUs);
    map['paused_duration_us'] = Variable<int>(pausedDurationUs);
    map['status'] = Variable<String>(status);
    return map;
  }

  SectionRunsCompanion toCompanion(bool nullToAbsent) {
    return SectionRunsCompanion(
      id: Value(id),
      sessionRunId: Value(sessionRunId),
      sectionTemplateId: sectionTemplateId == null && nullToAbsent
          ? const Value.absent()
          : Value(sectionTemplateId),
      sectionNameSnapshot: Value(sectionNameSnapshot),
      position: Value(position),
      plannedDurationUs: Value(plannedDurationUs),
      activeDurationUs: Value(activeDurationUs),
      pausedDurationUs: Value(pausedDurationUs),
      status: Value(status),
    );
  }

  factory SectionRunRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SectionRunRow(
      id: serializer.fromJson<String>(json['id']),
      sessionRunId: serializer.fromJson<String>(json['sessionRunId']),
      sectionTemplateId:
          serializer.fromJson<String?>(json['sectionTemplateId']),
      sectionNameSnapshot:
          serializer.fromJson<String>(json['sectionNameSnapshot']),
      position: serializer.fromJson<int>(json['position']),
      plannedDurationUs: serializer.fromJson<int>(json['plannedDurationUs']),
      activeDurationUs: serializer.fromJson<int>(json['activeDurationUs']),
      pausedDurationUs: serializer.fromJson<int>(json['pausedDurationUs']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionRunId': serializer.toJson<String>(sessionRunId),
      'sectionTemplateId': serializer.toJson<String?>(sectionTemplateId),
      'sectionNameSnapshot': serializer.toJson<String>(sectionNameSnapshot),
      'position': serializer.toJson<int>(position),
      'plannedDurationUs': serializer.toJson<int>(plannedDurationUs),
      'activeDurationUs': serializer.toJson<int>(activeDurationUs),
      'pausedDurationUs': serializer.toJson<int>(pausedDurationUs),
      'status': serializer.toJson<String>(status),
    };
  }

  SectionRunRow copyWith(
          {String? id,
          String? sessionRunId,
          Value<String?> sectionTemplateId = const Value.absent(),
          String? sectionNameSnapshot,
          int? position,
          int? plannedDurationUs,
          int? activeDurationUs,
          int? pausedDurationUs,
          String? status}) =>
      SectionRunRow(
        id: id ?? this.id,
        sessionRunId: sessionRunId ?? this.sessionRunId,
        sectionTemplateId: sectionTemplateId.present
            ? sectionTemplateId.value
            : this.sectionTemplateId,
        sectionNameSnapshot: sectionNameSnapshot ?? this.sectionNameSnapshot,
        position: position ?? this.position,
        plannedDurationUs: plannedDurationUs ?? this.plannedDurationUs,
        activeDurationUs: activeDurationUs ?? this.activeDurationUs,
        pausedDurationUs: pausedDurationUs ?? this.pausedDurationUs,
        status: status ?? this.status,
      );
  SectionRunRow copyWithCompanion(SectionRunsCompanion data) {
    return SectionRunRow(
      id: data.id.present ? data.id.value : this.id,
      sessionRunId: data.sessionRunId.present
          ? data.sessionRunId.value
          : this.sessionRunId,
      sectionTemplateId: data.sectionTemplateId.present
          ? data.sectionTemplateId.value
          : this.sectionTemplateId,
      sectionNameSnapshot: data.sectionNameSnapshot.present
          ? data.sectionNameSnapshot.value
          : this.sectionNameSnapshot,
      position: data.position.present ? data.position.value : this.position,
      plannedDurationUs: data.plannedDurationUs.present
          ? data.plannedDurationUs.value
          : this.plannedDurationUs,
      activeDurationUs: data.activeDurationUs.present
          ? data.activeDurationUs.value
          : this.activeDurationUs,
      pausedDurationUs: data.pausedDurationUs.present
          ? data.pausedDurationUs.value
          : this.pausedDurationUs,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SectionRunRow(')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('sectionTemplateId: $sectionTemplateId, ')
          ..write('sectionNameSnapshot: $sectionNameSnapshot, ')
          ..write('position: $position, ')
          ..write('plannedDurationUs: $plannedDurationUs, ')
          ..write('activeDurationUs: $activeDurationUs, ')
          ..write('pausedDurationUs: $pausedDurationUs, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sessionRunId,
      sectionTemplateId,
      sectionNameSnapshot,
      position,
      plannedDurationUs,
      activeDurationUs,
      pausedDurationUs,
      status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SectionRunRow &&
          other.id == this.id &&
          other.sessionRunId == this.sessionRunId &&
          other.sectionTemplateId == this.sectionTemplateId &&
          other.sectionNameSnapshot == this.sectionNameSnapshot &&
          other.position == this.position &&
          other.plannedDurationUs == this.plannedDurationUs &&
          other.activeDurationUs == this.activeDurationUs &&
          other.pausedDurationUs == this.pausedDurationUs &&
          other.status == this.status);
}

class SectionRunsCompanion extends UpdateCompanion<SectionRunRow> {
  final Value<String> id;
  final Value<String> sessionRunId;
  final Value<String?> sectionTemplateId;
  final Value<String> sectionNameSnapshot;
  final Value<int> position;
  final Value<int> plannedDurationUs;
  final Value<int> activeDurationUs;
  final Value<int> pausedDurationUs;
  final Value<String> status;
  final Value<int> rowid;
  const SectionRunsCompanion({
    this.id = const Value.absent(),
    this.sessionRunId = const Value.absent(),
    this.sectionTemplateId = const Value.absent(),
    this.sectionNameSnapshot = const Value.absent(),
    this.position = const Value.absent(),
    this.plannedDurationUs = const Value.absent(),
    this.activeDurationUs = const Value.absent(),
    this.pausedDurationUs = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SectionRunsCompanion.insert({
    required String id,
    required String sessionRunId,
    this.sectionTemplateId = const Value.absent(),
    required String sectionNameSnapshot,
    required int position,
    required int plannedDurationUs,
    required int activeDurationUs,
    required int pausedDurationUs,
    required String status,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        sessionRunId = Value(sessionRunId),
        sectionNameSnapshot = Value(sectionNameSnapshot),
        position = Value(position),
        plannedDurationUs = Value(plannedDurationUs),
        activeDurationUs = Value(activeDurationUs),
        pausedDurationUs = Value(pausedDurationUs),
        status = Value(status);
  static Insertable<SectionRunRow> custom({
    Expression<String>? id,
    Expression<String>? sessionRunId,
    Expression<String>? sectionTemplateId,
    Expression<String>? sectionNameSnapshot,
    Expression<int>? position,
    Expression<int>? plannedDurationUs,
    Expression<int>? activeDurationUs,
    Expression<int>? pausedDurationUs,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionRunId != null) 'session_run_id': sessionRunId,
      if (sectionTemplateId != null) 'section_template_id': sectionTemplateId,
      if (sectionNameSnapshot != null)
        'section_name_snapshot': sectionNameSnapshot,
      if (position != null) 'position': position,
      if (plannedDurationUs != null) 'planned_duration_us': plannedDurationUs,
      if (activeDurationUs != null) 'active_duration_us': activeDurationUs,
      if (pausedDurationUs != null) 'paused_duration_us': pausedDurationUs,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SectionRunsCompanion copyWith(
      {Value<String>? id,
      Value<String>? sessionRunId,
      Value<String?>? sectionTemplateId,
      Value<String>? sectionNameSnapshot,
      Value<int>? position,
      Value<int>? plannedDurationUs,
      Value<int>? activeDurationUs,
      Value<int>? pausedDurationUs,
      Value<String>? status,
      Value<int>? rowid}) {
    return SectionRunsCompanion(
      id: id ?? this.id,
      sessionRunId: sessionRunId ?? this.sessionRunId,
      sectionTemplateId: sectionTemplateId ?? this.sectionTemplateId,
      sectionNameSnapshot: sectionNameSnapshot ?? this.sectionNameSnapshot,
      position: position ?? this.position,
      plannedDurationUs: plannedDurationUs ?? this.plannedDurationUs,
      activeDurationUs: activeDurationUs ?? this.activeDurationUs,
      pausedDurationUs: pausedDurationUs ?? this.pausedDurationUs,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionRunId.present) {
      map['session_run_id'] = Variable<String>(sessionRunId.value);
    }
    if (sectionTemplateId.present) {
      map['section_template_id'] = Variable<String>(sectionTemplateId.value);
    }
    if (sectionNameSnapshot.present) {
      map['section_name_snapshot'] =
          Variable<String>(sectionNameSnapshot.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (plannedDurationUs.present) {
      map['planned_duration_us'] = Variable<int>(plannedDurationUs.value);
    }
    if (activeDurationUs.present) {
      map['active_duration_us'] = Variable<int>(activeDurationUs.value);
    }
    if (pausedDurationUs.present) {
      map['paused_duration_us'] = Variable<int>(pausedDurationUs.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SectionRunsCompanion(')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('sectionTemplateId: $sectionTemplateId, ')
          ..write('sectionNameSnapshot: $sectionNameSnapshot, ')
          ..write('position: $position, ')
          ..write('plannedDurationUs: $plannedDurationUs, ')
          ..write('activeDurationUs: $activeDurationUs, ')
          ..write('pausedDurationUs: $pausedDurationUs, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseAttemptsTable extends ExerciseAttempts
    with TableInfo<$ExerciseAttemptsTable, ExerciseAttemptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sessionRunIdMeta =
      const VerificationMeta('sessionRunId');
  @override
  late final GeneratedColumn<String> sessionRunId = GeneratedColumn<String>(
      'session_run_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sectionRunIdMeta =
      const VerificationMeta('sectionRunId');
  @override
  late final GeneratedColumn<String> sectionRunId = GeneratedColumn<String>(
      'section_run_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
      'exercise_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _exerciseSlotIdMeta =
      const VerificationMeta('exerciseSlotId');
  @override
  late final GeneratedColumn<String> exerciseSlotId = GeneratedColumn<String>(
      'exercise_slot_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _exerciseNameSnapshotMeta =
      const VerificationMeta('exerciseNameSnapshot');
  @override
  late final GeneratedColumn<String> exerciseNameSnapshot =
      GeneratedColumn<String>('exercise_name_snapshot', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetDurationUsMeta =
      const VerificationMeta('targetDurationUs');
  @override
  late final GeneratedColumn<int> targetDurationUs = GeneratedColumn<int>(
      'target_duration_us', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _activeDurationUsMeta =
      const VerificationMeta('activeDurationUs');
  @override
  late final GeneratedColumn<int> activeDurationUs = GeneratedColumn<int>(
      'active_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pausedDurationUsMeta =
      const VerificationMeta('pausedDurationUs');
  @override
  late final GeneratedColumn<int> pausedDurationUs = GeneratedColumn<int>(
      'paused_duration_us', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _bpmUsedMeta =
      const VerificationMeta('bpmUsed');
  @override
  late final GeneratedColumn<int> bpmUsed = GeneratedColumn<int>(
      'bpm_used', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _targetBpmMeta =
      const VerificationMeta('targetBpm');
  @override
  late final GeneratedColumn<int> targetBpm = GeneratedColumn<int>(
      'target_bpm', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _tuningSnapshotMeta =
      const VerificationMeta('tuningSnapshot');
  @override
  late final GeneratedColumn<String> tuningSnapshot = GeneratedColumn<String>(
      'tuning_snapshot', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _startedAtUtcMeta =
      const VerificationMeta('startedAtUtc');
  @override
  late final GeneratedColumn<int> startedAtUtc = GeneratedColumn<int>(
      'started_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _endedAtUtcMeta =
      const VerificationMeta('endedAtUtc');
  @override
  late final GeneratedColumn<int> endedAtUtc = GeneratedColumn<int>(
      'ended_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sessionRunId,
        sectionRunId,
        exerciseId,
        exerciseSlotId,
        exerciseNameSnapshot,
        targetDurationUs,
        activeDurationUs,
        pausedDurationUs,
        bpmUsed,
        targetBpm,
        tuningSnapshot,
        startedAtUtc,
        endedAtUtc
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_attempts';
  @override
  VerificationContext validateIntegrity(Insertable<ExerciseAttemptRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_run_id')) {
      context.handle(
          _sessionRunIdMeta,
          sessionRunId.isAcceptableOrUnknown(
              data['session_run_id']!, _sessionRunIdMeta));
    } else if (isInserting) {
      context.missing(_sessionRunIdMeta);
    }
    if (data.containsKey('section_run_id')) {
      context.handle(
          _sectionRunIdMeta,
          sectionRunId.isAcceptableOrUnknown(
              data['section_run_id']!, _sectionRunIdMeta));
    } else if (isInserting) {
      context.missing(_sectionRunIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    }
    if (data.containsKey('exercise_slot_id')) {
      context.handle(
          _exerciseSlotIdMeta,
          exerciseSlotId.isAcceptableOrUnknown(
              data['exercise_slot_id']!, _exerciseSlotIdMeta));
    }
    if (data.containsKey('exercise_name_snapshot')) {
      context.handle(
          _exerciseNameSnapshotMeta,
          exerciseNameSnapshot.isAcceptableOrUnknown(
              data['exercise_name_snapshot']!, _exerciseNameSnapshotMeta));
    } else if (isInserting) {
      context.missing(_exerciseNameSnapshotMeta);
    }
    if (data.containsKey('target_duration_us')) {
      context.handle(
          _targetDurationUsMeta,
          targetDurationUs.isAcceptableOrUnknown(
              data['target_duration_us']!, _targetDurationUsMeta));
    }
    if (data.containsKey('active_duration_us')) {
      context.handle(
          _activeDurationUsMeta,
          activeDurationUs.isAcceptableOrUnknown(
              data['active_duration_us']!, _activeDurationUsMeta));
    } else if (isInserting) {
      context.missing(_activeDurationUsMeta);
    }
    if (data.containsKey('paused_duration_us')) {
      context.handle(
          _pausedDurationUsMeta,
          pausedDurationUs.isAcceptableOrUnknown(
              data['paused_duration_us']!, _pausedDurationUsMeta));
    } else if (isInserting) {
      context.missing(_pausedDurationUsMeta);
    }
    if (data.containsKey('bpm_used')) {
      context.handle(_bpmUsedMeta,
          bpmUsed.isAcceptableOrUnknown(data['bpm_used']!, _bpmUsedMeta));
    }
    if (data.containsKey('target_bpm')) {
      context.handle(_targetBpmMeta,
          targetBpm.isAcceptableOrUnknown(data['target_bpm']!, _targetBpmMeta));
    }
    if (data.containsKey('tuning_snapshot')) {
      context.handle(
          _tuningSnapshotMeta,
          tuningSnapshot.isAcceptableOrUnknown(
              data['tuning_snapshot']!, _tuningSnapshotMeta));
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
          _startedAtUtcMeta,
          startedAtUtc.isAcceptableOrUnknown(
              data['started_at_utc']!, _startedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_startedAtUtcMeta);
    }
    if (data.containsKey('ended_at_utc')) {
      context.handle(
          _endedAtUtcMeta,
          endedAtUtc.isAcceptableOrUnknown(
              data['ended_at_utc']!, _endedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_endedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseAttemptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseAttemptRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sessionRunId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_run_id'])!,
      sectionRunId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}section_run_id'])!,
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_id']),
      exerciseSlotId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}exercise_slot_id']),
      exerciseNameSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}exercise_name_snapshot'])!,
      targetDurationUs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_duration_us']),
      activeDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}active_duration_us'])!,
      pausedDurationUs: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}paused_duration_us'])!,
      bpmUsed: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bpm_used']),
      targetBpm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_bpm']),
      tuningSnapshot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tuning_snapshot']),
      startedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at_utc'])!,
      endedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ended_at_utc'])!,
    );
  }

  @override
  $ExerciseAttemptsTable createAlias(String alias) {
    return $ExerciseAttemptsTable(attachedDatabase, alias);
  }
}

class ExerciseAttemptRow extends DataClass
    implements Insertable<ExerciseAttemptRow> {
  final String id;
  final String sessionRunId;
  final String sectionRunId;

  /// Nullable soft reference, retained for cross-time BPM queries.
  final String? exerciseId;

  /// The progression context this attempt happened in.
  final String? exerciseSlotId;

  /// Non-null: history stays readable after content is renamed or deleted.
  final String exerciseNameSnapshot;
  final int? targetDurationUs;
  final int activeDurationUs;
  final int pausedDurationUs;
  final int? bpmUsed;
  final int? targetBpm;

  /// The tuning in force at the time, copied forward so history stays truthful.
  final String? tuningSnapshot;
  final int startedAtUtc;
  final int endedAtUtc;
  const ExerciseAttemptRow(
      {required this.id,
      required this.sessionRunId,
      required this.sectionRunId,
      this.exerciseId,
      this.exerciseSlotId,
      required this.exerciseNameSnapshot,
      this.targetDurationUs,
      required this.activeDurationUs,
      required this.pausedDurationUs,
      this.bpmUsed,
      this.targetBpm,
      this.tuningSnapshot,
      required this.startedAtUtc,
      required this.endedAtUtc});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_run_id'] = Variable<String>(sessionRunId);
    map['section_run_id'] = Variable<String>(sectionRunId);
    if (!nullToAbsent || exerciseId != null) {
      map['exercise_id'] = Variable<String>(exerciseId);
    }
    if (!nullToAbsent || exerciseSlotId != null) {
      map['exercise_slot_id'] = Variable<String>(exerciseSlotId);
    }
    map['exercise_name_snapshot'] = Variable<String>(exerciseNameSnapshot);
    if (!nullToAbsent || targetDurationUs != null) {
      map['target_duration_us'] = Variable<int>(targetDurationUs);
    }
    map['active_duration_us'] = Variable<int>(activeDurationUs);
    map['paused_duration_us'] = Variable<int>(pausedDurationUs);
    if (!nullToAbsent || bpmUsed != null) {
      map['bpm_used'] = Variable<int>(bpmUsed);
    }
    if (!nullToAbsent || targetBpm != null) {
      map['target_bpm'] = Variable<int>(targetBpm);
    }
    if (!nullToAbsent || tuningSnapshot != null) {
      map['tuning_snapshot'] = Variable<String>(tuningSnapshot);
    }
    map['started_at_utc'] = Variable<int>(startedAtUtc);
    map['ended_at_utc'] = Variable<int>(endedAtUtc);
    return map;
  }

  ExerciseAttemptsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseAttemptsCompanion(
      id: Value(id),
      sessionRunId: Value(sessionRunId),
      sectionRunId: Value(sectionRunId),
      exerciseId: exerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseId),
      exerciseSlotId: exerciseSlotId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseSlotId),
      exerciseNameSnapshot: Value(exerciseNameSnapshot),
      targetDurationUs: targetDurationUs == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDurationUs),
      activeDurationUs: Value(activeDurationUs),
      pausedDurationUs: Value(pausedDurationUs),
      bpmUsed: bpmUsed == null && nullToAbsent
          ? const Value.absent()
          : Value(bpmUsed),
      targetBpm: targetBpm == null && nullToAbsent
          ? const Value.absent()
          : Value(targetBpm),
      tuningSnapshot: tuningSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(tuningSnapshot),
      startedAtUtc: Value(startedAtUtc),
      endedAtUtc: Value(endedAtUtc),
    );
  }

  factory ExerciseAttemptRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseAttemptRow(
      id: serializer.fromJson<String>(json['id']),
      sessionRunId: serializer.fromJson<String>(json['sessionRunId']),
      sectionRunId: serializer.fromJson<String>(json['sectionRunId']),
      exerciseId: serializer.fromJson<String?>(json['exerciseId']),
      exerciseSlotId: serializer.fromJson<String?>(json['exerciseSlotId']),
      exerciseNameSnapshot:
          serializer.fromJson<String>(json['exerciseNameSnapshot']),
      targetDurationUs: serializer.fromJson<int?>(json['targetDurationUs']),
      activeDurationUs: serializer.fromJson<int>(json['activeDurationUs']),
      pausedDurationUs: serializer.fromJson<int>(json['pausedDurationUs']),
      bpmUsed: serializer.fromJson<int?>(json['bpmUsed']),
      targetBpm: serializer.fromJson<int?>(json['targetBpm']),
      tuningSnapshot: serializer.fromJson<String?>(json['tuningSnapshot']),
      startedAtUtc: serializer.fromJson<int>(json['startedAtUtc']),
      endedAtUtc: serializer.fromJson<int>(json['endedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionRunId': serializer.toJson<String>(sessionRunId),
      'sectionRunId': serializer.toJson<String>(sectionRunId),
      'exerciseId': serializer.toJson<String?>(exerciseId),
      'exerciseSlotId': serializer.toJson<String?>(exerciseSlotId),
      'exerciseNameSnapshot': serializer.toJson<String>(exerciseNameSnapshot),
      'targetDurationUs': serializer.toJson<int?>(targetDurationUs),
      'activeDurationUs': serializer.toJson<int>(activeDurationUs),
      'pausedDurationUs': serializer.toJson<int>(pausedDurationUs),
      'bpmUsed': serializer.toJson<int?>(bpmUsed),
      'targetBpm': serializer.toJson<int?>(targetBpm),
      'tuningSnapshot': serializer.toJson<String?>(tuningSnapshot),
      'startedAtUtc': serializer.toJson<int>(startedAtUtc),
      'endedAtUtc': serializer.toJson<int>(endedAtUtc),
    };
  }

  ExerciseAttemptRow copyWith(
          {String? id,
          String? sessionRunId,
          String? sectionRunId,
          Value<String?> exerciseId = const Value.absent(),
          Value<String?> exerciseSlotId = const Value.absent(),
          String? exerciseNameSnapshot,
          Value<int?> targetDurationUs = const Value.absent(),
          int? activeDurationUs,
          int? pausedDurationUs,
          Value<int?> bpmUsed = const Value.absent(),
          Value<int?> targetBpm = const Value.absent(),
          Value<String?> tuningSnapshot = const Value.absent(),
          int? startedAtUtc,
          int? endedAtUtc}) =>
      ExerciseAttemptRow(
        id: id ?? this.id,
        sessionRunId: sessionRunId ?? this.sessionRunId,
        sectionRunId: sectionRunId ?? this.sectionRunId,
        exerciseId: exerciseId.present ? exerciseId.value : this.exerciseId,
        exerciseSlotId:
            exerciseSlotId.present ? exerciseSlotId.value : this.exerciseSlotId,
        exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
        targetDurationUs: targetDurationUs.present
            ? targetDurationUs.value
            : this.targetDurationUs,
        activeDurationUs: activeDurationUs ?? this.activeDurationUs,
        pausedDurationUs: pausedDurationUs ?? this.pausedDurationUs,
        bpmUsed: bpmUsed.present ? bpmUsed.value : this.bpmUsed,
        targetBpm: targetBpm.present ? targetBpm.value : this.targetBpm,
        tuningSnapshot:
            tuningSnapshot.present ? tuningSnapshot.value : this.tuningSnapshot,
        startedAtUtc: startedAtUtc ?? this.startedAtUtc,
        endedAtUtc: endedAtUtc ?? this.endedAtUtc,
      );
  ExerciseAttemptRow copyWithCompanion(ExerciseAttemptsCompanion data) {
    return ExerciseAttemptRow(
      id: data.id.present ? data.id.value : this.id,
      sessionRunId: data.sessionRunId.present
          ? data.sessionRunId.value
          : this.sessionRunId,
      sectionRunId: data.sectionRunId.present
          ? data.sectionRunId.value
          : this.sectionRunId,
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      exerciseSlotId: data.exerciseSlotId.present
          ? data.exerciseSlotId.value
          : this.exerciseSlotId,
      exerciseNameSnapshot: data.exerciseNameSnapshot.present
          ? data.exerciseNameSnapshot.value
          : this.exerciseNameSnapshot,
      targetDurationUs: data.targetDurationUs.present
          ? data.targetDurationUs.value
          : this.targetDurationUs,
      activeDurationUs: data.activeDurationUs.present
          ? data.activeDurationUs.value
          : this.activeDurationUs,
      pausedDurationUs: data.pausedDurationUs.present
          ? data.pausedDurationUs.value
          : this.pausedDurationUs,
      bpmUsed: data.bpmUsed.present ? data.bpmUsed.value : this.bpmUsed,
      targetBpm: data.targetBpm.present ? data.targetBpm.value : this.targetBpm,
      tuningSnapshot: data.tuningSnapshot.present
          ? data.tuningSnapshot.value
          : this.tuningSnapshot,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      endedAtUtc:
          data.endedAtUtc.present ? data.endedAtUtc.value : this.endedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseAttemptRow(')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('sectionRunId: $sectionRunId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseSlotId: $exerciseSlotId, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('targetDurationUs: $targetDurationUs, ')
          ..write('activeDurationUs: $activeDurationUs, ')
          ..write('pausedDurationUs: $pausedDurationUs, ')
          ..write('bpmUsed: $bpmUsed, ')
          ..write('targetBpm: $targetBpm, ')
          ..write('tuningSnapshot: $tuningSnapshot, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('endedAtUtc: $endedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sessionRunId,
      sectionRunId,
      exerciseId,
      exerciseSlotId,
      exerciseNameSnapshot,
      targetDurationUs,
      activeDurationUs,
      pausedDurationUs,
      bpmUsed,
      targetBpm,
      tuningSnapshot,
      startedAtUtc,
      endedAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseAttemptRow &&
          other.id == this.id &&
          other.sessionRunId == this.sessionRunId &&
          other.sectionRunId == this.sectionRunId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseSlotId == this.exerciseSlotId &&
          other.exerciseNameSnapshot == this.exerciseNameSnapshot &&
          other.targetDurationUs == this.targetDurationUs &&
          other.activeDurationUs == this.activeDurationUs &&
          other.pausedDurationUs == this.pausedDurationUs &&
          other.bpmUsed == this.bpmUsed &&
          other.targetBpm == this.targetBpm &&
          other.tuningSnapshot == this.tuningSnapshot &&
          other.startedAtUtc == this.startedAtUtc &&
          other.endedAtUtc == this.endedAtUtc);
}

class ExerciseAttemptsCompanion extends UpdateCompanion<ExerciseAttemptRow> {
  final Value<String> id;
  final Value<String> sessionRunId;
  final Value<String> sectionRunId;
  final Value<String?> exerciseId;
  final Value<String?> exerciseSlotId;
  final Value<String> exerciseNameSnapshot;
  final Value<int?> targetDurationUs;
  final Value<int> activeDurationUs;
  final Value<int> pausedDurationUs;
  final Value<int?> bpmUsed;
  final Value<int?> targetBpm;
  final Value<String?> tuningSnapshot;
  final Value<int> startedAtUtc;
  final Value<int> endedAtUtc;
  final Value<int> rowid;
  const ExerciseAttemptsCompanion({
    this.id = const Value.absent(),
    this.sessionRunId = const Value.absent(),
    this.sectionRunId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseSlotId = const Value.absent(),
    this.exerciseNameSnapshot = const Value.absent(),
    this.targetDurationUs = const Value.absent(),
    this.activeDurationUs = const Value.absent(),
    this.pausedDurationUs = const Value.absent(),
    this.bpmUsed = const Value.absent(),
    this.targetBpm = const Value.absent(),
    this.tuningSnapshot = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.endedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseAttemptsCompanion.insert({
    required String id,
    required String sessionRunId,
    required String sectionRunId,
    this.exerciseId = const Value.absent(),
    this.exerciseSlotId = const Value.absent(),
    required String exerciseNameSnapshot,
    this.targetDurationUs = const Value.absent(),
    required int activeDurationUs,
    required int pausedDurationUs,
    this.bpmUsed = const Value.absent(),
    this.targetBpm = const Value.absent(),
    this.tuningSnapshot = const Value.absent(),
    required int startedAtUtc,
    required int endedAtUtc,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        sessionRunId = Value(sessionRunId),
        sectionRunId = Value(sectionRunId),
        exerciseNameSnapshot = Value(exerciseNameSnapshot),
        activeDurationUs = Value(activeDurationUs),
        pausedDurationUs = Value(pausedDurationUs),
        startedAtUtc = Value(startedAtUtc),
        endedAtUtc = Value(endedAtUtc);
  static Insertable<ExerciseAttemptRow> custom({
    Expression<String>? id,
    Expression<String>? sessionRunId,
    Expression<String>? sectionRunId,
    Expression<String>? exerciseId,
    Expression<String>? exerciseSlotId,
    Expression<String>? exerciseNameSnapshot,
    Expression<int>? targetDurationUs,
    Expression<int>? activeDurationUs,
    Expression<int>? pausedDurationUs,
    Expression<int>? bpmUsed,
    Expression<int>? targetBpm,
    Expression<String>? tuningSnapshot,
    Expression<int>? startedAtUtc,
    Expression<int>? endedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionRunId != null) 'session_run_id': sessionRunId,
      if (sectionRunId != null) 'section_run_id': sectionRunId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseSlotId != null) 'exercise_slot_id': exerciseSlotId,
      if (exerciseNameSnapshot != null)
        'exercise_name_snapshot': exerciseNameSnapshot,
      if (targetDurationUs != null) 'target_duration_us': targetDurationUs,
      if (activeDurationUs != null) 'active_duration_us': activeDurationUs,
      if (pausedDurationUs != null) 'paused_duration_us': pausedDurationUs,
      if (bpmUsed != null) 'bpm_used': bpmUsed,
      if (targetBpm != null) 'target_bpm': targetBpm,
      if (tuningSnapshot != null) 'tuning_snapshot': tuningSnapshot,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (endedAtUtc != null) 'ended_at_utc': endedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseAttemptsCompanion copyWith(
      {Value<String>? id,
      Value<String>? sessionRunId,
      Value<String>? sectionRunId,
      Value<String?>? exerciseId,
      Value<String?>? exerciseSlotId,
      Value<String>? exerciseNameSnapshot,
      Value<int?>? targetDurationUs,
      Value<int>? activeDurationUs,
      Value<int>? pausedDurationUs,
      Value<int?>? bpmUsed,
      Value<int?>? targetBpm,
      Value<String?>? tuningSnapshot,
      Value<int>? startedAtUtc,
      Value<int>? endedAtUtc,
      Value<int>? rowid}) {
    return ExerciseAttemptsCompanion(
      id: id ?? this.id,
      sessionRunId: sessionRunId ?? this.sessionRunId,
      sectionRunId: sectionRunId ?? this.sectionRunId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseSlotId: exerciseSlotId ?? this.exerciseSlotId,
      exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
      targetDurationUs: targetDurationUs ?? this.targetDurationUs,
      activeDurationUs: activeDurationUs ?? this.activeDurationUs,
      pausedDurationUs: pausedDurationUs ?? this.pausedDurationUs,
      bpmUsed: bpmUsed ?? this.bpmUsed,
      targetBpm: targetBpm ?? this.targetBpm,
      tuningSnapshot: tuningSnapshot ?? this.tuningSnapshot,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      endedAtUtc: endedAtUtc ?? this.endedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionRunId.present) {
      map['session_run_id'] = Variable<String>(sessionRunId.value);
    }
    if (sectionRunId.present) {
      map['section_run_id'] = Variable<String>(sectionRunId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseSlotId.present) {
      map['exercise_slot_id'] = Variable<String>(exerciseSlotId.value);
    }
    if (exerciseNameSnapshot.present) {
      map['exercise_name_snapshot'] =
          Variable<String>(exerciseNameSnapshot.value);
    }
    if (targetDurationUs.present) {
      map['target_duration_us'] = Variable<int>(targetDurationUs.value);
    }
    if (activeDurationUs.present) {
      map['active_duration_us'] = Variable<int>(activeDurationUs.value);
    }
    if (pausedDurationUs.present) {
      map['paused_duration_us'] = Variable<int>(pausedDurationUs.value);
    }
    if (bpmUsed.present) {
      map['bpm_used'] = Variable<int>(bpmUsed.value);
    }
    if (targetBpm.present) {
      map['target_bpm'] = Variable<int>(targetBpm.value);
    }
    if (tuningSnapshot.present) {
      map['tuning_snapshot'] = Variable<String>(tuningSnapshot.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (endedAtUtc.present) {
      map['ended_at_utc'] = Variable<int>(endedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('sectionRunId: $sectionRunId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseSlotId: $exerciseSlotId, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('targetDurationUs: $targetDurationUs, ')
          ..write('activeDurationUs: $activeDurationUs, ')
          ..write('pausedDurationUs: $pausedDurationUs, ')
          ..write('bpmUsed: $bpmUsed, ')
          ..write('targetBpm: $targetBpm, ')
          ..write('tuningSnapshot: $tuningSnapshot, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionNotesTable extends SessionNotes
    with TableInfo<$SessionNotesTable, SessionNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sessionRunIdMeta =
      const VerificationMeta('sessionRunId');
  @override
  late final GeneratedColumn<String> sessionRunId = GeneratedColumn<String>(
      'session_run_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        id,
        sessionRunId,
        body
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_notes';
  @override
  VerificationContext validateIntegrity(Insertable<SessionNoteRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_run_id')) {
      context.handle(
          _sessionRunIdMeta,
          sessionRunId.isAcceptableOrUnknown(
              data['session_run_id']!, _sessionRunIdMeta));
    } else if (isInserting) {
      context.missing(_sessionRunIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionNoteRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sessionRunId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_run_id'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
    );
  }

  @override
  $SessionNotesTable createAlias(String alias) {
    return $SessionNotesTable(attachedDatabase, alias);
  }
}

class SessionNoteRow extends DataClass implements Insertable<SessionNoteRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final String id;
  final String sessionRunId;

  /// Column named `body`: `text` would collide with drift's own text() builder.
  final String body;
  const SessionNoteRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      required this.id,
      required this.sessionRunId,
      required this.body});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    map['id'] = Variable<String>(id);
    map['session_run_id'] = Variable<String>(sessionRunId);
    map['body'] = Variable<String>(body);
    return map;
  }

  SessionNotesCompanion toCompanion(bool nullToAbsent) {
    return SessionNotesCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      id: Value(id),
      sessionRunId: Value(sessionRunId),
      body: Value(body),
    );
  }

  factory SessionNoteRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionNoteRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      id: serializer.fromJson<String>(json['id']),
      sessionRunId: serializer.fromJson<String>(json['sessionRunId']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'id': serializer.toJson<String>(id),
      'sessionRunId': serializer.toJson<String>(sessionRunId),
      'body': serializer.toJson<String>(body),
    };
  }

  SessionNoteRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          String? id,
          String? sessionRunId,
          String? body}) =>
      SessionNoteRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        id: id ?? this.id,
        sessionRunId: sessionRunId ?? this.sessionRunId,
        body: body ?? this.body,
      );
  SessionNoteRow copyWithCompanion(SessionNotesCompanion data) {
    return SessionNoteRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      id: data.id.present ? data.id.value : this.id,
      sessionRunId: data.sessionRunId.present
          ? data.sessionRunId.value
          : this.sessionRunId,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionNoteRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(createdAtUtc, updatedAtUtc, deletedAtUtc,
      revision, id, sessionRunId, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionNoteRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.id == this.id &&
          other.sessionRunId == this.sessionRunId &&
          other.body == this.body);
}

class SessionNotesCompanion extends UpdateCompanion<SessionNoteRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<String> id;
  final Value<String> sessionRunId;
  final Value<String> body;
  final Value<int> rowid;
  const SessionNotesCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.id = const Value.absent(),
    this.sessionRunId = const Value.absent(),
    this.body = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionNotesCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    required String id,
    required String sessionRunId,
    required String body,
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        sessionRunId = Value(sessionRunId),
        body = Value(body);
  static Insertable<SessionNoteRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<String>? id,
    Expression<String>? sessionRunId,
    Expression<String>? body,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (id != null) 'id': id,
      if (sessionRunId != null) 'session_run_id': sessionRunId,
      if (body != null) 'body': body,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionNotesCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<String>? id,
      Value<String>? sessionRunId,
      Value<String>? body,
      Value<int>? rowid}) {
    return SessionNotesCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      id: id ?? this.id,
      sessionRunId: sessionRunId ?? this.sessionRunId,
      body: body ?? this.body,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionRunId.present) {
      map['session_run_id'] = Variable<String>(sessionRunId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionNotesCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('body: $body, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PracticeDetailsTable extends PracticeDetails
    with TableInfo<$PracticeDetailsTable, PracticeDetailRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PracticeDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exerciseAttemptIdMeta =
      const VerificationMeta('exerciseAttemptId');
  @override
  late final GeneratedColumn<String> exerciseAttemptId =
      GeneratedColumn<String>('exercise_attempt_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        id,
        exerciseAttemptId,
        body
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_details';
  @override
  VerificationContext validateIntegrity(Insertable<PracticeDetailRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('exercise_attempt_id')) {
      context.handle(
          _exerciseAttemptIdMeta,
          exerciseAttemptId.isAcceptableOrUnknown(
              data['exercise_attempt_id']!, _exerciseAttemptIdMeta));
    } else if (isInserting) {
      context.missing(_exerciseAttemptIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PracticeDetailRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeDetailRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      exerciseAttemptId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}exercise_attempt_id'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
    );
  }

  @override
  $PracticeDetailsTable createAlias(String alias) {
    return $PracticeDetailsTable(attachedDatabase, alias);
  }
}

class PracticeDetailRow extends DataClass
    implements Insertable<PracticeDetailRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final String id;
  final String exerciseAttemptId;

  /// Column named `body`: `text` would collide with drift's own text() builder.
  final String body;
  const PracticeDetailRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      required this.id,
      required this.exerciseAttemptId,
      required this.body});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    map['id'] = Variable<String>(id);
    map['exercise_attempt_id'] = Variable<String>(exerciseAttemptId);
    map['body'] = Variable<String>(body);
    return map;
  }

  PracticeDetailsCompanion toCompanion(bool nullToAbsent) {
    return PracticeDetailsCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      id: Value(id),
      exerciseAttemptId: Value(exerciseAttemptId),
      body: Value(body),
    );
  }

  factory PracticeDetailRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeDetailRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      id: serializer.fromJson<String>(json['id']),
      exerciseAttemptId: serializer.fromJson<String>(json['exerciseAttemptId']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'id': serializer.toJson<String>(id),
      'exerciseAttemptId': serializer.toJson<String>(exerciseAttemptId),
      'body': serializer.toJson<String>(body),
    };
  }

  PracticeDetailRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          String? id,
          String? exerciseAttemptId,
          String? body}) =>
      PracticeDetailRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        id: id ?? this.id,
        exerciseAttemptId: exerciseAttemptId ?? this.exerciseAttemptId,
        body: body ?? this.body,
      );
  PracticeDetailRow copyWithCompanion(PracticeDetailsCompanion data) {
    return PracticeDetailRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      id: data.id.present ? data.id.value : this.id,
      exerciseAttemptId: data.exerciseAttemptId.present
          ? data.exerciseAttemptId.value
          : this.exerciseAttemptId,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeDetailRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('exerciseAttemptId: $exerciseAttemptId, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(createdAtUtc, updatedAtUtc, deletedAtUtc,
      revision, id, exerciseAttemptId, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeDetailRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.id == this.id &&
          other.exerciseAttemptId == this.exerciseAttemptId &&
          other.body == this.body);
}

class PracticeDetailsCompanion extends UpdateCompanion<PracticeDetailRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<String> id;
  final Value<String> exerciseAttemptId;
  final Value<String> body;
  final Value<int> rowid;
  const PracticeDetailsCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.id = const Value.absent(),
    this.exerciseAttemptId = const Value.absent(),
    this.body = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PracticeDetailsCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    required String id,
    required String exerciseAttemptId,
    required String body,
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        exerciseAttemptId = Value(exerciseAttemptId),
        body = Value(body);
  static Insertable<PracticeDetailRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<String>? id,
    Expression<String>? exerciseAttemptId,
    Expression<String>? body,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (id != null) 'id': id,
      if (exerciseAttemptId != null) 'exercise_attempt_id': exerciseAttemptId,
      if (body != null) 'body': body,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PracticeDetailsCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<String>? id,
      Value<String>? exerciseAttemptId,
      Value<String>? body,
      Value<int>? rowid}) {
    return PracticeDetailsCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      id: id ?? this.id,
      exerciseAttemptId: exerciseAttemptId ?? this.exerciseAttemptId,
      body: body ?? this.body,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (exerciseAttemptId.present) {
      map['exercise_attempt_id'] = Variable<String>(exerciseAttemptId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeDetailsCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('exerciseAttemptId: $exerciseAttemptId, ')
          ..write('body: $body, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttemptAssessmentsTable extends AttemptAssessments
    with TableInfo<$AttemptAssessmentsTable, AttemptAssessmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttemptAssessmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exerciseAttemptIdMeta =
      const VerificationMeta('exerciseAttemptId');
  @override
  late final GeneratedColumn<String> exerciseAttemptId =
      GeneratedColumn<String>('exercise_attempt_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _outcomeMeta =
      const VerificationMeta('outcome');
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
      'outcome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fatigueRatingMeta =
      const VerificationMeta('fatigueRating');
  @override
  late final GeneratedColumn<int> fatigueRating = GeneratedColumn<int>(
      'fatigue_rating', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _qualityScoreMeta =
      const VerificationMeta('qualityScore');
  @override
  late final GeneratedColumn<int> qualityScore = GeneratedColumn<int>(
      'quality_score', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        id,
        exerciseAttemptId,
        outcome,
        fatigueRating,
        qualityScore
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attempt_assessments';
  @override
  VerificationContext validateIntegrity(
      Insertable<AttemptAssessmentRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('exercise_attempt_id')) {
      context.handle(
          _exerciseAttemptIdMeta,
          exerciseAttemptId.isAcceptableOrUnknown(
              data['exercise_attempt_id']!, _exerciseAttemptIdMeta));
    } else if (isInserting) {
      context.missing(_exerciseAttemptIdMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(_outcomeMeta,
          outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta));
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('fatigue_rating')) {
      context.handle(
          _fatigueRatingMeta,
          fatigueRating.isAcceptableOrUnknown(
              data['fatigue_rating']!, _fatigueRatingMeta));
    }
    if (data.containsKey('quality_score')) {
      context.handle(
          _qualityScoreMeta,
          qualityScore.isAcceptableOrUnknown(
              data['quality_score']!, _qualityScoreMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttemptAssessmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttemptAssessmentRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      exerciseAttemptId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}exercise_attempt_id'])!,
      outcome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}outcome'])!,
      fatigueRating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fatigue_rating']),
      qualityScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quality_score']),
    );
  }

  @override
  $AttemptAssessmentsTable createAlias(String alias) {
    return $AttemptAssessmentsTable(attachedDatabase, alias);
  }
}

class AttemptAssessmentRow extends DataClass
    implements Insertable<AttemptAssessmentRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final String id;
  final String exerciseAttemptId;

  /// Stored as the enum's `name`.
  final String outcome;

  /// Optional per-attempt ratings, 1..5. Null is normal and always allowed:
  /// an attempt recorded before these existed simply has neither. Added in v4.
  final int? fatigueRating;
  final int? qualityScore;
  const AttemptAssessmentRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      required this.id,
      required this.exerciseAttemptId,
      required this.outcome,
      this.fatigueRating,
      this.qualityScore});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    map['id'] = Variable<String>(id);
    map['exercise_attempt_id'] = Variable<String>(exerciseAttemptId);
    map['outcome'] = Variable<String>(outcome);
    if (!nullToAbsent || fatigueRating != null) {
      map['fatigue_rating'] = Variable<int>(fatigueRating);
    }
    if (!nullToAbsent || qualityScore != null) {
      map['quality_score'] = Variable<int>(qualityScore);
    }
    return map;
  }

  AttemptAssessmentsCompanion toCompanion(bool nullToAbsent) {
    return AttemptAssessmentsCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      id: Value(id),
      exerciseAttemptId: Value(exerciseAttemptId),
      outcome: Value(outcome),
      fatigueRating: fatigueRating == null && nullToAbsent
          ? const Value.absent()
          : Value(fatigueRating),
      qualityScore: qualityScore == null && nullToAbsent
          ? const Value.absent()
          : Value(qualityScore),
    );
  }

  factory AttemptAssessmentRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttemptAssessmentRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      id: serializer.fromJson<String>(json['id']),
      exerciseAttemptId: serializer.fromJson<String>(json['exerciseAttemptId']),
      outcome: serializer.fromJson<String>(json['outcome']),
      fatigueRating: serializer.fromJson<int?>(json['fatigueRating']),
      qualityScore: serializer.fromJson<int?>(json['qualityScore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'id': serializer.toJson<String>(id),
      'exerciseAttemptId': serializer.toJson<String>(exerciseAttemptId),
      'outcome': serializer.toJson<String>(outcome),
      'fatigueRating': serializer.toJson<int?>(fatigueRating),
      'qualityScore': serializer.toJson<int?>(qualityScore),
    };
  }

  AttemptAssessmentRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          String? id,
          String? exerciseAttemptId,
          String? outcome,
          Value<int?> fatigueRating = const Value.absent(),
          Value<int?> qualityScore = const Value.absent()}) =>
      AttemptAssessmentRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        id: id ?? this.id,
        exerciseAttemptId: exerciseAttemptId ?? this.exerciseAttemptId,
        outcome: outcome ?? this.outcome,
        fatigueRating:
            fatigueRating.present ? fatigueRating.value : this.fatigueRating,
        qualityScore:
            qualityScore.present ? qualityScore.value : this.qualityScore,
      );
  AttemptAssessmentRow copyWithCompanion(AttemptAssessmentsCompanion data) {
    return AttemptAssessmentRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      id: data.id.present ? data.id.value : this.id,
      exerciseAttemptId: data.exerciseAttemptId.present
          ? data.exerciseAttemptId.value
          : this.exerciseAttemptId,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      fatigueRating: data.fatigueRating.present
          ? data.fatigueRating.value
          : this.fatigueRating,
      qualityScore: data.qualityScore.present
          ? data.qualityScore.value
          : this.qualityScore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttemptAssessmentRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('exerciseAttemptId: $exerciseAttemptId, ')
          ..write('outcome: $outcome, ')
          ..write('fatigueRating: $fatigueRating, ')
          ..write('qualityScore: $qualityScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(createdAtUtc, updatedAtUtc, deletedAtUtc,
      revision, id, exerciseAttemptId, outcome, fatigueRating, qualityScore);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttemptAssessmentRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.id == this.id &&
          other.exerciseAttemptId == this.exerciseAttemptId &&
          other.outcome == this.outcome &&
          other.fatigueRating == this.fatigueRating &&
          other.qualityScore == this.qualityScore);
}

class AttemptAssessmentsCompanion
    extends UpdateCompanion<AttemptAssessmentRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<String> id;
  final Value<String> exerciseAttemptId;
  final Value<String> outcome;
  final Value<int?> fatigueRating;
  final Value<int?> qualityScore;
  final Value<int> rowid;
  const AttemptAssessmentsCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.id = const Value.absent(),
    this.exerciseAttemptId = const Value.absent(),
    this.outcome = const Value.absent(),
    this.fatigueRating = const Value.absent(),
    this.qualityScore = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttemptAssessmentsCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    required String id,
    required String exerciseAttemptId,
    required String outcome,
    this.fatigueRating = const Value.absent(),
    this.qualityScore = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        exerciseAttemptId = Value(exerciseAttemptId),
        outcome = Value(outcome);
  static Insertable<AttemptAssessmentRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<String>? id,
    Expression<String>? exerciseAttemptId,
    Expression<String>? outcome,
    Expression<int>? fatigueRating,
    Expression<int>? qualityScore,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (id != null) 'id': id,
      if (exerciseAttemptId != null) 'exercise_attempt_id': exerciseAttemptId,
      if (outcome != null) 'outcome': outcome,
      if (fatigueRating != null) 'fatigue_rating': fatigueRating,
      if (qualityScore != null) 'quality_score': qualityScore,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttemptAssessmentsCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<String>? id,
      Value<String>? exerciseAttemptId,
      Value<String>? outcome,
      Value<int?>? fatigueRating,
      Value<int?>? qualityScore,
      Value<int>? rowid}) {
    return AttemptAssessmentsCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      id: id ?? this.id,
      exerciseAttemptId: exerciseAttemptId ?? this.exerciseAttemptId,
      outcome: outcome ?? this.outcome,
      fatigueRating: fatigueRating ?? this.fatigueRating,
      qualityScore: qualityScore ?? this.qualityScore,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (exerciseAttemptId.present) {
      map['exercise_attempt_id'] = Variable<String>(exerciseAttemptId.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (fatigueRating.present) {
      map['fatigue_rating'] = Variable<int>(fatigueRating.value);
    }
    if (qualityScore.present) {
      map['quality_score'] = Variable<int>(qualityScore.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttemptAssessmentsCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('exerciseAttemptId: $exerciseAttemptId, ')
          ..write('outcome: $outcome, ')
          ..write('fatigueRating: $fatigueRating, ')
          ..write('qualityScore: $qualityScore, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ObservationsTable extends Observations
    with TableInfo<$ObservationsTable, ObservationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtUtcMeta =
      const VerificationMeta('createdAtUtc');
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
      'created_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtUtcMeta =
      const VerificationMeta('updatedAtUtc');
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
      'updated_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deletedAtUtcMeta =
      const VerificationMeta('deletedAtUtc');
  @override
  late final GeneratedColumn<int> deletedAtUtc = GeneratedColumn<int>(
      'deleted_at_utc', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _revisionMeta =
      const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
      'revision', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sessionRunIdMeta =
      const VerificationMeta('sessionRunId');
  @override
  late final GeneratedColumn<String> sessionRunId = GeneratedColumn<String>(
      'session_run_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
      'exercise_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _exerciseAttemptIdMeta =
      const VerificationMeta('exerciseAttemptId');
  @override
  late final GeneratedColumn<String> exerciseAttemptId =
      GeneratedColumn<String>('exercise_attempt_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _exerciseNameSnapshotMeta =
      const VerificationMeta('exerciseNameSnapshot');
  @override
  late final GeneratedColumn<String> exerciseNameSnapshot =
      GeneratedColumn<String>('exercise_name_snapshot', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bpmAtTimeMeta =
      const VerificationMeta('bpmAtTime');
  @override
  late final GeneratedColumn<int> bpmAtTime = GeneratedColumn<int>(
      'bpm_at_time', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _practiceLocalDateMeta =
      const VerificationMeta('practiceLocalDate');
  @override
  late final GeneratedColumn<int> practiceLocalDate = GeneratedColumn<int>(
      'practice_local_date', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        createdAtUtc,
        updatedAtUtc,
        deletedAtUtc,
        revision,
        id,
        sessionRunId,
        exerciseId,
        exerciseAttemptId,
        exerciseNameSnapshot,
        body,
        bpmAtTime,
        practiceLocalDate
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'observations';
  @override
  VerificationContext validateIntegrity(Insertable<ObservationRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at_utc')) {
      context.handle(
          _createdAtUtcMeta,
          createdAtUtc.isAcceptableOrUnknown(
              data['created_at_utc']!, _createdAtUtcMeta));
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
          _updatedAtUtcMeta,
          updatedAtUtc.isAcceptableOrUnknown(
              data['updated_at_utc']!, _updatedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at_utc')) {
      context.handle(
          _deletedAtUtcMeta,
          deletedAtUtc.isAcceptableOrUnknown(
              data['deleted_at_utc']!, _deletedAtUtcMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta,
          revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_run_id')) {
      context.handle(
          _sessionRunIdMeta,
          sessionRunId.isAcceptableOrUnknown(
              data['session_run_id']!, _sessionRunIdMeta));
    } else if (isInserting) {
      context.missing(_sessionRunIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    }
    if (data.containsKey('exercise_attempt_id')) {
      context.handle(
          _exerciseAttemptIdMeta,
          exerciseAttemptId.isAcceptableOrUnknown(
              data['exercise_attempt_id']!, _exerciseAttemptIdMeta));
    }
    if (data.containsKey('exercise_name_snapshot')) {
      context.handle(
          _exerciseNameSnapshotMeta,
          exerciseNameSnapshot.isAcceptableOrUnknown(
              data['exercise_name_snapshot']!, _exerciseNameSnapshotMeta));
    } else if (isInserting) {
      context.missing(_exerciseNameSnapshotMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('bpm_at_time')) {
      context.handle(
          _bpmAtTimeMeta,
          bpmAtTime.isAcceptableOrUnknown(
              data['bpm_at_time']!, _bpmAtTimeMeta));
    }
    if (data.containsKey('practice_local_date')) {
      context.handle(
          _practiceLocalDateMeta,
          practiceLocalDate.isAcceptableOrUnknown(
              data['practice_local_date']!, _practiceLocalDateMeta));
    } else if (isInserting) {
      context.missing(_practiceLocalDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ObservationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ObservationRow(
      createdAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at_utc'])!,
      updatedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_utc'])!,
      deletedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deleted_at_utc']),
      revision: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sessionRunId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_run_id'])!,
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_id']),
      exerciseAttemptId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}exercise_attempt_id']),
      exerciseNameSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}exercise_name_snapshot'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      bpmAtTime: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bpm_at_time']),
      practiceLocalDate: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}practice_local_date'])!,
    );
  }

  @override
  $ObservationsTable createAlias(String alias) {
    return $ObservationsTable(attachedDatabase, alias);
  }
}

class ObservationRow extends DataClass implements Insertable<ObservationRow> {
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAtUtc;
  final int revision;
  final String id;
  final String sessionRunId;
  final String? exerciseId;
  final String? exerciseAttemptId;
  final String exerciseNameSnapshot;

  /// Column named `body`: `text` would collide with drift's own text() builder.
  final String body;
  final int? bpmAtTime;
  final int practiceLocalDate;
  const ObservationRow(
      {required this.createdAtUtc,
      required this.updatedAtUtc,
      this.deletedAtUtc,
      required this.revision,
      required this.id,
      required this.sessionRunId,
      this.exerciseId,
      this.exerciseAttemptId,
      required this.exerciseNameSnapshot,
      required this.body,
      this.bpmAtTime,
      required this.practiceLocalDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAtUtc != null) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc);
    }
    map['revision'] = Variable<int>(revision);
    map['id'] = Variable<String>(id);
    map['session_run_id'] = Variable<String>(sessionRunId);
    if (!nullToAbsent || exerciseId != null) {
      map['exercise_id'] = Variable<String>(exerciseId);
    }
    if (!nullToAbsent || exerciseAttemptId != null) {
      map['exercise_attempt_id'] = Variable<String>(exerciseAttemptId);
    }
    map['exercise_name_snapshot'] = Variable<String>(exerciseNameSnapshot);
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || bpmAtTime != null) {
      map['bpm_at_time'] = Variable<int>(bpmAtTime);
    }
    map['practice_local_date'] = Variable<int>(practiceLocalDate);
    return map;
  }

  ObservationsCompanion toCompanion(bool nullToAbsent) {
    return ObservationsCompanion(
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAtUtc: deletedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtc),
      revision: Value(revision),
      id: Value(id),
      sessionRunId: Value(sessionRunId),
      exerciseId: exerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseId),
      exerciseAttemptId: exerciseAttemptId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseAttemptId),
      exerciseNameSnapshot: Value(exerciseNameSnapshot),
      body: Value(body),
      bpmAtTime: bpmAtTime == null && nullToAbsent
          ? const Value.absent()
          : Value(bpmAtTime),
      practiceLocalDate: Value(practiceLocalDate),
    );
  }

  factory ObservationRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ObservationRow(
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAtUtc: serializer.fromJson<int?>(json['deletedAtUtc']),
      revision: serializer.fromJson<int>(json['revision']),
      id: serializer.fromJson<String>(json['id']),
      sessionRunId: serializer.fromJson<String>(json['sessionRunId']),
      exerciseId: serializer.fromJson<String?>(json['exerciseId']),
      exerciseAttemptId:
          serializer.fromJson<String?>(json['exerciseAttemptId']),
      exerciseNameSnapshot:
          serializer.fromJson<String>(json['exerciseNameSnapshot']),
      body: serializer.fromJson<String>(json['body']),
      bpmAtTime: serializer.fromJson<int?>(json['bpmAtTime']),
      practiceLocalDate: serializer.fromJson<int>(json['practiceLocalDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAtUtc': serializer.toJson<int?>(deletedAtUtc),
      'revision': serializer.toJson<int>(revision),
      'id': serializer.toJson<String>(id),
      'sessionRunId': serializer.toJson<String>(sessionRunId),
      'exerciseId': serializer.toJson<String?>(exerciseId),
      'exerciseAttemptId': serializer.toJson<String?>(exerciseAttemptId),
      'exerciseNameSnapshot': serializer.toJson<String>(exerciseNameSnapshot),
      'body': serializer.toJson<String>(body),
      'bpmAtTime': serializer.toJson<int?>(bpmAtTime),
      'practiceLocalDate': serializer.toJson<int>(practiceLocalDate),
    };
  }

  ObservationRow copyWith(
          {int? createdAtUtc,
          int? updatedAtUtc,
          Value<int?> deletedAtUtc = const Value.absent(),
          int? revision,
          String? id,
          String? sessionRunId,
          Value<String?> exerciseId = const Value.absent(),
          Value<String?> exerciseAttemptId = const Value.absent(),
          String? exerciseNameSnapshot,
          String? body,
          Value<int?> bpmAtTime = const Value.absent(),
          int? practiceLocalDate}) =>
      ObservationRow(
        createdAtUtc: createdAtUtc ?? this.createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        deletedAtUtc:
            deletedAtUtc.present ? deletedAtUtc.value : this.deletedAtUtc,
        revision: revision ?? this.revision,
        id: id ?? this.id,
        sessionRunId: sessionRunId ?? this.sessionRunId,
        exerciseId: exerciseId.present ? exerciseId.value : this.exerciseId,
        exerciseAttemptId: exerciseAttemptId.present
            ? exerciseAttemptId.value
            : this.exerciseAttemptId,
        exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
        body: body ?? this.body,
        bpmAtTime: bpmAtTime.present ? bpmAtTime.value : this.bpmAtTime,
        practiceLocalDate: practiceLocalDate ?? this.practiceLocalDate,
      );
  ObservationRow copyWithCompanion(ObservationsCompanion data) {
    return ObservationRow(
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAtUtc: data.deletedAtUtc.present
          ? data.deletedAtUtc.value
          : this.deletedAtUtc,
      revision: data.revision.present ? data.revision.value : this.revision,
      id: data.id.present ? data.id.value : this.id,
      sessionRunId: data.sessionRunId.present
          ? data.sessionRunId.value
          : this.sessionRunId,
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      exerciseAttemptId: data.exerciseAttemptId.present
          ? data.exerciseAttemptId.value
          : this.exerciseAttemptId,
      exerciseNameSnapshot: data.exerciseNameSnapshot.present
          ? data.exerciseNameSnapshot.value
          : this.exerciseNameSnapshot,
      body: data.body.present ? data.body.value : this.body,
      bpmAtTime: data.bpmAtTime.present ? data.bpmAtTime.value : this.bpmAtTime,
      practiceLocalDate: data.practiceLocalDate.present
          ? data.practiceLocalDate.value
          : this.practiceLocalDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ObservationRow(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseAttemptId: $exerciseAttemptId, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('body: $body, ')
          ..write('bpmAtTime: $bpmAtTime, ')
          ..write('practiceLocalDate: $practiceLocalDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      createdAtUtc,
      updatedAtUtc,
      deletedAtUtc,
      revision,
      id,
      sessionRunId,
      exerciseId,
      exerciseAttemptId,
      exerciseNameSnapshot,
      body,
      bpmAtTime,
      practiceLocalDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ObservationRow &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAtUtc == this.deletedAtUtc &&
          other.revision == this.revision &&
          other.id == this.id &&
          other.sessionRunId == this.sessionRunId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseAttemptId == this.exerciseAttemptId &&
          other.exerciseNameSnapshot == this.exerciseNameSnapshot &&
          other.body == this.body &&
          other.bpmAtTime == this.bpmAtTime &&
          other.practiceLocalDate == this.practiceLocalDate);
}

class ObservationsCompanion extends UpdateCompanion<ObservationRow> {
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAtUtc;
  final Value<int> revision;
  final Value<String> id;
  final Value<String> sessionRunId;
  final Value<String?> exerciseId;
  final Value<String?> exerciseAttemptId;
  final Value<String> exerciseNameSnapshot;
  final Value<String> body;
  final Value<int?> bpmAtTime;
  final Value<int> practiceLocalDate;
  final Value<int> rowid;
  const ObservationsCompanion({
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    this.id = const Value.absent(),
    this.sessionRunId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseAttemptId = const Value.absent(),
    this.exerciseNameSnapshot = const Value.absent(),
    this.body = const Value.absent(),
    this.bpmAtTime = const Value.absent(),
    this.practiceLocalDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ObservationsCompanion.insert({
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAtUtc = const Value.absent(),
    this.revision = const Value.absent(),
    required String id,
    required String sessionRunId,
    this.exerciseId = const Value.absent(),
    this.exerciseAttemptId = const Value.absent(),
    required String exerciseNameSnapshot,
    required String body,
    this.bpmAtTime = const Value.absent(),
    required int practiceLocalDate,
    this.rowid = const Value.absent(),
  })  : createdAtUtc = Value(createdAtUtc),
        updatedAtUtc = Value(updatedAtUtc),
        id = Value(id),
        sessionRunId = Value(sessionRunId),
        exerciseNameSnapshot = Value(exerciseNameSnapshot),
        body = Value(body),
        practiceLocalDate = Value(practiceLocalDate);
  static Insertable<ObservationRow> custom({
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAtUtc,
    Expression<int>? revision,
    Expression<String>? id,
    Expression<String>? sessionRunId,
    Expression<String>? exerciseId,
    Expression<String>? exerciseAttemptId,
    Expression<String>? exerciseNameSnapshot,
    Expression<String>? body,
    Expression<int>? bpmAtTime,
    Expression<int>? practiceLocalDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAtUtc != null) 'deleted_at_utc': deletedAtUtc,
      if (revision != null) 'revision': revision,
      if (id != null) 'id': id,
      if (sessionRunId != null) 'session_run_id': sessionRunId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseAttemptId != null) 'exercise_attempt_id': exerciseAttemptId,
      if (exerciseNameSnapshot != null)
        'exercise_name_snapshot': exerciseNameSnapshot,
      if (body != null) 'body': body,
      if (bpmAtTime != null) 'bpm_at_time': bpmAtTime,
      if (practiceLocalDate != null) 'practice_local_date': practiceLocalDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ObservationsCompanion copyWith(
      {Value<int>? createdAtUtc,
      Value<int>? updatedAtUtc,
      Value<int?>? deletedAtUtc,
      Value<int>? revision,
      Value<String>? id,
      Value<String>? sessionRunId,
      Value<String?>? exerciseId,
      Value<String?>? exerciseAttemptId,
      Value<String>? exerciseNameSnapshot,
      Value<String>? body,
      Value<int?>? bpmAtTime,
      Value<int>? practiceLocalDate,
      Value<int>? rowid}) {
    return ObservationsCompanion(
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAtUtc: deletedAtUtc ?? this.deletedAtUtc,
      revision: revision ?? this.revision,
      id: id ?? this.id,
      sessionRunId: sessionRunId ?? this.sessionRunId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseAttemptId: exerciseAttemptId ?? this.exerciseAttemptId,
      exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
      body: body ?? this.body,
      bpmAtTime: bpmAtTime ?? this.bpmAtTime,
      practiceLocalDate: practiceLocalDate ?? this.practiceLocalDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAtUtc.present) {
      map['deleted_at_utc'] = Variable<int>(deletedAtUtc.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionRunId.present) {
      map['session_run_id'] = Variable<String>(sessionRunId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseAttemptId.present) {
      map['exercise_attempt_id'] = Variable<String>(exerciseAttemptId.value);
    }
    if (exerciseNameSnapshot.present) {
      map['exercise_name_snapshot'] =
          Variable<String>(exerciseNameSnapshot.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (bpmAtTime.present) {
      map['bpm_at_time'] = Variable<int>(bpmAtTime.value);
    }
    if (practiceLocalDate.present) {
      map['practice_local_date'] = Variable<int>(practiceLocalDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObservationsCompanion(')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAtUtc: $deletedAtUtc, ')
          ..write('revision: $revision, ')
          ..write('id: $id, ')
          ..write('sessionRunId: $sessionRunId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseAttemptId: $exerciseAttemptId, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('body: $body, ')
          ..write('bpmAtTime: $bpmAtTime, ')
          ..write('practiceLocalDate: $practiceLocalDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsRowsTable extends SettingsRows
    with TableInfo<$SettingsRowsTable, SettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _sectionCompletionModeMeta =
      const VerificationMeta('sectionCompletionMode');
  @override
  late final GeneratedColumn<String> sectionCompletionMode =
      GeneratedColumn<String>('section_completion_mode', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _themeIdMeta =
      const VerificationMeta('themeId');
  @override
  late final GeneratedColumn<String> themeId = GeneratedColumn<String>(
      'theme_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _keepScreenOnMeta =
      const VerificationMeta('keepScreenOn');
  @override
  late final GeneratedColumn<bool> keepScreenOn = GeneratedColumn<bool>(
      'keep_screen_on', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("keep_screen_on" IN (0, 1))'));
  static const VerificationMeta _metronomeBpmMeta =
      const VerificationMeta('metronomeBpm');
  @override
  late final GeneratedColumn<int> metronomeBpm = GeneratedColumn<int>(
      'metronome_bpm', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(120));
  static const VerificationMeta _metronomeSoundPackIdMeta =
      const VerificationMeta('metronomeSoundPackId');
  @override
  late final GeneratedColumn<String> metronomeSoundPackId =
      GeneratedColumn<String>('metronome_sound_pack_id', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('studio_click'));
  static const VerificationMeta _practiceFieldsMeta =
      const VerificationMeta('practiceFields');
  @override
  late final GeneratedColumn<String> practiceFields = GeneratedColumn<String>(
      'practice_fields', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _languageMeta =
      const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
      'language', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sectionCompletionMode,
        themeId,
        keepScreenOn,
        metronomeBpm,
        metronomeSoundPackId,
        practiceFields,
        language
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_rows';
  @override
  VerificationContext validateIntegrity(Insertable<SettingsRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('section_completion_mode')) {
      context.handle(
          _sectionCompletionModeMeta,
          sectionCompletionMode.isAcceptableOrUnknown(
              data['section_completion_mode']!, _sectionCompletionModeMeta));
    } else if (isInserting) {
      context.missing(_sectionCompletionModeMeta);
    }
    if (data.containsKey('theme_id')) {
      context.handle(_themeIdMeta,
          themeId.isAcceptableOrUnknown(data['theme_id']!, _themeIdMeta));
    } else if (isInserting) {
      context.missing(_themeIdMeta);
    }
    if (data.containsKey('keep_screen_on')) {
      context.handle(
          _keepScreenOnMeta,
          keepScreenOn.isAcceptableOrUnknown(
              data['keep_screen_on']!, _keepScreenOnMeta));
    } else if (isInserting) {
      context.missing(_keepScreenOnMeta);
    }
    if (data.containsKey('metronome_bpm')) {
      context.handle(
          _metronomeBpmMeta,
          metronomeBpm.isAcceptableOrUnknown(
              data['metronome_bpm']!, _metronomeBpmMeta));
    }
    if (data.containsKey('metronome_sound_pack_id')) {
      context.handle(
          _metronomeSoundPackIdMeta,
          metronomeSoundPackId.isAcceptableOrUnknown(
              data['metronome_sound_pack_id']!, _metronomeSoundPackIdMeta));
    }
    if (data.containsKey('practice_fields')) {
      context.handle(
          _practiceFieldsMeta,
          practiceFields.isAcceptableOrUnknown(
              data['practice_fields']!, _practiceFieldsMeta));
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta,
          language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sectionCompletionMode: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}section_completion_mode'])!,
      themeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme_id'])!,
      keepScreenOn: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}keep_screen_on'])!,
      metronomeBpm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}metronome_bpm'])!,
      metronomeSoundPackId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}metronome_sound_pack_id'])!,
      practiceFields: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}practice_fields']),
      language: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language']),
    );
  }

  @override
  $SettingsRowsTable createAlias(String alias) {
    return $SettingsRowsTable(attachedDatabase, alias);
  }
}

class SettingsRow extends DataClass implements Insertable<SettingsRow> {
  final int id;
  final String sectionCompletionMode;
  final String themeId;
  final bool keepScreenOn;

  /// The tempo the metronome starts at, remembered between sessions.
  ///
  /// The metronome owns its own tempo: it must work with no exercise selected,
  /// in a section with no exercises, and for an exercise that carries no BPM.
  /// Added in schema v2 with a default, so an existing row upgrades cleanly.
  final int metronomeBpm;

  /// Which metronome voice to use. Independent of [themeId] — a visual theme
  /// and a click sound are separate choices. Added in schema v3.
  final String metronomeSoundPackId;

  /// Which optional practice fields are visible, as a comma-separated flag
  /// list. Null means never saved, which takes the shipped defaults. Added in
  /// schema v4.
  final String? practiceFields;

  /// The chosen language code. Null follows the phone. Added in schema v8.
  final String? language;
  const SettingsRow(
      {required this.id,
      required this.sectionCompletionMode,
      required this.themeId,
      required this.keepScreenOn,
      required this.metronomeBpm,
      required this.metronomeSoundPackId,
      this.practiceFields,
      this.language});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['section_completion_mode'] = Variable<String>(sectionCompletionMode);
    map['theme_id'] = Variable<String>(themeId);
    map['keep_screen_on'] = Variable<bool>(keepScreenOn);
    map['metronome_bpm'] = Variable<int>(metronomeBpm);
    map['metronome_sound_pack_id'] = Variable<String>(metronomeSoundPackId);
    if (!nullToAbsent || practiceFields != null) {
      map['practice_fields'] = Variable<String>(practiceFields);
    }
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    return map;
  }

  SettingsRowsCompanion toCompanion(bool nullToAbsent) {
    return SettingsRowsCompanion(
      id: Value(id),
      sectionCompletionMode: Value(sectionCompletionMode),
      themeId: Value(themeId),
      keepScreenOn: Value(keepScreenOn),
      metronomeBpm: Value(metronomeBpm),
      metronomeSoundPackId: Value(metronomeSoundPackId),
      practiceFields: practiceFields == null && nullToAbsent
          ? const Value.absent()
          : Value(practiceFields),
      language: language == null && nullToAbsent
          ? const Value.absent()
          : Value(language),
    );
  }

  factory SettingsRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<int>(json['id']),
      sectionCompletionMode:
          serializer.fromJson<String>(json['sectionCompletionMode']),
      themeId: serializer.fromJson<String>(json['themeId']),
      keepScreenOn: serializer.fromJson<bool>(json['keepScreenOn']),
      metronomeBpm: serializer.fromJson<int>(json['metronomeBpm']),
      metronomeSoundPackId:
          serializer.fromJson<String>(json['metronomeSoundPackId']),
      practiceFields: serializer.fromJson<String?>(json['practiceFields']),
      language: serializer.fromJson<String?>(json['language']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sectionCompletionMode': serializer.toJson<String>(sectionCompletionMode),
      'themeId': serializer.toJson<String>(themeId),
      'keepScreenOn': serializer.toJson<bool>(keepScreenOn),
      'metronomeBpm': serializer.toJson<int>(metronomeBpm),
      'metronomeSoundPackId': serializer.toJson<String>(metronomeSoundPackId),
      'practiceFields': serializer.toJson<String?>(practiceFields),
      'language': serializer.toJson<String?>(language),
    };
  }

  SettingsRow copyWith(
          {int? id,
          String? sectionCompletionMode,
          String? themeId,
          bool? keepScreenOn,
          int? metronomeBpm,
          String? metronomeSoundPackId,
          Value<String?> practiceFields = const Value.absent(),
          Value<String?> language = const Value.absent()}) =>
      SettingsRow(
        id: id ?? this.id,
        sectionCompletionMode:
            sectionCompletionMode ?? this.sectionCompletionMode,
        themeId: themeId ?? this.themeId,
        keepScreenOn: keepScreenOn ?? this.keepScreenOn,
        metronomeBpm: metronomeBpm ?? this.metronomeBpm,
        metronomeSoundPackId: metronomeSoundPackId ?? this.metronomeSoundPackId,
        practiceFields:
            practiceFields.present ? practiceFields.value : this.practiceFields,
        language: language.present ? language.value : this.language,
      );
  SettingsRow copyWithCompanion(SettingsRowsCompanion data) {
    return SettingsRow(
      id: data.id.present ? data.id.value : this.id,
      sectionCompletionMode: data.sectionCompletionMode.present
          ? data.sectionCompletionMode.value
          : this.sectionCompletionMode,
      themeId: data.themeId.present ? data.themeId.value : this.themeId,
      keepScreenOn: data.keepScreenOn.present
          ? data.keepScreenOn.value
          : this.keepScreenOn,
      metronomeBpm: data.metronomeBpm.present
          ? data.metronomeBpm.value
          : this.metronomeBpm,
      metronomeSoundPackId: data.metronomeSoundPackId.present
          ? data.metronomeSoundPackId.value
          : this.metronomeSoundPackId,
      practiceFields: data.practiceFields.present
          ? data.practiceFields.value
          : this.practiceFields,
      language: data.language.present ? data.language.value : this.language,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRow(')
          ..write('id: $id, ')
          ..write('sectionCompletionMode: $sectionCompletionMode, ')
          ..write('themeId: $themeId, ')
          ..write('keepScreenOn: $keepScreenOn, ')
          ..write('metronomeBpm: $metronomeBpm, ')
          ..write('metronomeSoundPackId: $metronomeSoundPackId, ')
          ..write('practiceFields: $practiceFields, ')
          ..write('language: $language')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sectionCompletionMode,
      themeId,
      keepScreenOn,
      metronomeBpm,
      metronomeSoundPackId,
      practiceFields,
      language);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRow &&
          other.id == this.id &&
          other.sectionCompletionMode == this.sectionCompletionMode &&
          other.themeId == this.themeId &&
          other.keepScreenOn == this.keepScreenOn &&
          other.metronomeBpm == this.metronomeBpm &&
          other.metronomeSoundPackId == this.metronomeSoundPackId &&
          other.practiceFields == this.practiceFields &&
          other.language == this.language);
}

class SettingsRowsCompanion extends UpdateCompanion<SettingsRow> {
  final Value<int> id;
  final Value<String> sectionCompletionMode;
  final Value<String> themeId;
  final Value<bool> keepScreenOn;
  final Value<int> metronomeBpm;
  final Value<String> metronomeSoundPackId;
  final Value<String?> practiceFields;
  final Value<String?> language;
  const SettingsRowsCompanion({
    this.id = const Value.absent(),
    this.sectionCompletionMode = const Value.absent(),
    this.themeId = const Value.absent(),
    this.keepScreenOn = const Value.absent(),
    this.metronomeBpm = const Value.absent(),
    this.metronomeSoundPackId = const Value.absent(),
    this.practiceFields = const Value.absent(),
    this.language = const Value.absent(),
  });
  SettingsRowsCompanion.insert({
    this.id = const Value.absent(),
    required String sectionCompletionMode,
    required String themeId,
    required bool keepScreenOn,
    this.metronomeBpm = const Value.absent(),
    this.metronomeSoundPackId = const Value.absent(),
    this.practiceFields = const Value.absent(),
    this.language = const Value.absent(),
  })  : sectionCompletionMode = Value(sectionCompletionMode),
        themeId = Value(themeId),
        keepScreenOn = Value(keepScreenOn);
  static Insertable<SettingsRow> custom({
    Expression<int>? id,
    Expression<String>? sectionCompletionMode,
    Expression<String>? themeId,
    Expression<bool>? keepScreenOn,
    Expression<int>? metronomeBpm,
    Expression<String>? metronomeSoundPackId,
    Expression<String>? practiceFields,
    Expression<String>? language,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sectionCompletionMode != null)
        'section_completion_mode': sectionCompletionMode,
      if (themeId != null) 'theme_id': themeId,
      if (keepScreenOn != null) 'keep_screen_on': keepScreenOn,
      if (metronomeBpm != null) 'metronome_bpm': metronomeBpm,
      if (metronomeSoundPackId != null)
        'metronome_sound_pack_id': metronomeSoundPackId,
      if (practiceFields != null) 'practice_fields': practiceFields,
      if (language != null) 'language': language,
    });
  }

  SettingsRowsCompanion copyWith(
      {Value<int>? id,
      Value<String>? sectionCompletionMode,
      Value<String>? themeId,
      Value<bool>? keepScreenOn,
      Value<int>? metronomeBpm,
      Value<String>? metronomeSoundPackId,
      Value<String?>? practiceFields,
      Value<String?>? language}) {
    return SettingsRowsCompanion(
      id: id ?? this.id,
      sectionCompletionMode:
          sectionCompletionMode ?? this.sectionCompletionMode,
      themeId: themeId ?? this.themeId,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
      metronomeBpm: metronomeBpm ?? this.metronomeBpm,
      metronomeSoundPackId: metronomeSoundPackId ?? this.metronomeSoundPackId,
      practiceFields: practiceFields ?? this.practiceFields,
      language: language ?? this.language,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sectionCompletionMode.present) {
      map['section_completion_mode'] =
          Variable<String>(sectionCompletionMode.value);
    }
    if (themeId.present) {
      map['theme_id'] = Variable<String>(themeId.value);
    }
    if (keepScreenOn.present) {
      map['keep_screen_on'] = Variable<bool>(keepScreenOn.value);
    }
    if (metronomeBpm.present) {
      map['metronome_bpm'] = Variable<int>(metronomeBpm.value);
    }
    if (metronomeSoundPackId.present) {
      map['metronome_sound_pack_id'] =
          Variable<String>(metronomeSoundPackId.value);
    }
    if (practiceFields.present) {
      map['practice_fields'] = Variable<String>(practiceFields.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRowsCompanion(')
          ..write('id: $id, ')
          ..write('sectionCompletionMode: $sectionCompletionMode, ')
          ..write('themeId: $themeId, ')
          ..write('keepScreenOn: $keepScreenOn, ')
          ..write('metronomeBpm: $metronomeBpm, ')
          ..write('metronomeSoundPackId: $metronomeSoundPackId, ')
          ..write('practiceFields: $practiceFields, ')
          ..write('language: $language')
          ..write(')'))
        .toString();
  }
}

class $ActiveSessionsTable extends ActiveSessions
    with TableInfo<$ActiveSessionsTable, ActiveSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _savedAtUtcMeta =
      const VerificationMeta('savedAtUtc');
  @override
  late final GeneratedColumn<int> savedAtUtc = GeneratedColumn<int>(
      'saved_at_utc', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _formatVersionMeta =
      const VerificationMeta('formatVersion');
  @override
  late final GeneratedColumn<int> formatVersion = GeneratedColumn<int>(
      'format_version', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, savedAtUtc, formatVersion, payload];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_session';
  @override
  VerificationContext validateIntegrity(Insertable<ActiveSessionRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('saved_at_utc')) {
      context.handle(
          _savedAtUtcMeta,
          savedAtUtc.isAcceptableOrUnknown(
              data['saved_at_utc']!, _savedAtUtcMeta));
    } else if (isInserting) {
      context.missing(_savedAtUtcMeta);
    }
    if (data.containsKey('format_version')) {
      context.handle(
          _formatVersionMeta,
          formatVersion.isAcceptableOrUnknown(
              data['format_version']!, _formatVersionMeta));
    } else if (isInserting) {
      context.missing(_formatVersionMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveSessionRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      savedAtUtc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}saved_at_utc'])!,
      formatVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}format_version'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
    );
  }

  @override
  $ActiveSessionsTable createAlias(String alias) {
    return $ActiveSessionsTable(attachedDatabase, alias);
  }
}

class ActiveSessionRow extends DataClass
    implements Insertable<ActiveSessionRow> {
  final int id;
  final int savedAtUtc;
  final int formatVersion;
  final String payload;
  const ActiveSessionRow(
      {required this.id,
      required this.savedAtUtc,
      required this.formatVersion,
      required this.payload});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['saved_at_utc'] = Variable<int>(savedAtUtc);
    map['format_version'] = Variable<int>(formatVersion);
    map['payload'] = Variable<String>(payload);
    return map;
  }

  ActiveSessionsCompanion toCompanion(bool nullToAbsent) {
    return ActiveSessionsCompanion(
      id: Value(id),
      savedAtUtc: Value(savedAtUtc),
      formatVersion: Value(formatVersion),
      payload: Value(payload),
    );
  }

  factory ActiveSessionRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveSessionRow(
      id: serializer.fromJson<int>(json['id']),
      savedAtUtc: serializer.fromJson<int>(json['savedAtUtc']),
      formatVersion: serializer.fromJson<int>(json['formatVersion']),
      payload: serializer.fromJson<String>(json['payload']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'savedAtUtc': serializer.toJson<int>(savedAtUtc),
      'formatVersion': serializer.toJson<int>(formatVersion),
      'payload': serializer.toJson<String>(payload),
    };
  }

  ActiveSessionRow copyWith(
          {int? id, int? savedAtUtc, int? formatVersion, String? payload}) =>
      ActiveSessionRow(
        id: id ?? this.id,
        savedAtUtc: savedAtUtc ?? this.savedAtUtc,
        formatVersion: formatVersion ?? this.formatVersion,
        payload: payload ?? this.payload,
      );
  ActiveSessionRow copyWithCompanion(ActiveSessionsCompanion data) {
    return ActiveSessionRow(
      id: data.id.present ? data.id.value : this.id,
      savedAtUtc:
          data.savedAtUtc.present ? data.savedAtUtc.value : this.savedAtUtc,
      formatVersion: data.formatVersion.present
          ? data.formatVersion.value
          : this.formatVersion,
      payload: data.payload.present ? data.payload.value : this.payload,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionRow(')
          ..write('id: $id, ')
          ..write('savedAtUtc: $savedAtUtc, ')
          ..write('formatVersion: $formatVersion, ')
          ..write('payload: $payload')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, savedAtUtc, formatVersion, payload);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveSessionRow &&
          other.id == this.id &&
          other.savedAtUtc == this.savedAtUtc &&
          other.formatVersion == this.formatVersion &&
          other.payload == this.payload);
}

class ActiveSessionsCompanion extends UpdateCompanion<ActiveSessionRow> {
  final Value<int> id;
  final Value<int> savedAtUtc;
  final Value<int> formatVersion;
  final Value<String> payload;
  const ActiveSessionsCompanion({
    this.id = const Value.absent(),
    this.savedAtUtc = const Value.absent(),
    this.formatVersion = const Value.absent(),
    this.payload = const Value.absent(),
  });
  ActiveSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int savedAtUtc,
    required int formatVersion,
    required String payload,
  })  : savedAtUtc = Value(savedAtUtc),
        formatVersion = Value(formatVersion),
        payload = Value(payload);
  static Insertable<ActiveSessionRow> custom({
    Expression<int>? id,
    Expression<int>? savedAtUtc,
    Expression<int>? formatVersion,
    Expression<String>? payload,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (savedAtUtc != null) 'saved_at_utc': savedAtUtc,
      if (formatVersion != null) 'format_version': formatVersion,
      if (payload != null) 'payload': payload,
    });
  }

  ActiveSessionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? savedAtUtc,
      Value<int>? formatVersion,
      Value<String>? payload}) {
    return ActiveSessionsCompanion(
      id: id ?? this.id,
      savedAtUtc: savedAtUtc ?? this.savedAtUtc,
      formatVersion: formatVersion ?? this.formatVersion,
      payload: payload ?? this.payload,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (savedAtUtc.present) {
      map['saved_at_utc'] = Variable<int>(savedAtUtc.value);
    }
    if (formatVersion.present) {
      map['format_version'] = Variable<int>(formatVersion.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionsCompanion(')
          ..write('id: $id, ')
          ..write('savedAtUtc: $savedAtUtc, ')
          ..write('formatVersion: $formatVersion, ')
          ..write('payload: $payload')
          ..write(')'))
        .toString();
  }
}

abstract class _$PracticeDatabase extends GeneratedDatabase {
  _$PracticeDatabase(QueryExecutor e) : super(e);
  $PracticeDatabaseManager get managers => $PracticeDatabaseManager(this);
  late final $GuitarDnaProfilesTable guitarDnaProfiles =
      $GuitarDnaProfilesTable(this);
  late final $ProfileInspirationsTable profileInspirations =
      $ProfileInspirationsTable(this);
  late final $ProfileInspirationTraitsTable profileInspirationTraits =
      $ProfileInspirationTraitsTable(this);
  late final $ProfileStylesTable profileStyles = $ProfileStylesTable(this);
  late final $PracticeTagsTable practiceTags = $PracticeTagsTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $ExerciseTagsTable exerciseTags = $ExerciseTagsTable(this);
  late final $ExerciseTopicsTable exerciseTopics = $ExerciseTopicsTable(this);
  late final $SessionTemplatesTable sessionTemplates =
      $SessionTemplatesTable(this);
  late final $SectionTemplatesTable sectionTemplates =
      $SectionTemplatesTable(this);
  late final $ExerciseSlotsTable exerciseSlots = $ExerciseSlotsTable(this);
  late final $SessionRunsTable sessionRuns = $SessionRunsTable(this);
  late final $SectionRunsTable sectionRuns = $SectionRunsTable(this);
  late final $ExerciseAttemptsTable exerciseAttempts =
      $ExerciseAttemptsTable(this);
  late final $SessionNotesTable sessionNotes = $SessionNotesTable(this);
  late final $PracticeDetailsTable practiceDetails =
      $PracticeDetailsTable(this);
  late final $AttemptAssessmentsTable attemptAssessments =
      $AttemptAssessmentsTable(this);
  late final $ObservationsTable observations = $ObservationsTable(this);
  late final $SettingsRowsTable settingsRows = $SettingsRowsTable(this);
  late final $ActiveSessionsTable activeSessions = $ActiveSessionsTable(this);
  late final Index idxSectionTemplatesParent = Index(
      'idx_section_templates_parent',
      'CREATE INDEX idx_section_templates_parent ON section_templates (session_template_id)');
  late final Index idxExerciseSlotsSection = Index('idx_exercise_slots_section',
      'CREATE INDEX idx_exercise_slots_section ON exercise_slots (section_template_id)');
  late final Index idxExerciseSlotsExercise = Index(
      'idx_exercise_slots_exercise',
      'CREATE INDEX idx_exercise_slots_exercise ON exercise_slots (exercise_id)');
  late final Index idxSessionRunsDate = Index('idx_session_runs_date',
      'CREATE INDEX idx_session_runs_date ON session_runs (practice_local_date)');
  late final Index idxSectionRunsRun = Index('idx_section_runs_run',
      'CREATE INDEX idx_section_runs_run ON section_runs (session_run_id)');
  late final Index idxAttemptsExerciseTime = Index('idx_attempts_exercise_time',
      'CREATE INDEX idx_attempts_exercise_time ON exercise_attempts (exercise_id, started_at_utc)');
  late final Index idxAttemptsSlotTime = Index('idx_attempts_slot_time',
      'CREATE INDEX idx_attempts_slot_time ON exercise_attempts (exercise_slot_id, started_at_utc)');
  late final Index idxAttemptsRun = Index('idx_attempts_run',
      'CREATE INDEX idx_attempts_run ON exercise_attempts (session_run_id)');
  late final Index idxSessionNotesRun = Index('idx_session_notes_run',
      'CREATE INDEX idx_session_notes_run ON session_notes (session_run_id)');
  late final Index idxPracticeDetailsAttempt = Index(
      'idx_practice_details_attempt',
      'CREATE INDEX idx_practice_details_attempt ON practice_details (exercise_attempt_id)');
  late final Index idxAssessmentsAttempt = Index('idx_assessments_attempt',
      'CREATE INDEX idx_assessments_attempt ON attempt_assessments (exercise_attempt_id)');
  late final Index idxObservationsExercise = Index('idx_observations_exercise',
      'CREATE INDEX idx_observations_exercise ON observations (exercise_id)');
  late final Index idxObservationsRun = Index('idx_observations_run',
      'CREATE INDEX idx_observations_run ON observations (session_run_id)');
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        guitarDnaProfiles,
        profileInspirations,
        profileInspirationTraits,
        profileStyles,
        practiceTags,
        exercises,
        exerciseTags,
        exerciseTopics,
        sessionTemplates,
        sectionTemplates,
        exerciseSlots,
        sessionRuns,
        sectionRuns,
        exerciseAttempts,
        sessionNotes,
        practiceDetails,
        attemptAssessments,
        observations,
        settingsRows,
        activeSessions,
        idxSectionTemplatesParent,
        idxExerciseSlotsSection,
        idxExerciseSlotsExercise,
        idxSessionRunsDate,
        idxSectionRunsRun,
        idxAttemptsExerciseTime,
        idxAttemptsSlotTime,
        idxAttemptsRun,
        idxSessionNotesRun,
        idxPracticeDetailsAttempt,
        idxAssessmentsAttempt,
        idxObservationsExercise,
        idxObservationsRun
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('guitar_dna_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('profile_inspirations', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('guitar_dna_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('profile_inspiration_traits',
                  kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('guitar_dna_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('profile_styles', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('exercises',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('exercise_tags', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('practice_tags',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('exercise_tags', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('exercises',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('exercise_topics', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$GuitarDnaProfilesTableCreateCompanionBuilder
    = GuitarDnaProfilesCompanion Function({
  required String id,
  required String mission,
  required int durationMinutes,
  required int daysPerWeek,
  required String experience,
  required String weakness,
  required String dreamSkill,
  Value<String?> generatedPathName,
  Value<String?> generatedSummary,
  Value<String?> computedWeights,
  Value<int> profileVersion,
  Value<String?> guitar,
  Value<String?> playedWith,
  Value<String?> cleanSkills,
  Value<String?> problem,
  Value<String?> comingUp,
  Value<String?> currentSong,
  Value<bool?> backAfterBreak,
  Value<bool?> stretchesBother,
  Value<String?> practiceWay,
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int> rowid,
});
typedef $$GuitarDnaProfilesTableUpdateCompanionBuilder
    = GuitarDnaProfilesCompanion Function({
  Value<String> id,
  Value<String> mission,
  Value<int> durationMinutes,
  Value<int> daysPerWeek,
  Value<String> experience,
  Value<String> weakness,
  Value<String> dreamSkill,
  Value<String?> generatedPathName,
  Value<String?> generatedSummary,
  Value<String?> computedWeights,
  Value<int> profileVersion,
  Value<String?> guitar,
  Value<String?> playedWith,
  Value<String?> cleanSkills,
  Value<String?> problem,
  Value<String?> comingUp,
  Value<String?> currentSong,
  Value<bool?> backAfterBreak,
  Value<bool?> stretchesBother,
  Value<String?> practiceWay,
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int> rowid,
});

final class $$GuitarDnaProfilesTableReferences extends BaseReferences<
    _$PracticeDatabase, $GuitarDnaProfilesTable, GuitarDnaProfileRow> {
  $$GuitarDnaProfilesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProfileInspirationsTable,
      List<ProfileInspirationRow>> _profileInspirationsRefsTable(
          _$PracticeDatabase db) =>
      MultiTypedResultKey.fromTable(db.profileInspirations,
          aliasName:
              'guitar_dna_profiles__id__profile_inspirations__profile_id');

  $$ProfileInspirationsTableProcessedTableManager get profileInspirationsRefs {
    final manager = $$ProfileInspirationsTableTableManager(
            $_db, $_db.profileInspirations)
        .filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_profileInspirationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ProfileInspirationTraitsTable,
      List<ProfileInspirationTraitRow>> _profileInspirationTraitsRefsTable(
          _$PracticeDatabase db) =>
      MultiTypedResultKey.fromTable(db.profileInspirationTraits,
          aliasName:
              'guitar_dna_profiles__id__profile_inspiration_traits__profile_id');

  $$ProfileInspirationTraitsTableProcessedTableManager
      get profileInspirationTraitsRefs {
    final manager = $$ProfileInspirationTraitsTableTableManager(
            $_db, $_db.profileInspirationTraits)
        .filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_profileInspirationTraitsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ProfileStylesTable, List<ProfileStyleRow>>
      _profileStylesRefsTable(_$PracticeDatabase db) =>
          MultiTypedResultKey.fromTable(db.profileStyles,
              aliasName: 'guitar_dna_profiles__id__profile_styles__profile_id');

  $$ProfileStylesTableProcessedTableManager get profileStylesRefs {
    final manager = $$ProfileStylesTableTableManager($_db, $_db.profileStyles)
        .filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_profileStylesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$GuitarDnaProfilesTableFilterComposer
    extends Composer<_$PracticeDatabase, $GuitarDnaProfilesTable> {
  $$GuitarDnaProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mission => $composableBuilder(
      column: $table.mission, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get daysPerWeek => $composableBuilder(
      column: $table.daysPerWeek, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get experience => $composableBuilder(
      column: $table.experience, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get weakness => $composableBuilder(
      column: $table.weakness, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dreamSkill => $composableBuilder(
      column: $table.dreamSkill, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get generatedPathName => $composableBuilder(
      column: $table.generatedPathName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get generatedSummary => $composableBuilder(
      column: $table.generatedSummary,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get computedWeights => $composableBuilder(
      column: $table.computedWeights,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get profileVersion => $composableBuilder(
      column: $table.profileVersion,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get guitar => $composableBuilder(
      column: $table.guitar, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get playedWith => $composableBuilder(
      column: $table.playedWith, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cleanSkills => $composableBuilder(
      column: $table.cleanSkills, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get problem => $composableBuilder(
      column: $table.problem, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get comingUp => $composableBuilder(
      column: $table.comingUp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currentSong => $composableBuilder(
      column: $table.currentSong, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get backAfterBreak => $composableBuilder(
      column: $table.backAfterBreak,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get stretchesBother => $composableBuilder(
      column: $table.stretchesBother,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get practiceWay => $composableBuilder(
      column: $table.practiceWay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  Expression<bool> profileInspirationsRefs(
      Expression<bool> Function($$ProfileInspirationsTableFilterComposer f) f) {
    final $$ProfileInspirationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.profileInspirations,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProfileInspirationsTableFilterComposer(
              $db: $db,
              $table: $db.profileInspirations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> profileInspirationTraitsRefs(
      Expression<bool> Function($$ProfileInspirationTraitsTableFilterComposer f)
          f) {
    final $$ProfileInspirationTraitsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.profileInspirationTraits,
            getReferencedColumn: (t) => t.profileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ProfileInspirationTraitsTableFilterComposer(
                  $db: $db,
                  $table: $db.profileInspirationTraits,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> profileStylesRefs(
      Expression<bool> Function($$ProfileStylesTableFilterComposer f) f) {
    final $$ProfileStylesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.profileStyles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProfileStylesTableFilterComposer(
              $db: $db,
              $table: $db.profileStyles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GuitarDnaProfilesTableOrderingComposer
    extends Composer<_$PracticeDatabase, $GuitarDnaProfilesTable> {
  $$GuitarDnaProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mission => $composableBuilder(
      column: $table.mission, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get daysPerWeek => $composableBuilder(
      column: $table.daysPerWeek, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get experience => $composableBuilder(
      column: $table.experience, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get weakness => $composableBuilder(
      column: $table.weakness, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dreamSkill => $composableBuilder(
      column: $table.dreamSkill, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get generatedPathName => $composableBuilder(
      column: $table.generatedPathName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get generatedSummary => $composableBuilder(
      column: $table.generatedSummary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get computedWeights => $composableBuilder(
      column: $table.computedWeights,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get profileVersion => $composableBuilder(
      column: $table.profileVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get guitar => $composableBuilder(
      column: $table.guitar, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get playedWith => $composableBuilder(
      column: $table.playedWith, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cleanSkills => $composableBuilder(
      column: $table.cleanSkills, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get problem => $composableBuilder(
      column: $table.problem, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get comingUp => $composableBuilder(
      column: $table.comingUp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currentSong => $composableBuilder(
      column: $table.currentSong, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get backAfterBreak => $composableBuilder(
      column: $table.backAfterBreak,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get stretchesBother => $composableBuilder(
      column: $table.stretchesBother,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get practiceWay => $composableBuilder(
      column: $table.practiceWay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));
}

class $$GuitarDnaProfilesTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $GuitarDnaProfilesTable> {
  $$GuitarDnaProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mission =>
      $composableBuilder(column: $table.mission, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes, builder: (column) => column);

  GeneratedColumn<int> get daysPerWeek => $composableBuilder(
      column: $table.daysPerWeek, builder: (column) => column);

  GeneratedColumn<String> get experience => $composableBuilder(
      column: $table.experience, builder: (column) => column);

  GeneratedColumn<String> get weakness =>
      $composableBuilder(column: $table.weakness, builder: (column) => column);

  GeneratedColumn<String> get dreamSkill => $composableBuilder(
      column: $table.dreamSkill, builder: (column) => column);

  GeneratedColumn<String> get generatedPathName => $composableBuilder(
      column: $table.generatedPathName, builder: (column) => column);

  GeneratedColumn<String> get generatedSummary => $composableBuilder(
      column: $table.generatedSummary, builder: (column) => column);

  GeneratedColumn<String> get computedWeights => $composableBuilder(
      column: $table.computedWeights, builder: (column) => column);

  GeneratedColumn<int> get profileVersion => $composableBuilder(
      column: $table.profileVersion, builder: (column) => column);

  GeneratedColumn<String> get guitar =>
      $composableBuilder(column: $table.guitar, builder: (column) => column);

  GeneratedColumn<String> get playedWith => $composableBuilder(
      column: $table.playedWith, builder: (column) => column);

  GeneratedColumn<String> get cleanSkills => $composableBuilder(
      column: $table.cleanSkills, builder: (column) => column);

  GeneratedColumn<String> get problem =>
      $composableBuilder(column: $table.problem, builder: (column) => column);

  GeneratedColumn<String> get comingUp =>
      $composableBuilder(column: $table.comingUp, builder: (column) => column);

  GeneratedColumn<String> get currentSong => $composableBuilder(
      column: $table.currentSong, builder: (column) => column);

  GeneratedColumn<bool> get backAfterBreak => $composableBuilder(
      column: $table.backAfterBreak, builder: (column) => column);

  GeneratedColumn<bool> get stretchesBother => $composableBuilder(
      column: $table.stretchesBother, builder: (column) => column);

  GeneratedColumn<String> get practiceWay => $composableBuilder(
      column: $table.practiceWay, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  Expression<T> profileInspirationsRefs<T extends Object>(
      Expression<T> Function($$ProfileInspirationsTableAnnotationComposer a)
          f) {
    final $$ProfileInspirationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.profileInspirations,
            getReferencedColumn: (t) => t.profileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ProfileInspirationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.profileInspirations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> profileInspirationTraitsRefs<T extends Object>(
      Expression<T> Function(
              $$ProfileInspirationTraitsTableAnnotationComposer a)
          f) {
    final $$ProfileInspirationTraitsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.profileInspirationTraits,
            getReferencedColumn: (t) => t.profileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ProfileInspirationTraitsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.profileInspirationTraits,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> profileStylesRefs<T extends Object>(
      Expression<T> Function($$ProfileStylesTableAnnotationComposer a) f) {
    final $$ProfileStylesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.profileStyles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProfileStylesTableAnnotationComposer(
              $db: $db,
              $table: $db.profileStyles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GuitarDnaProfilesTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $GuitarDnaProfilesTable,
    GuitarDnaProfileRow,
    $$GuitarDnaProfilesTableFilterComposer,
    $$GuitarDnaProfilesTableOrderingComposer,
    $$GuitarDnaProfilesTableAnnotationComposer,
    $$GuitarDnaProfilesTableCreateCompanionBuilder,
    $$GuitarDnaProfilesTableUpdateCompanionBuilder,
    (GuitarDnaProfileRow, $$GuitarDnaProfilesTableReferences),
    GuitarDnaProfileRow,
    PrefetchHooks Function(
        {bool profileInspirationsRefs,
        bool profileInspirationTraitsRefs,
        bool profileStylesRefs})> {
  $$GuitarDnaProfilesTableTableManager(
      _$PracticeDatabase db, $GuitarDnaProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GuitarDnaProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GuitarDnaProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GuitarDnaProfilesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> mission = const Value.absent(),
            Value<int> durationMinutes = const Value.absent(),
            Value<int> daysPerWeek = const Value.absent(),
            Value<String> experience = const Value.absent(),
            Value<String> weakness = const Value.absent(),
            Value<String> dreamSkill = const Value.absent(),
            Value<String?> generatedPathName = const Value.absent(),
            Value<String?> generatedSummary = const Value.absent(),
            Value<String?> computedWeights = const Value.absent(),
            Value<int> profileVersion = const Value.absent(),
            Value<String?> guitar = const Value.absent(),
            Value<String?> playedWith = const Value.absent(),
            Value<String?> cleanSkills = const Value.absent(),
            Value<String?> problem = const Value.absent(),
            Value<String?> comingUp = const Value.absent(),
            Value<String?> currentSong = const Value.absent(),
            Value<bool?> backAfterBreak = const Value.absent(),
            Value<bool?> stretchesBother = const Value.absent(),
            Value<String?> practiceWay = const Value.absent(),
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GuitarDnaProfilesCompanion(
            id: id,
            mission: mission,
            durationMinutes: durationMinutes,
            daysPerWeek: daysPerWeek,
            experience: experience,
            weakness: weakness,
            dreamSkill: dreamSkill,
            generatedPathName: generatedPathName,
            generatedSummary: generatedSummary,
            computedWeights: computedWeights,
            profileVersion: profileVersion,
            guitar: guitar,
            playedWith: playedWith,
            cleanSkills: cleanSkills,
            problem: problem,
            comingUp: comingUp,
            currentSong: currentSong,
            backAfterBreak: backAfterBreak,
            stretchesBother: stretchesBother,
            practiceWay: practiceWay,
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String mission,
            required int durationMinutes,
            required int daysPerWeek,
            required String experience,
            required String weakness,
            required String dreamSkill,
            Value<String?> generatedPathName = const Value.absent(),
            Value<String?> generatedSummary = const Value.absent(),
            Value<String?> computedWeights = const Value.absent(),
            Value<int> profileVersion = const Value.absent(),
            Value<String?> guitar = const Value.absent(),
            Value<String?> playedWith = const Value.absent(),
            Value<String?> cleanSkills = const Value.absent(),
            Value<String?> problem = const Value.absent(),
            Value<String?> comingUp = const Value.absent(),
            Value<String?> currentSong = const Value.absent(),
            Value<bool?> backAfterBreak = const Value.absent(),
            Value<bool?> stretchesBother = const Value.absent(),
            Value<String?> practiceWay = const Value.absent(),
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int> rowid = const Value.absent(),
          }) =>
              GuitarDnaProfilesCompanion.insert(
            id: id,
            mission: mission,
            durationMinutes: durationMinutes,
            daysPerWeek: daysPerWeek,
            experience: experience,
            weakness: weakness,
            dreamSkill: dreamSkill,
            generatedPathName: generatedPathName,
            generatedSummary: generatedSummary,
            computedWeights: computedWeights,
            profileVersion: profileVersion,
            guitar: guitar,
            playedWith: playedWith,
            cleanSkills: cleanSkills,
            problem: problem,
            comingUp: comingUp,
            currentSong: currentSong,
            backAfterBreak: backAfterBreak,
            stretchesBother: stretchesBother,
            practiceWay: practiceWay,
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$GuitarDnaProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {profileInspirationsRefs = false,
              profileInspirationTraitsRefs = false,
              profileStylesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (profileInspirationsRefs) db.profileInspirations,
                if (profileInspirationTraitsRefs) db.profileInspirationTraits,
                if (profileStylesRefs) db.profileStyles
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (profileInspirationsRefs)
                    await $_getPrefetchedData<GuitarDnaProfileRow,
                            $GuitarDnaProfilesTable, ProfileInspirationRow>(
                        currentTable: table,
                        referencedTable: $$GuitarDnaProfilesTableReferences
                            ._profileInspirationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GuitarDnaProfilesTableReferences(db, table, p0)
                                .profileInspirationsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.id),
                        typedResults: items),
                  if (profileInspirationTraitsRefs)
                    await $_getPrefetchedData<
                            GuitarDnaProfileRow,
                            $GuitarDnaProfilesTable,
                            ProfileInspirationTraitRow>(
                        currentTable: table,
                        referencedTable: $$GuitarDnaProfilesTableReferences
                            ._profileInspirationTraitsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GuitarDnaProfilesTableReferences(db, table, p0)
                                .profileInspirationTraitsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.id),
                        typedResults: items),
                  if (profileStylesRefs)
                    await $_getPrefetchedData<GuitarDnaProfileRow,
                            $GuitarDnaProfilesTable, ProfileStyleRow>(
                        currentTable: table,
                        referencedTable: $$GuitarDnaProfilesTableReferences
                            ._profileStylesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GuitarDnaProfilesTableReferences(db, table, p0)
                                .profileStylesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$GuitarDnaProfilesTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $GuitarDnaProfilesTable,
    GuitarDnaProfileRow,
    $$GuitarDnaProfilesTableFilterComposer,
    $$GuitarDnaProfilesTableOrderingComposer,
    $$GuitarDnaProfilesTableAnnotationComposer,
    $$GuitarDnaProfilesTableCreateCompanionBuilder,
    $$GuitarDnaProfilesTableUpdateCompanionBuilder,
    (GuitarDnaProfileRow, $$GuitarDnaProfilesTableReferences),
    GuitarDnaProfileRow,
    PrefetchHooks Function(
        {bool profileInspirationsRefs,
        bool profileInspirationTraitsRefs,
        bool profileStylesRefs})>;
typedef $$ProfileInspirationsTableCreateCompanionBuilder
    = ProfileInspirationsCompanion Function({
  required String profileId,
  required String inspirationId,
  Value<String?> customDisplayName,
  required int position,
  Value<int> rowid,
});
typedef $$ProfileInspirationsTableUpdateCompanionBuilder
    = ProfileInspirationsCompanion Function({
  Value<String> profileId,
  Value<String> inspirationId,
  Value<String?> customDisplayName,
  Value<int> position,
  Value<int> rowid,
});

final class $$ProfileInspirationsTableReferences extends BaseReferences<
    _$PracticeDatabase, $ProfileInspirationsTable, ProfileInspirationRow> {
  $$ProfileInspirationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $GuitarDnaProfilesTable _profileIdTable(_$PracticeDatabase db) => db
      .guitarDnaProfiles
      .createAlias('profile_inspirations__profile_id__guitar_dna_profiles__id');

  $$GuitarDnaProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$GuitarDnaProfilesTableTableManager($_db, $_db.guitarDnaProfiles)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ProfileInspirationsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ProfileInspirationsTable> {
  $$ProfileInspirationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get inspirationId => $composableBuilder(
      column: $table.inspirationId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customDisplayName => $composableBuilder(
      column: $table.customDisplayName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  $$GuitarDnaProfilesTableFilterComposer get profileId {
    final $$GuitarDnaProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.guitarDnaProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GuitarDnaProfilesTableFilterComposer(
              $db: $db,
              $table: $db.guitarDnaProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProfileInspirationsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ProfileInspirationsTable> {
  $$ProfileInspirationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get inspirationId => $composableBuilder(
      column: $table.inspirationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customDisplayName => $composableBuilder(
      column: $table.customDisplayName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  $$GuitarDnaProfilesTableOrderingComposer get profileId {
    final $$GuitarDnaProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.guitarDnaProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GuitarDnaProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.guitarDnaProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProfileInspirationsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ProfileInspirationsTable> {
  $$ProfileInspirationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get inspirationId => $composableBuilder(
      column: $table.inspirationId, builder: (column) => column);

  GeneratedColumn<String> get customDisplayName => $composableBuilder(
      column: $table.customDisplayName, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$GuitarDnaProfilesTableAnnotationComposer get profileId {
    final $$GuitarDnaProfilesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.profileId,
            referencedTable: $db.guitarDnaProfiles,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GuitarDnaProfilesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.guitarDnaProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ProfileInspirationsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ProfileInspirationsTable,
    ProfileInspirationRow,
    $$ProfileInspirationsTableFilterComposer,
    $$ProfileInspirationsTableOrderingComposer,
    $$ProfileInspirationsTableAnnotationComposer,
    $$ProfileInspirationsTableCreateCompanionBuilder,
    $$ProfileInspirationsTableUpdateCompanionBuilder,
    (ProfileInspirationRow, $$ProfileInspirationsTableReferences),
    ProfileInspirationRow,
    PrefetchHooks Function({bool profileId})> {
  $$ProfileInspirationsTableTableManager(
      _$PracticeDatabase db, $ProfileInspirationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileInspirationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileInspirationsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileInspirationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> inspirationId = const Value.absent(),
            Value<String?> customDisplayName = const Value.absent(),
            Value<int> position = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfileInspirationsCompanion(
            profileId: profileId,
            inspirationId: inspirationId,
            customDisplayName: customDisplayName,
            position: position,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String inspirationId,
            Value<String?> customDisplayName = const Value.absent(),
            required int position,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfileInspirationsCompanion.insert(
            profileId: profileId,
            inspirationId: inspirationId,
            customDisplayName: customDisplayName,
            position: position,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ProfileInspirationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable: $$ProfileInspirationsTableReferences
                        ._profileIdTable(db),
                    referencedColumn: $$ProfileInspirationsTableReferences
                        ._profileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ProfileInspirationsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ProfileInspirationsTable,
    ProfileInspirationRow,
    $$ProfileInspirationsTableFilterComposer,
    $$ProfileInspirationsTableOrderingComposer,
    $$ProfileInspirationsTableAnnotationComposer,
    $$ProfileInspirationsTableCreateCompanionBuilder,
    $$ProfileInspirationsTableUpdateCompanionBuilder,
    (ProfileInspirationRow, $$ProfileInspirationsTableReferences),
    ProfileInspirationRow,
    PrefetchHooks Function({bool profileId})>;
typedef $$ProfileInspirationTraitsTableCreateCompanionBuilder
    = ProfileInspirationTraitsCompanion Function({
  required String profileId,
  required String inspirationId,
  required String traitId,
  Value<int> rowid,
});
typedef $$ProfileInspirationTraitsTableUpdateCompanionBuilder
    = ProfileInspirationTraitsCompanion Function({
  Value<String> profileId,
  Value<String> inspirationId,
  Value<String> traitId,
  Value<int> rowid,
});

final class $$ProfileInspirationTraitsTableReferences extends BaseReferences<
    _$PracticeDatabase,
    $ProfileInspirationTraitsTable,
    ProfileInspirationTraitRow> {
  $$ProfileInspirationTraitsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $GuitarDnaProfilesTable _profileIdTable(_$PracticeDatabase db) =>
      db.guitarDnaProfiles.createAlias(
          'profile_inspiration_traits__profile_id__guitar_dna_profiles__id');

  $$GuitarDnaProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$GuitarDnaProfilesTableTableManager($_db, $_db.guitarDnaProfiles)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ProfileInspirationTraitsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ProfileInspirationTraitsTable> {
  $$ProfileInspirationTraitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get inspirationId => $composableBuilder(
      column: $table.inspirationId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get traitId => $composableBuilder(
      column: $table.traitId, builder: (column) => ColumnFilters(column));

  $$GuitarDnaProfilesTableFilterComposer get profileId {
    final $$GuitarDnaProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.guitarDnaProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GuitarDnaProfilesTableFilterComposer(
              $db: $db,
              $table: $db.guitarDnaProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProfileInspirationTraitsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ProfileInspirationTraitsTable> {
  $$ProfileInspirationTraitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get inspirationId => $composableBuilder(
      column: $table.inspirationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get traitId => $composableBuilder(
      column: $table.traitId, builder: (column) => ColumnOrderings(column));

  $$GuitarDnaProfilesTableOrderingComposer get profileId {
    final $$GuitarDnaProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.guitarDnaProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GuitarDnaProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.guitarDnaProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProfileInspirationTraitsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ProfileInspirationTraitsTable> {
  $$ProfileInspirationTraitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get inspirationId => $composableBuilder(
      column: $table.inspirationId, builder: (column) => column);

  GeneratedColumn<String> get traitId =>
      $composableBuilder(column: $table.traitId, builder: (column) => column);

  $$GuitarDnaProfilesTableAnnotationComposer get profileId {
    final $$GuitarDnaProfilesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.profileId,
            referencedTable: $db.guitarDnaProfiles,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GuitarDnaProfilesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.guitarDnaProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ProfileInspirationTraitsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ProfileInspirationTraitsTable,
    ProfileInspirationTraitRow,
    $$ProfileInspirationTraitsTableFilterComposer,
    $$ProfileInspirationTraitsTableOrderingComposer,
    $$ProfileInspirationTraitsTableAnnotationComposer,
    $$ProfileInspirationTraitsTableCreateCompanionBuilder,
    $$ProfileInspirationTraitsTableUpdateCompanionBuilder,
    (ProfileInspirationTraitRow, $$ProfileInspirationTraitsTableReferences),
    ProfileInspirationTraitRow,
    PrefetchHooks Function({bool profileId})> {
  $$ProfileInspirationTraitsTableTableManager(
      _$PracticeDatabase db, $ProfileInspirationTraitsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileInspirationTraitsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileInspirationTraitsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileInspirationTraitsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> inspirationId = const Value.absent(),
            Value<String> traitId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfileInspirationTraitsCompanion(
            profileId: profileId,
            inspirationId: inspirationId,
            traitId: traitId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String inspirationId,
            required String traitId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfileInspirationTraitsCompanion.insert(
            profileId: profileId,
            inspirationId: inspirationId,
            traitId: traitId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ProfileInspirationTraitsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable: $$ProfileInspirationTraitsTableReferences
                        ._profileIdTable(db),
                    referencedColumn: $$ProfileInspirationTraitsTableReferences
                        ._profileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ProfileInspirationTraitsTableProcessedTableManager
    = ProcessedTableManager<
        _$PracticeDatabase,
        $ProfileInspirationTraitsTable,
        ProfileInspirationTraitRow,
        $$ProfileInspirationTraitsTableFilterComposer,
        $$ProfileInspirationTraitsTableOrderingComposer,
        $$ProfileInspirationTraitsTableAnnotationComposer,
        $$ProfileInspirationTraitsTableCreateCompanionBuilder,
        $$ProfileInspirationTraitsTableUpdateCompanionBuilder,
        (ProfileInspirationTraitRow, $$ProfileInspirationTraitsTableReferences),
        ProfileInspirationTraitRow,
        PrefetchHooks Function({bool profileId})>;
typedef $$ProfileStylesTableCreateCompanionBuilder = ProfileStylesCompanion
    Function({
  required String profileId,
  required String styleId,
  Value<int> rowid,
});
typedef $$ProfileStylesTableUpdateCompanionBuilder = ProfileStylesCompanion
    Function({
  Value<String> profileId,
  Value<String> styleId,
  Value<int> rowid,
});

final class $$ProfileStylesTableReferences extends BaseReferences<
    _$PracticeDatabase, $ProfileStylesTable, ProfileStyleRow> {
  $$ProfileStylesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $GuitarDnaProfilesTable _profileIdTable(_$PracticeDatabase db) =>
      db.guitarDnaProfiles
          .createAlias('profile_styles__profile_id__guitar_dna_profiles__id');

  $$GuitarDnaProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$GuitarDnaProfilesTableTableManager($_db, $_db.guitarDnaProfiles)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ProfileStylesTableFilterComposer
    extends Composer<_$PracticeDatabase, $ProfileStylesTable> {
  $$ProfileStylesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get styleId => $composableBuilder(
      column: $table.styleId, builder: (column) => ColumnFilters(column));

  $$GuitarDnaProfilesTableFilterComposer get profileId {
    final $$GuitarDnaProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.guitarDnaProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GuitarDnaProfilesTableFilterComposer(
              $db: $db,
              $table: $db.guitarDnaProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProfileStylesTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ProfileStylesTable> {
  $$ProfileStylesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get styleId => $composableBuilder(
      column: $table.styleId, builder: (column) => ColumnOrderings(column));

  $$GuitarDnaProfilesTableOrderingComposer get profileId {
    final $$GuitarDnaProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.guitarDnaProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GuitarDnaProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.guitarDnaProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ProfileStylesTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ProfileStylesTable> {
  $$ProfileStylesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get styleId =>
      $composableBuilder(column: $table.styleId, builder: (column) => column);

  $$GuitarDnaProfilesTableAnnotationComposer get profileId {
    final $$GuitarDnaProfilesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.profileId,
            referencedTable: $db.guitarDnaProfiles,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GuitarDnaProfilesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.guitarDnaProfiles,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$ProfileStylesTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ProfileStylesTable,
    ProfileStyleRow,
    $$ProfileStylesTableFilterComposer,
    $$ProfileStylesTableOrderingComposer,
    $$ProfileStylesTableAnnotationComposer,
    $$ProfileStylesTableCreateCompanionBuilder,
    $$ProfileStylesTableUpdateCompanionBuilder,
    (ProfileStyleRow, $$ProfileStylesTableReferences),
    ProfileStyleRow,
    PrefetchHooks Function({bool profileId})> {
  $$ProfileStylesTableTableManager(
      _$PracticeDatabase db, $ProfileStylesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileStylesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileStylesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileStylesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> styleId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfileStylesCompanion(
            profileId: profileId,
            styleId: styleId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String styleId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProfileStylesCompanion.insert(
            profileId: profileId,
            styleId: styleId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ProfileStylesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable:
                        $$ProfileStylesTableReferences._profileIdTable(db),
                    referencedColumn:
                        $$ProfileStylesTableReferences._profileIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ProfileStylesTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ProfileStylesTable,
    ProfileStyleRow,
    $$ProfileStylesTableFilterComposer,
    $$ProfileStylesTableOrderingComposer,
    $$ProfileStylesTableAnnotationComposer,
    $$ProfileStylesTableCreateCompanionBuilder,
    $$ProfileStylesTableUpdateCompanionBuilder,
    (ProfileStyleRow, $$ProfileStylesTableReferences),
    ProfileStyleRow,
    PrefetchHooks Function({bool profileId})>;
typedef $$PracticeTagsTableCreateCompanionBuilder = PracticeTagsCompanion
    Function({
  required String id,
  required String displayName,
  required String normalizedName,
  Value<int> rowid,
});
typedef $$PracticeTagsTableUpdateCompanionBuilder = PracticeTagsCompanion
    Function({
  Value<String> id,
  Value<String> displayName,
  Value<String> normalizedName,
  Value<int> rowid,
});

final class $$PracticeTagsTableReferences extends BaseReferences<
    _$PracticeDatabase, $PracticeTagsTable, PracticeTagRow> {
  $$PracticeTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExerciseTagsTable, List<ExerciseTagRow>>
      _exerciseTagsRefsTable(_$PracticeDatabase db) =>
          MultiTypedResultKey.fromTable(db.exerciseTags,
              aliasName: 'practice_tags__id__exercise_tags__tag_id');

  $$ExerciseTagsTableProcessedTableManager get exerciseTagsRefs {
    final manager = $$ExerciseTagsTableTableManager($_db, $_db.exerciseTags)
        .filter((f) => f.tagId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_exerciseTagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PracticeTagsTableFilterComposer
    extends Composer<_$PracticeDatabase, $PracticeTagsTable> {
  $$PracticeTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get normalizedName => $composableBuilder(
      column: $table.normalizedName,
      builder: (column) => ColumnFilters(column));

  Expression<bool> exerciseTagsRefs(
      Expression<bool> Function($$ExerciseTagsTableFilterComposer f) f) {
    final $$ExerciseTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.exerciseTags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExerciseTagsTableFilterComposer(
              $db: $db,
              $table: $db.exerciseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PracticeTagsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $PracticeTagsTable> {
  $$PracticeTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get normalizedName => $composableBuilder(
      column: $table.normalizedName,
      builder: (column) => ColumnOrderings(column));
}

class $$PracticeTagsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $PracticeTagsTable> {
  $$PracticeTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
      column: $table.normalizedName, builder: (column) => column);

  Expression<T> exerciseTagsRefs<T extends Object>(
      Expression<T> Function($$ExerciseTagsTableAnnotationComposer a) f) {
    final $$ExerciseTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.exerciseTags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExerciseTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.exerciseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PracticeTagsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $PracticeTagsTable,
    PracticeTagRow,
    $$PracticeTagsTableFilterComposer,
    $$PracticeTagsTableOrderingComposer,
    $$PracticeTagsTableAnnotationComposer,
    $$PracticeTagsTableCreateCompanionBuilder,
    $$PracticeTagsTableUpdateCompanionBuilder,
    (PracticeTagRow, $$PracticeTagsTableReferences),
    PracticeTagRow,
    PrefetchHooks Function({bool exerciseTagsRefs})> {
  $$PracticeTagsTableTableManager(
      _$PracticeDatabase db, $PracticeTagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PracticeTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PracticeTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PracticeTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> normalizedName = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PracticeTagsCompanion(
            id: id,
            displayName: displayName,
            normalizedName: normalizedName,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String displayName,
            required String normalizedName,
            Value<int> rowid = const Value.absent(),
          }) =>
              PracticeTagsCompanion.insert(
            id: id,
            displayName: displayName,
            normalizedName: normalizedName,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PracticeTagsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({exerciseTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (exerciseTagsRefs) db.exerciseTags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (exerciseTagsRefs)
                    await $_getPrefetchedData<PracticeTagRow,
                            $PracticeTagsTable, ExerciseTagRow>(
                        currentTable: table,
                        referencedTable: $$PracticeTagsTableReferences
                            ._exerciseTagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PracticeTagsTableReferences(db, table, p0)
                                .exerciseTagsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.tagId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PracticeTagsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $PracticeTagsTable,
    PracticeTagRow,
    $$PracticeTagsTableFilterComposer,
    $$PracticeTagsTableOrderingComposer,
    $$PracticeTagsTableAnnotationComposer,
    $$PracticeTagsTableCreateCompanionBuilder,
    $$PracticeTagsTableUpdateCompanionBuilder,
    (PracticeTagRow, $$PracticeTagsTableReferences),
    PracticeTagRow,
    PrefetchHooks Function({bool exerciseTagsRefs})>;
typedef $$ExercisesTableCreateCompanionBuilder = ExercisesCompanion Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<int?> progressionStartBpm,
  Value<int?> progressionTargetBpm,
  Value<int?> progressionIncrementBpm,
  Value<int?> progressionCleanAttemptsRequired,
  required String id,
  required String name,
  Value<String?> description,
  Value<String?> instructions,
  Value<int?> defaultBpm,
  Value<int?> targetBpm,
  Value<int?> defaultFocusDurationUs,
  Value<String?> defaultTuningLabel,
  Value<int?> difficulty,
  Value<String?> videoUrl,
  Value<String?> videoLabel,
  Value<int> rowid,
});
typedef $$ExercisesTableUpdateCompanionBuilder = ExercisesCompanion Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<int?> progressionStartBpm,
  Value<int?> progressionTargetBpm,
  Value<int?> progressionIncrementBpm,
  Value<int?> progressionCleanAttemptsRequired,
  Value<String> id,
  Value<String> name,
  Value<String?> description,
  Value<String?> instructions,
  Value<int?> defaultBpm,
  Value<int?> targetBpm,
  Value<int?> defaultFocusDurationUs,
  Value<String?> defaultTuningLabel,
  Value<int?> difficulty,
  Value<String?> videoUrl,
  Value<String?> videoLabel,
  Value<int> rowid,
});

final class $$ExercisesTableReferences
    extends BaseReferences<_$PracticeDatabase, $ExercisesTable, ExerciseRow> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExerciseTagsTable, List<ExerciseTagRow>>
      _exerciseTagsRefsTable(_$PracticeDatabase db) =>
          MultiTypedResultKey.fromTable(db.exerciseTags,
              aliasName: 'exercises__id__exercise_tags__exercise_id');

  $$ExerciseTagsTableProcessedTableManager get exerciseTagsRefs {
    final manager = $$ExerciseTagsTableTableManager($_db, $_db.exerciseTags)
        .filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_exerciseTagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ExerciseTopicsTable, List<ExerciseTopicRow>>
      _exerciseTopicsRefsTable(_$PracticeDatabase db) =>
          MultiTypedResultKey.fromTable(db.exerciseTopics,
              aliasName: 'exercises__id__exercise_topics__exercise_id');

  $$ExerciseTopicsTableProcessedTableManager get exerciseTopicsRefs {
    final manager = $$ExerciseTopicsTableTableManager($_db, $_db.exerciseTopics)
        .filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_exerciseTopicsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$PracticeDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionStartBpm => $composableBuilder(
      column: $table.progressionStartBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionTargetBpm => $composableBuilder(
      column: $table.progressionTargetBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionIncrementBpm => $composableBuilder(
      column: $table.progressionIncrementBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionCleanAttemptsRequired => $composableBuilder(
      column: $table.progressionCleanAttemptsRequired,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultBpm => $composableBuilder(
      column: $table.defaultBpm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetBpm => $composableBuilder(
      column: $table.targetBpm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultFocusDurationUs => $composableBuilder(
      column: $table.defaultFocusDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get defaultTuningLabel => $composableBuilder(
      column: $table.defaultTuningLabel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get videoUrl => $composableBuilder(
      column: $table.videoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get videoLabel => $composableBuilder(
      column: $table.videoLabel, builder: (column) => ColumnFilters(column));

  Expression<bool> exerciseTagsRefs(
      Expression<bool> Function($$ExerciseTagsTableFilterComposer f) f) {
    final $$ExerciseTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.exerciseTags,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExerciseTagsTableFilterComposer(
              $db: $db,
              $table: $db.exerciseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> exerciseTopicsRefs(
      Expression<bool> Function($$ExerciseTopicsTableFilterComposer f) f) {
    final $$ExerciseTopicsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.exerciseTopics,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExerciseTopicsTableFilterComposer(
              $db: $db,
              $table: $db.exerciseTopics,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionStartBpm => $composableBuilder(
      column: $table.progressionStartBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionTargetBpm => $composableBuilder(
      column: $table.progressionTargetBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionIncrementBpm => $composableBuilder(
      column: $table.progressionIncrementBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionCleanAttemptsRequired =>
      $composableBuilder(
          column: $table.progressionCleanAttemptsRequired,
          builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructions => $composableBuilder(
      column: $table.instructions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultBpm => $composableBuilder(
      column: $table.defaultBpm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetBpm => $composableBuilder(
      column: $table.targetBpm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultFocusDurationUs => $composableBuilder(
      column: $table.defaultFocusDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get defaultTuningLabel => $composableBuilder(
      column: $table.defaultTuningLabel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get videoUrl => $composableBuilder(
      column: $table.videoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get videoLabel => $composableBuilder(
      column: $table.videoLabel, builder: (column) => ColumnOrderings(column));
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<int> get progressionStartBpm => $composableBuilder(
      column: $table.progressionStartBpm, builder: (column) => column);

  GeneratedColumn<int> get progressionTargetBpm => $composableBuilder(
      column: $table.progressionTargetBpm, builder: (column) => column);

  GeneratedColumn<int> get progressionIncrementBpm => $composableBuilder(
      column: $table.progressionIncrementBpm, builder: (column) => column);

  GeneratedColumn<int> get progressionCleanAttemptsRequired =>
      $composableBuilder(
          column: $table.progressionCleanAttemptsRequired,
          builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => column);

  GeneratedColumn<int> get defaultBpm => $composableBuilder(
      column: $table.defaultBpm, builder: (column) => column);

  GeneratedColumn<int> get targetBpm =>
      $composableBuilder(column: $table.targetBpm, builder: (column) => column);

  GeneratedColumn<int> get defaultFocusDurationUs => $composableBuilder(
      column: $table.defaultFocusDurationUs, builder: (column) => column);

  GeneratedColumn<String> get defaultTuningLabel => $composableBuilder(
      column: $table.defaultTuningLabel, builder: (column) => column);

  GeneratedColumn<int> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<String> get videoLabel => $composableBuilder(
      column: $table.videoLabel, builder: (column) => column);

  Expression<T> exerciseTagsRefs<T extends Object>(
      Expression<T> Function($$ExerciseTagsTableAnnotationComposer a) f) {
    final $$ExerciseTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.exerciseTags,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExerciseTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.exerciseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> exerciseTopicsRefs<T extends Object>(
      Expression<T> Function($$ExerciseTopicsTableAnnotationComposer a) f) {
    final $$ExerciseTopicsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.exerciseTopics,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExerciseTopicsTableAnnotationComposer(
              $db: $db,
              $table: $db.exerciseTopics,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExercisesTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ExercisesTable,
    ExerciseRow,
    $$ExercisesTableFilterComposer,
    $$ExercisesTableOrderingComposer,
    $$ExercisesTableAnnotationComposer,
    $$ExercisesTableCreateCompanionBuilder,
    $$ExercisesTableUpdateCompanionBuilder,
    (ExerciseRow, $$ExercisesTableReferences),
    ExerciseRow,
    PrefetchHooks Function({bool exerciseTagsRefs, bool exerciseTopicsRefs})> {
  $$ExercisesTableTableManager(_$PracticeDatabase db, $ExercisesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int?> progressionStartBpm = const Value.absent(),
            Value<int?> progressionTargetBpm = const Value.absent(),
            Value<int?> progressionIncrementBpm = const Value.absent(),
            Value<int?> progressionCleanAttemptsRequired = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> instructions = const Value.absent(),
            Value<int?> defaultBpm = const Value.absent(),
            Value<int?> targetBpm = const Value.absent(),
            Value<int?> defaultFocusDurationUs = const Value.absent(),
            Value<String?> defaultTuningLabel = const Value.absent(),
            Value<int?> difficulty = const Value.absent(),
            Value<String?> videoUrl = const Value.absent(),
            Value<String?> videoLabel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExercisesCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            progressionStartBpm: progressionStartBpm,
            progressionTargetBpm: progressionTargetBpm,
            progressionIncrementBpm: progressionIncrementBpm,
            progressionCleanAttemptsRequired: progressionCleanAttemptsRequired,
            id: id,
            name: name,
            description: description,
            instructions: instructions,
            defaultBpm: defaultBpm,
            targetBpm: targetBpm,
            defaultFocusDurationUs: defaultFocusDurationUs,
            defaultTuningLabel: defaultTuningLabel,
            difficulty: difficulty,
            videoUrl: videoUrl,
            videoLabel: videoLabel,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int?> progressionStartBpm = const Value.absent(),
            Value<int?> progressionTargetBpm = const Value.absent(),
            Value<int?> progressionIncrementBpm = const Value.absent(),
            Value<int?> progressionCleanAttemptsRequired = const Value.absent(),
            required String id,
            required String name,
            Value<String?> description = const Value.absent(),
            Value<String?> instructions = const Value.absent(),
            Value<int?> defaultBpm = const Value.absent(),
            Value<int?> targetBpm = const Value.absent(),
            Value<int?> defaultFocusDurationUs = const Value.absent(),
            Value<String?> defaultTuningLabel = const Value.absent(),
            Value<int?> difficulty = const Value.absent(),
            Value<String?> videoUrl = const Value.absent(),
            Value<String?> videoLabel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExercisesCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            progressionStartBpm: progressionStartBpm,
            progressionTargetBpm: progressionTargetBpm,
            progressionIncrementBpm: progressionIncrementBpm,
            progressionCleanAttemptsRequired: progressionCleanAttemptsRequired,
            id: id,
            name: name,
            description: description,
            instructions: instructions,
            defaultBpm: defaultBpm,
            targetBpm: targetBpm,
            defaultFocusDurationUs: defaultFocusDurationUs,
            defaultTuningLabel: defaultTuningLabel,
            difficulty: difficulty,
            videoUrl: videoUrl,
            videoLabel: videoLabel,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExercisesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {exerciseTagsRefs = false, exerciseTopicsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (exerciseTagsRefs) db.exerciseTags,
                if (exerciseTopicsRefs) db.exerciseTopics
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (exerciseTagsRefs)
                    await $_getPrefetchedData<ExerciseRow, $ExercisesTable,
                            ExerciseTagRow>(
                        currentTable: table,
                        referencedTable: $$ExercisesTableReferences
                            ._exerciseTagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ExercisesTableReferences(db, table, p0)
                                .exerciseTagsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.exerciseId == item.id),
                        typedResults: items),
                  if (exerciseTopicsRefs)
                    await $_getPrefetchedData<ExerciseRow, $ExercisesTable,
                            ExerciseTopicRow>(
                        currentTable: table,
                        referencedTable: $$ExercisesTableReferences
                            ._exerciseTopicsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ExercisesTableReferences(db, table, p0)
                                .exerciseTopicsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.exerciseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ExercisesTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ExercisesTable,
    ExerciseRow,
    $$ExercisesTableFilterComposer,
    $$ExercisesTableOrderingComposer,
    $$ExercisesTableAnnotationComposer,
    $$ExercisesTableCreateCompanionBuilder,
    $$ExercisesTableUpdateCompanionBuilder,
    (ExerciseRow, $$ExercisesTableReferences),
    ExerciseRow,
    PrefetchHooks Function({bool exerciseTagsRefs, bool exerciseTopicsRefs})>;
typedef $$ExerciseTagsTableCreateCompanionBuilder = ExerciseTagsCompanion
    Function({
  required String exerciseId,
  required String tagId,
  Value<int> rowid,
});
typedef $$ExerciseTagsTableUpdateCompanionBuilder = ExerciseTagsCompanion
    Function({
  Value<String> exerciseId,
  Value<String> tagId,
  Value<int> rowid,
});

final class $$ExerciseTagsTableReferences extends BaseReferences<
    _$PracticeDatabase, $ExerciseTagsTable, ExerciseTagRow> {
  $$ExerciseTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExercisesTable _exerciseIdTable(_$PracticeDatabase db) =>
      db.exercises.createAlias('exercise_tags__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager($_db, $_db.exercises)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PracticeTagsTable _tagIdTable(_$PracticeDatabase db) =>
      db.practiceTags.createAlias('exercise_tags__tag_id__practice_tags__id');

  $$PracticeTagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<String>('tag_id')!;

    final manager = $$PracticeTagsTableTableManager($_db, $_db.practiceTags)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ExerciseTagsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ExerciseTagsTable> {
  $$ExerciseTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableFilterComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PracticeTagsTableFilterComposer get tagId {
    final $$PracticeTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.practiceTags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTagsTableFilterComposer(
              $db: $db,
              $table: $db.practiceTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExerciseTagsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ExerciseTagsTable> {
  $$ExerciseTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableOrderingComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PracticeTagsTableOrderingComposer get tagId {
    final $$PracticeTagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.practiceTags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTagsTableOrderingComposer(
              $db: $db,
              $table: $db.practiceTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExerciseTagsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ExerciseTagsTable> {
  $$ExerciseTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableAnnotationComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PracticeTagsTableAnnotationComposer get tagId {
    final $$PracticeTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.practiceTags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.practiceTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExerciseTagsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ExerciseTagsTable,
    ExerciseTagRow,
    $$ExerciseTagsTableFilterComposer,
    $$ExerciseTagsTableOrderingComposer,
    $$ExerciseTagsTableAnnotationComposer,
    $$ExerciseTagsTableCreateCompanionBuilder,
    $$ExerciseTagsTableUpdateCompanionBuilder,
    (ExerciseTagRow, $$ExerciseTagsTableReferences),
    ExerciseTagRow,
    PrefetchHooks Function({bool exerciseId, bool tagId})> {
  $$ExerciseTagsTableTableManager(
      _$PracticeDatabase db, $ExerciseTagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> exerciseId = const Value.absent(),
            Value<String> tagId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseTagsCompanion(
            exerciseId: exerciseId,
            tagId: tagId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String exerciseId,
            required String tagId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseTagsCompanion.insert(
            exerciseId: exerciseId,
            tagId: tagId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExerciseTagsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({exerciseId = false, tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (exerciseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.exerciseId,
                    referencedTable:
                        $$ExerciseTagsTableReferences._exerciseIdTable(db),
                    referencedColumn:
                        $$ExerciseTagsTableReferences._exerciseIdTable(db).id,
                  ) as T;
                }
                if (tagId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tagId,
                    referencedTable:
                        $$ExerciseTagsTableReferences._tagIdTable(db),
                    referencedColumn:
                        $$ExerciseTagsTableReferences._tagIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ExerciseTagsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ExerciseTagsTable,
    ExerciseTagRow,
    $$ExerciseTagsTableFilterComposer,
    $$ExerciseTagsTableOrderingComposer,
    $$ExerciseTagsTableAnnotationComposer,
    $$ExerciseTagsTableCreateCompanionBuilder,
    $$ExerciseTagsTableUpdateCompanionBuilder,
    (ExerciseTagRow, $$ExerciseTagsTableReferences),
    ExerciseTagRow,
    PrefetchHooks Function({bool exerciseId, bool tagId})>;
typedef $$ExerciseTopicsTableCreateCompanionBuilder = ExerciseTopicsCompanion
    Function({
  required String exerciseId,
  required String topicId,
  Value<int> rowid,
});
typedef $$ExerciseTopicsTableUpdateCompanionBuilder = ExerciseTopicsCompanion
    Function({
  Value<String> exerciseId,
  Value<String> topicId,
  Value<int> rowid,
});

final class $$ExerciseTopicsTableReferences extends BaseReferences<
    _$PracticeDatabase, $ExerciseTopicsTable, ExerciseTopicRow> {
  $$ExerciseTopicsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ExercisesTable _exerciseIdTable(_$PracticeDatabase db) =>
      db.exercises.createAlias('exercise_topics__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager($_db, $_db.exercises)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ExerciseTopicsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ExerciseTopicsTable> {
  $$ExerciseTopicsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get topicId => $composableBuilder(
      column: $table.topicId, builder: (column) => ColumnFilters(column));

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableFilterComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExerciseTopicsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ExerciseTopicsTable> {
  $$ExerciseTopicsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get topicId => $composableBuilder(
      column: $table.topicId, builder: (column) => ColumnOrderings(column));

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableOrderingComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExerciseTopicsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ExerciseTopicsTable> {
  $$ExerciseTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get topicId =>
      $composableBuilder(column: $table.topicId, builder: (column) => column);

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableAnnotationComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExerciseTopicsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ExerciseTopicsTable,
    ExerciseTopicRow,
    $$ExerciseTopicsTableFilterComposer,
    $$ExerciseTopicsTableOrderingComposer,
    $$ExerciseTopicsTableAnnotationComposer,
    $$ExerciseTopicsTableCreateCompanionBuilder,
    $$ExerciseTopicsTableUpdateCompanionBuilder,
    (ExerciseTopicRow, $$ExerciseTopicsTableReferences),
    ExerciseTopicRow,
    PrefetchHooks Function({bool exerciseId})> {
  $$ExerciseTopicsTableTableManager(
      _$PracticeDatabase db, $ExerciseTopicsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseTopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseTopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseTopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> exerciseId = const Value.absent(),
            Value<String> topicId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseTopicsCompanion(
            exerciseId: exerciseId,
            topicId: topicId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String exerciseId,
            required String topicId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseTopicsCompanion.insert(
            exerciseId: exerciseId,
            topicId: topicId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExerciseTopicsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (exerciseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.exerciseId,
                    referencedTable:
                        $$ExerciseTopicsTableReferences._exerciseIdTable(db),
                    referencedColumn:
                        $$ExerciseTopicsTableReferences._exerciseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ExerciseTopicsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ExerciseTopicsTable,
    ExerciseTopicRow,
    $$ExerciseTopicsTableFilterComposer,
    $$ExerciseTopicsTableOrderingComposer,
    $$ExerciseTopicsTableAnnotationComposer,
    $$ExerciseTopicsTableCreateCompanionBuilder,
    $$ExerciseTopicsTableUpdateCompanionBuilder,
    (ExerciseTopicRow, $$ExerciseTopicsTableReferences),
    ExerciseTopicRow,
    PrefetchHooks Function({bool exerciseId})>;
typedef $$SessionTemplatesTableCreateCompanionBuilder
    = SessionTemplatesCompanion Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  required String id,
  required String name,
  Value<String?> description,
  Value<int> rowid,
});
typedef $$SessionTemplatesTableUpdateCompanionBuilder
    = SessionTemplatesCompanion Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<String> id,
  Value<String> name,
  Value<String?> description,
  Value<int> rowid,
});

class $$SessionTemplatesTableFilterComposer
    extends Composer<_$PracticeDatabase, $SessionTemplatesTable> {
  $$SessionTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));
}

class $$SessionTemplatesTableOrderingComposer
    extends Composer<_$PracticeDatabase, $SessionTemplatesTable> {
  $$SessionTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));
}

class $$SessionTemplatesTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $SessionTemplatesTable> {
  $$SessionTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);
}

class $$SessionTemplatesTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $SessionTemplatesTable,
    SessionTemplateRow,
    $$SessionTemplatesTableFilterComposer,
    $$SessionTemplatesTableOrderingComposer,
    $$SessionTemplatesTableAnnotationComposer,
    $$SessionTemplatesTableCreateCompanionBuilder,
    $$SessionTemplatesTableUpdateCompanionBuilder,
    (
      SessionTemplateRow,
      BaseReferences<_$PracticeDatabase, $SessionTemplatesTable,
          SessionTemplateRow>
    ),
    SessionTemplateRow,
    PrefetchHooks Function()> {
  $$SessionTemplatesTableTableManager(
      _$PracticeDatabase db, $SessionTemplatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SessionTemplatesCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            name: name,
            description: description,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            required String id,
            required String name,
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SessionTemplatesCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            name: name,
            description: description,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SessionTemplatesTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $SessionTemplatesTable,
    SessionTemplateRow,
    $$SessionTemplatesTableFilterComposer,
    $$SessionTemplatesTableOrderingComposer,
    $$SessionTemplatesTableAnnotationComposer,
    $$SessionTemplatesTableCreateCompanionBuilder,
    $$SessionTemplatesTableUpdateCompanionBuilder,
    (
      SessionTemplateRow,
      BaseReferences<_$PracticeDatabase, $SessionTemplatesTable,
          SessionTemplateRow>
    ),
    SessionTemplateRow,
    PrefetchHooks Function()>;
typedef $$SectionTemplatesTableCreateCompanionBuilder
    = SectionTemplatesCompanion Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  required String id,
  required String sessionTemplateId,
  required String name,
  required int plannedDurationUs,
  required int position,
  Value<String?> description,
  Value<String?> notes,
  Value<String?> catalogCategoryId,
  Value<String?> catalogTopicId,
  Value<int> rowid,
});
typedef $$SectionTemplatesTableUpdateCompanionBuilder
    = SectionTemplatesCompanion Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<String> id,
  Value<String> sessionTemplateId,
  Value<String> name,
  Value<int> plannedDurationUs,
  Value<int> position,
  Value<String?> description,
  Value<String?> notes,
  Value<String?> catalogCategoryId,
  Value<String?> catalogTopicId,
  Value<int> rowid,
});

class $$SectionTemplatesTableFilterComposer
    extends Composer<_$PracticeDatabase, $SectionTemplatesTable> {
  $$SectionTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sessionTemplateId => $composableBuilder(
      column: $table.sessionTemplateId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get catalogCategoryId => $composableBuilder(
      column: $table.catalogCategoryId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get catalogTopicId => $composableBuilder(
      column: $table.catalogTopicId,
      builder: (column) => ColumnFilters(column));
}

class $$SectionTemplatesTableOrderingComposer
    extends Composer<_$PracticeDatabase, $SectionTemplatesTable> {
  $$SectionTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sessionTemplateId => $composableBuilder(
      column: $table.sessionTemplateId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get catalogCategoryId => $composableBuilder(
      column: $table.catalogCategoryId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get catalogTopicId => $composableBuilder(
      column: $table.catalogTopicId,
      builder: (column) => ColumnOrderings(column));
}

class $$SectionTemplatesTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $SectionTemplatesTable> {
  $$SectionTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionTemplateId => $composableBuilder(
      column: $table.sessionTemplateId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get catalogCategoryId => $composableBuilder(
      column: $table.catalogCategoryId, builder: (column) => column);

  GeneratedColumn<String> get catalogTopicId => $composableBuilder(
      column: $table.catalogTopicId, builder: (column) => column);
}

class $$SectionTemplatesTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $SectionTemplatesTable,
    SectionTemplateRow,
    $$SectionTemplatesTableFilterComposer,
    $$SectionTemplatesTableOrderingComposer,
    $$SectionTemplatesTableAnnotationComposer,
    $$SectionTemplatesTableCreateCompanionBuilder,
    $$SectionTemplatesTableUpdateCompanionBuilder,
    (
      SectionTemplateRow,
      BaseReferences<_$PracticeDatabase, $SectionTemplatesTable,
          SectionTemplateRow>
    ),
    SectionTemplateRow,
    PrefetchHooks Function()> {
  $$SectionTemplatesTableTableManager(
      _$PracticeDatabase db, $SectionTemplatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SectionTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SectionTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SectionTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> sessionTemplateId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> plannedDurationUs = const Value.absent(),
            Value<int> position = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> catalogCategoryId = const Value.absent(),
            Value<String?> catalogTopicId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SectionTemplatesCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            sessionTemplateId: sessionTemplateId,
            name: name,
            plannedDurationUs: plannedDurationUs,
            position: position,
            description: description,
            notes: notes,
            catalogCategoryId: catalogCategoryId,
            catalogTopicId: catalogTopicId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            required String id,
            required String sessionTemplateId,
            required String name,
            required int plannedDurationUs,
            required int position,
            Value<String?> description = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> catalogCategoryId = const Value.absent(),
            Value<String?> catalogTopicId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SectionTemplatesCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            sessionTemplateId: sessionTemplateId,
            name: name,
            plannedDurationUs: plannedDurationUs,
            position: position,
            description: description,
            notes: notes,
            catalogCategoryId: catalogCategoryId,
            catalogTopicId: catalogTopicId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SectionTemplatesTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $SectionTemplatesTable,
    SectionTemplateRow,
    $$SectionTemplatesTableFilterComposer,
    $$SectionTemplatesTableOrderingComposer,
    $$SectionTemplatesTableAnnotationComposer,
    $$SectionTemplatesTableCreateCompanionBuilder,
    $$SectionTemplatesTableUpdateCompanionBuilder,
    (
      SectionTemplateRow,
      BaseReferences<_$PracticeDatabase, $SectionTemplatesTable,
          SectionTemplateRow>
    ),
    SectionTemplateRow,
    PrefetchHooks Function()>;
typedef $$ExerciseSlotsTableCreateCompanionBuilder = ExerciseSlotsCompanion
    Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<int?> progressionStartBpm,
  Value<int?> progressionTargetBpm,
  Value<int?> progressionIncrementBpm,
  Value<int?> progressionCleanAttemptsRequired,
  required String id,
  required String sectionTemplateId,
  required String exerciseId,
  required int position,
  Value<int?> bpmOverride,
  Value<int?> targetBpmOverride,
  Value<int?> focusTargetDurationUs,
  Value<String?> tuningOverride,
  Value<int> rowid,
});
typedef $$ExerciseSlotsTableUpdateCompanionBuilder = ExerciseSlotsCompanion
    Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<int?> progressionStartBpm,
  Value<int?> progressionTargetBpm,
  Value<int?> progressionIncrementBpm,
  Value<int?> progressionCleanAttemptsRequired,
  Value<String> id,
  Value<String> sectionTemplateId,
  Value<String> exerciseId,
  Value<int> position,
  Value<int?> bpmOverride,
  Value<int?> targetBpmOverride,
  Value<int?> focusTargetDurationUs,
  Value<String?> tuningOverride,
  Value<int> rowid,
});

class $$ExerciseSlotsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ExerciseSlotsTable> {
  $$ExerciseSlotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionStartBpm => $composableBuilder(
      column: $table.progressionStartBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionTargetBpm => $composableBuilder(
      column: $table.progressionTargetBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionIncrementBpm => $composableBuilder(
      column: $table.progressionIncrementBpm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progressionCleanAttemptsRequired => $composableBuilder(
      column: $table.progressionCleanAttemptsRequired,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionTemplateId => $composableBuilder(
      column: $table.sectionTemplateId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bpmOverride => $composableBuilder(
      column: $table.bpmOverride, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetBpmOverride => $composableBuilder(
      column: $table.targetBpmOverride,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get focusTargetDurationUs => $composableBuilder(
      column: $table.focusTargetDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tuningOverride => $composableBuilder(
      column: $table.tuningOverride,
      builder: (column) => ColumnFilters(column));
}

class $$ExerciseSlotsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ExerciseSlotsTable> {
  $$ExerciseSlotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionStartBpm => $composableBuilder(
      column: $table.progressionStartBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionTargetBpm => $composableBuilder(
      column: $table.progressionTargetBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionIncrementBpm => $composableBuilder(
      column: $table.progressionIncrementBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progressionCleanAttemptsRequired =>
      $composableBuilder(
          column: $table.progressionCleanAttemptsRequired,
          builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionTemplateId => $composableBuilder(
      column: $table.sectionTemplateId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bpmOverride => $composableBuilder(
      column: $table.bpmOverride, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetBpmOverride => $composableBuilder(
      column: $table.targetBpmOverride,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get focusTargetDurationUs => $composableBuilder(
      column: $table.focusTargetDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tuningOverride => $composableBuilder(
      column: $table.tuningOverride,
      builder: (column) => ColumnOrderings(column));
}

class $$ExerciseSlotsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ExerciseSlotsTable> {
  $$ExerciseSlotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<int> get progressionStartBpm => $composableBuilder(
      column: $table.progressionStartBpm, builder: (column) => column);

  GeneratedColumn<int> get progressionTargetBpm => $composableBuilder(
      column: $table.progressionTargetBpm, builder: (column) => column);

  GeneratedColumn<int> get progressionIncrementBpm => $composableBuilder(
      column: $table.progressionIncrementBpm, builder: (column) => column);

  GeneratedColumn<int> get progressionCleanAttemptsRequired =>
      $composableBuilder(
          column: $table.progressionCleanAttemptsRequired,
          builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sectionTemplateId => $composableBuilder(
      column: $table.sectionTemplateId, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get bpmOverride => $composableBuilder(
      column: $table.bpmOverride, builder: (column) => column);

  GeneratedColumn<int> get targetBpmOverride => $composableBuilder(
      column: $table.targetBpmOverride, builder: (column) => column);

  GeneratedColumn<int> get focusTargetDurationUs => $composableBuilder(
      column: $table.focusTargetDurationUs, builder: (column) => column);

  GeneratedColumn<String> get tuningOverride => $composableBuilder(
      column: $table.tuningOverride, builder: (column) => column);
}

class $$ExerciseSlotsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ExerciseSlotsTable,
    ExerciseSlotRow,
    $$ExerciseSlotsTableFilterComposer,
    $$ExerciseSlotsTableOrderingComposer,
    $$ExerciseSlotsTableAnnotationComposer,
    $$ExerciseSlotsTableCreateCompanionBuilder,
    $$ExerciseSlotsTableUpdateCompanionBuilder,
    (
      ExerciseSlotRow,
      BaseReferences<_$PracticeDatabase, $ExerciseSlotsTable, ExerciseSlotRow>
    ),
    ExerciseSlotRow,
    PrefetchHooks Function()> {
  $$ExerciseSlotsTableTableManager(
      _$PracticeDatabase db, $ExerciseSlotsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseSlotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseSlotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseSlotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int?> progressionStartBpm = const Value.absent(),
            Value<int?> progressionTargetBpm = const Value.absent(),
            Value<int?> progressionIncrementBpm = const Value.absent(),
            Value<int?> progressionCleanAttemptsRequired = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> sectionTemplateId = const Value.absent(),
            Value<String> exerciseId = const Value.absent(),
            Value<int> position = const Value.absent(),
            Value<int?> bpmOverride = const Value.absent(),
            Value<int?> targetBpmOverride = const Value.absent(),
            Value<int?> focusTargetDurationUs = const Value.absent(),
            Value<String?> tuningOverride = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseSlotsCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            progressionStartBpm: progressionStartBpm,
            progressionTargetBpm: progressionTargetBpm,
            progressionIncrementBpm: progressionIncrementBpm,
            progressionCleanAttemptsRequired: progressionCleanAttemptsRequired,
            id: id,
            sectionTemplateId: sectionTemplateId,
            exerciseId: exerciseId,
            position: position,
            bpmOverride: bpmOverride,
            targetBpmOverride: targetBpmOverride,
            focusTargetDurationUs: focusTargetDurationUs,
            tuningOverride: tuningOverride,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<int?> progressionStartBpm = const Value.absent(),
            Value<int?> progressionTargetBpm = const Value.absent(),
            Value<int?> progressionIncrementBpm = const Value.absent(),
            Value<int?> progressionCleanAttemptsRequired = const Value.absent(),
            required String id,
            required String sectionTemplateId,
            required String exerciseId,
            required int position,
            Value<int?> bpmOverride = const Value.absent(),
            Value<int?> targetBpmOverride = const Value.absent(),
            Value<int?> focusTargetDurationUs = const Value.absent(),
            Value<String?> tuningOverride = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseSlotsCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            progressionStartBpm: progressionStartBpm,
            progressionTargetBpm: progressionTargetBpm,
            progressionIncrementBpm: progressionIncrementBpm,
            progressionCleanAttemptsRequired: progressionCleanAttemptsRequired,
            id: id,
            sectionTemplateId: sectionTemplateId,
            exerciseId: exerciseId,
            position: position,
            bpmOverride: bpmOverride,
            targetBpmOverride: targetBpmOverride,
            focusTargetDurationUs: focusTargetDurationUs,
            tuningOverride: tuningOverride,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ExerciseSlotsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ExerciseSlotsTable,
    ExerciseSlotRow,
    $$ExerciseSlotsTableFilterComposer,
    $$ExerciseSlotsTableOrderingComposer,
    $$ExerciseSlotsTableAnnotationComposer,
    $$ExerciseSlotsTableCreateCompanionBuilder,
    $$ExerciseSlotsTableUpdateCompanionBuilder,
    (
      ExerciseSlotRow,
      BaseReferences<_$PracticeDatabase, $ExerciseSlotsTable, ExerciseSlotRow>
    ),
    ExerciseSlotRow,
    PrefetchHooks Function()>;
typedef $$SessionRunsTableCreateCompanionBuilder = SessionRunsCompanion
    Function({
  required String id,
  Value<String?> templateId,
  required String templateNameSnapshot,
  required int startedAtUtc,
  required int endedAtUtc,
  required int practiceLocalDate,
  required int timezoneOffsetMinutes,
  required int plannedDurationUs,
  required int activeDurationUs,
  required int pausedDurationUs,
  required String completionStatus,
  Value<int> rowid,
});
typedef $$SessionRunsTableUpdateCompanionBuilder = SessionRunsCompanion
    Function({
  Value<String> id,
  Value<String?> templateId,
  Value<String> templateNameSnapshot,
  Value<int> startedAtUtc,
  Value<int> endedAtUtc,
  Value<int> practiceLocalDate,
  Value<int> timezoneOffsetMinutes,
  Value<int> plannedDurationUs,
  Value<int> activeDurationUs,
  Value<int> pausedDurationUs,
  Value<String> completionStatus,
  Value<int> rowid,
});

class $$SessionRunsTableFilterComposer
    extends Composer<_$PracticeDatabase, $SessionRunsTable> {
  $$SessionRunsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get templateId => $composableBuilder(
      column: $table.templateId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get templateNameSnapshot => $composableBuilder(
      column: $table.templateNameSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get practiceLocalDate => $composableBuilder(
      column: $table.practiceLocalDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get timezoneOffsetMinutes => $composableBuilder(
      column: $table.timezoneOffsetMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get completionStatus => $composableBuilder(
      column: $table.completionStatus,
      builder: (column) => ColumnFilters(column));
}

class $$SessionRunsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $SessionRunsTable> {
  $$SessionRunsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get templateId => $composableBuilder(
      column: $table.templateId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get templateNameSnapshot => $composableBuilder(
      column: $table.templateNameSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get practiceLocalDate => $composableBuilder(
      column: $table.practiceLocalDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get timezoneOffsetMinutes => $composableBuilder(
      column: $table.timezoneOffsetMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get completionStatus => $composableBuilder(
      column: $table.completionStatus,
      builder: (column) => ColumnOrderings(column));
}

class $$SessionRunsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $SessionRunsTable> {
  $$SessionRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
      column: $table.templateId, builder: (column) => column);

  GeneratedColumn<String> get templateNameSnapshot => $composableBuilder(
      column: $table.templateNameSnapshot, builder: (column) => column);

  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get practiceLocalDate => $composableBuilder(
      column: $table.practiceLocalDate, builder: (column) => column);

  GeneratedColumn<int> get timezoneOffsetMinutes => $composableBuilder(
      column: $table.timezoneOffsetMinutes, builder: (column) => column);

  GeneratedColumn<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs, builder: (column) => column);

  GeneratedColumn<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs, builder: (column) => column);

  GeneratedColumn<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs, builder: (column) => column);

  GeneratedColumn<String> get completionStatus => $composableBuilder(
      column: $table.completionStatus, builder: (column) => column);
}

class $$SessionRunsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $SessionRunsTable,
    SessionRunRow,
    $$SessionRunsTableFilterComposer,
    $$SessionRunsTableOrderingComposer,
    $$SessionRunsTableAnnotationComposer,
    $$SessionRunsTableCreateCompanionBuilder,
    $$SessionRunsTableUpdateCompanionBuilder,
    (
      SessionRunRow,
      BaseReferences<_$PracticeDatabase, $SessionRunsTable, SessionRunRow>
    ),
    SessionRunRow,
    PrefetchHooks Function()> {
  $$SessionRunsTableTableManager(_$PracticeDatabase db, $SessionRunsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> templateId = const Value.absent(),
            Value<String> templateNameSnapshot = const Value.absent(),
            Value<int> startedAtUtc = const Value.absent(),
            Value<int> endedAtUtc = const Value.absent(),
            Value<int> practiceLocalDate = const Value.absent(),
            Value<int> timezoneOffsetMinutes = const Value.absent(),
            Value<int> plannedDurationUs = const Value.absent(),
            Value<int> activeDurationUs = const Value.absent(),
            Value<int> pausedDurationUs = const Value.absent(),
            Value<String> completionStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SessionRunsCompanion(
            id: id,
            templateId: templateId,
            templateNameSnapshot: templateNameSnapshot,
            startedAtUtc: startedAtUtc,
            endedAtUtc: endedAtUtc,
            practiceLocalDate: practiceLocalDate,
            timezoneOffsetMinutes: timezoneOffsetMinutes,
            plannedDurationUs: plannedDurationUs,
            activeDurationUs: activeDurationUs,
            pausedDurationUs: pausedDurationUs,
            completionStatus: completionStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> templateId = const Value.absent(),
            required String templateNameSnapshot,
            required int startedAtUtc,
            required int endedAtUtc,
            required int practiceLocalDate,
            required int timezoneOffsetMinutes,
            required int plannedDurationUs,
            required int activeDurationUs,
            required int pausedDurationUs,
            required String completionStatus,
            Value<int> rowid = const Value.absent(),
          }) =>
              SessionRunsCompanion.insert(
            id: id,
            templateId: templateId,
            templateNameSnapshot: templateNameSnapshot,
            startedAtUtc: startedAtUtc,
            endedAtUtc: endedAtUtc,
            practiceLocalDate: practiceLocalDate,
            timezoneOffsetMinutes: timezoneOffsetMinutes,
            plannedDurationUs: plannedDurationUs,
            activeDurationUs: activeDurationUs,
            pausedDurationUs: pausedDurationUs,
            completionStatus: completionStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SessionRunsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $SessionRunsTable,
    SessionRunRow,
    $$SessionRunsTableFilterComposer,
    $$SessionRunsTableOrderingComposer,
    $$SessionRunsTableAnnotationComposer,
    $$SessionRunsTableCreateCompanionBuilder,
    $$SessionRunsTableUpdateCompanionBuilder,
    (
      SessionRunRow,
      BaseReferences<_$PracticeDatabase, $SessionRunsTable, SessionRunRow>
    ),
    SessionRunRow,
    PrefetchHooks Function()>;
typedef $$SectionRunsTableCreateCompanionBuilder = SectionRunsCompanion
    Function({
  required String id,
  required String sessionRunId,
  Value<String?> sectionTemplateId,
  required String sectionNameSnapshot,
  required int position,
  required int plannedDurationUs,
  required int activeDurationUs,
  required int pausedDurationUs,
  required String status,
  Value<int> rowid,
});
typedef $$SectionRunsTableUpdateCompanionBuilder = SectionRunsCompanion
    Function({
  Value<String> id,
  Value<String> sessionRunId,
  Value<String?> sectionTemplateId,
  Value<String> sectionNameSnapshot,
  Value<int> position,
  Value<int> plannedDurationUs,
  Value<int> activeDurationUs,
  Value<int> pausedDurationUs,
  Value<String> status,
  Value<int> rowid,
});

class $$SectionRunsTableFilterComposer
    extends Composer<_$PracticeDatabase, $SectionRunsTable> {
  $$SectionRunsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionTemplateId => $composableBuilder(
      column: $table.sectionTemplateId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionNameSnapshot => $composableBuilder(
      column: $table.sectionNameSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$SectionRunsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $SectionRunsTable> {
  $$SectionRunsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionTemplateId => $composableBuilder(
      column: $table.sectionTemplateId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionNameSnapshot => $composableBuilder(
      column: $table.sectionNameSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$SectionRunsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $SectionRunsTable> {
  $$SectionRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => column);

  GeneratedColumn<String> get sectionTemplateId => $composableBuilder(
      column: $table.sectionTemplateId, builder: (column) => column);

  GeneratedColumn<String> get sectionNameSnapshot => $composableBuilder(
      column: $table.sectionNameSnapshot, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get plannedDurationUs => $composableBuilder(
      column: $table.plannedDurationUs, builder: (column) => column);

  GeneratedColumn<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs, builder: (column) => column);

  GeneratedColumn<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$SectionRunsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $SectionRunsTable,
    SectionRunRow,
    $$SectionRunsTableFilterComposer,
    $$SectionRunsTableOrderingComposer,
    $$SectionRunsTableAnnotationComposer,
    $$SectionRunsTableCreateCompanionBuilder,
    $$SectionRunsTableUpdateCompanionBuilder,
    (
      SectionRunRow,
      BaseReferences<_$PracticeDatabase, $SectionRunsTable, SectionRunRow>
    ),
    SectionRunRow,
    PrefetchHooks Function()> {
  $$SectionRunsTableTableManager(_$PracticeDatabase db, $SectionRunsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SectionRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SectionRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SectionRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> sessionRunId = const Value.absent(),
            Value<String?> sectionTemplateId = const Value.absent(),
            Value<String> sectionNameSnapshot = const Value.absent(),
            Value<int> position = const Value.absent(),
            Value<int> plannedDurationUs = const Value.absent(),
            Value<int> activeDurationUs = const Value.absent(),
            Value<int> pausedDurationUs = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SectionRunsCompanion(
            id: id,
            sessionRunId: sessionRunId,
            sectionTemplateId: sectionTemplateId,
            sectionNameSnapshot: sectionNameSnapshot,
            position: position,
            plannedDurationUs: plannedDurationUs,
            activeDurationUs: activeDurationUs,
            pausedDurationUs: pausedDurationUs,
            status: status,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String sessionRunId,
            Value<String?> sectionTemplateId = const Value.absent(),
            required String sectionNameSnapshot,
            required int position,
            required int plannedDurationUs,
            required int activeDurationUs,
            required int pausedDurationUs,
            required String status,
            Value<int> rowid = const Value.absent(),
          }) =>
              SectionRunsCompanion.insert(
            id: id,
            sessionRunId: sessionRunId,
            sectionTemplateId: sectionTemplateId,
            sectionNameSnapshot: sectionNameSnapshot,
            position: position,
            plannedDurationUs: plannedDurationUs,
            activeDurationUs: activeDurationUs,
            pausedDurationUs: pausedDurationUs,
            status: status,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SectionRunsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $SectionRunsTable,
    SectionRunRow,
    $$SectionRunsTableFilterComposer,
    $$SectionRunsTableOrderingComposer,
    $$SectionRunsTableAnnotationComposer,
    $$SectionRunsTableCreateCompanionBuilder,
    $$SectionRunsTableUpdateCompanionBuilder,
    (
      SectionRunRow,
      BaseReferences<_$PracticeDatabase, $SectionRunsTable, SectionRunRow>
    ),
    SectionRunRow,
    PrefetchHooks Function()>;
typedef $$ExerciseAttemptsTableCreateCompanionBuilder
    = ExerciseAttemptsCompanion Function({
  required String id,
  required String sessionRunId,
  required String sectionRunId,
  Value<String?> exerciseId,
  Value<String?> exerciseSlotId,
  required String exerciseNameSnapshot,
  Value<int?> targetDurationUs,
  required int activeDurationUs,
  required int pausedDurationUs,
  Value<int?> bpmUsed,
  Value<int?> targetBpm,
  Value<String?> tuningSnapshot,
  required int startedAtUtc,
  required int endedAtUtc,
  Value<int> rowid,
});
typedef $$ExerciseAttemptsTableUpdateCompanionBuilder
    = ExerciseAttemptsCompanion Function({
  Value<String> id,
  Value<String> sessionRunId,
  Value<String> sectionRunId,
  Value<String?> exerciseId,
  Value<String?> exerciseSlotId,
  Value<String> exerciseNameSnapshot,
  Value<int?> targetDurationUs,
  Value<int> activeDurationUs,
  Value<int> pausedDurationUs,
  Value<int?> bpmUsed,
  Value<int?> targetBpm,
  Value<String?> tuningSnapshot,
  Value<int> startedAtUtc,
  Value<int> endedAtUtc,
  Value<int> rowid,
});

class $$ExerciseAttemptsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ExerciseAttemptsTable> {
  $$ExerciseAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionRunId => $composableBuilder(
      column: $table.sectionRunId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseSlotId => $composableBuilder(
      column: $table.exerciseSlotId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseNameSnapshot => $composableBuilder(
      column: $table.exerciseNameSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetDurationUs => $composableBuilder(
      column: $table.targetDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bpmUsed => $composableBuilder(
      column: $table.bpmUsed, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetBpm => $composableBuilder(
      column: $table.targetBpm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tuningSnapshot => $composableBuilder(
      column: $table.tuningSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => ColumnFilters(column));
}

class $$ExerciseAttemptsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ExerciseAttemptsTable> {
  $$ExerciseAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionRunId => $composableBuilder(
      column: $table.sectionRunId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseSlotId => $composableBuilder(
      column: $table.exerciseSlotId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseNameSnapshot => $composableBuilder(
      column: $table.exerciseNameSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetDurationUs => $composableBuilder(
      column: $table.targetDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bpmUsed => $composableBuilder(
      column: $table.bpmUsed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetBpm => $composableBuilder(
      column: $table.targetBpm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tuningSnapshot => $composableBuilder(
      column: $table.tuningSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => ColumnOrderings(column));
}

class $$ExerciseAttemptsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ExerciseAttemptsTable> {
  $$ExerciseAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => column);

  GeneratedColumn<String> get sectionRunId => $composableBuilder(
      column: $table.sectionRunId, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => column);

  GeneratedColumn<String> get exerciseSlotId => $composableBuilder(
      column: $table.exerciseSlotId, builder: (column) => column);

  GeneratedColumn<String> get exerciseNameSnapshot => $composableBuilder(
      column: $table.exerciseNameSnapshot, builder: (column) => column);

  GeneratedColumn<int> get targetDurationUs => $composableBuilder(
      column: $table.targetDurationUs, builder: (column) => column);

  GeneratedColumn<int> get activeDurationUs => $composableBuilder(
      column: $table.activeDurationUs, builder: (column) => column);

  GeneratedColumn<int> get pausedDurationUs => $composableBuilder(
      column: $table.pausedDurationUs, builder: (column) => column);

  GeneratedColumn<int> get bpmUsed =>
      $composableBuilder(column: $table.bpmUsed, builder: (column) => column);

  GeneratedColumn<int> get targetBpm =>
      $composableBuilder(column: $table.targetBpm, builder: (column) => column);

  GeneratedColumn<String> get tuningSnapshot => $composableBuilder(
      column: $table.tuningSnapshot, builder: (column) => column);

  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
      column: $table.startedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get endedAtUtc => $composableBuilder(
      column: $table.endedAtUtc, builder: (column) => column);
}

class $$ExerciseAttemptsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ExerciseAttemptsTable,
    ExerciseAttemptRow,
    $$ExerciseAttemptsTableFilterComposer,
    $$ExerciseAttemptsTableOrderingComposer,
    $$ExerciseAttemptsTableAnnotationComposer,
    $$ExerciseAttemptsTableCreateCompanionBuilder,
    $$ExerciseAttemptsTableUpdateCompanionBuilder,
    (
      ExerciseAttemptRow,
      BaseReferences<_$PracticeDatabase, $ExerciseAttemptsTable,
          ExerciseAttemptRow>
    ),
    ExerciseAttemptRow,
    PrefetchHooks Function()> {
  $$ExerciseAttemptsTableTableManager(
      _$PracticeDatabase db, $ExerciseAttemptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> sessionRunId = const Value.absent(),
            Value<String> sectionRunId = const Value.absent(),
            Value<String?> exerciseId = const Value.absent(),
            Value<String?> exerciseSlotId = const Value.absent(),
            Value<String> exerciseNameSnapshot = const Value.absent(),
            Value<int?> targetDurationUs = const Value.absent(),
            Value<int> activeDurationUs = const Value.absent(),
            Value<int> pausedDurationUs = const Value.absent(),
            Value<int?> bpmUsed = const Value.absent(),
            Value<int?> targetBpm = const Value.absent(),
            Value<String?> tuningSnapshot = const Value.absent(),
            Value<int> startedAtUtc = const Value.absent(),
            Value<int> endedAtUtc = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseAttemptsCompanion(
            id: id,
            sessionRunId: sessionRunId,
            sectionRunId: sectionRunId,
            exerciseId: exerciseId,
            exerciseSlotId: exerciseSlotId,
            exerciseNameSnapshot: exerciseNameSnapshot,
            targetDurationUs: targetDurationUs,
            activeDurationUs: activeDurationUs,
            pausedDurationUs: pausedDurationUs,
            bpmUsed: bpmUsed,
            targetBpm: targetBpm,
            tuningSnapshot: tuningSnapshot,
            startedAtUtc: startedAtUtc,
            endedAtUtc: endedAtUtc,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String sessionRunId,
            required String sectionRunId,
            Value<String?> exerciseId = const Value.absent(),
            Value<String?> exerciseSlotId = const Value.absent(),
            required String exerciseNameSnapshot,
            Value<int?> targetDurationUs = const Value.absent(),
            required int activeDurationUs,
            required int pausedDurationUs,
            Value<int?> bpmUsed = const Value.absent(),
            Value<int?> targetBpm = const Value.absent(),
            Value<String?> tuningSnapshot = const Value.absent(),
            required int startedAtUtc,
            required int endedAtUtc,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseAttemptsCompanion.insert(
            id: id,
            sessionRunId: sessionRunId,
            sectionRunId: sectionRunId,
            exerciseId: exerciseId,
            exerciseSlotId: exerciseSlotId,
            exerciseNameSnapshot: exerciseNameSnapshot,
            targetDurationUs: targetDurationUs,
            activeDurationUs: activeDurationUs,
            pausedDurationUs: pausedDurationUs,
            bpmUsed: bpmUsed,
            targetBpm: targetBpm,
            tuningSnapshot: tuningSnapshot,
            startedAtUtc: startedAtUtc,
            endedAtUtc: endedAtUtc,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ExerciseAttemptsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ExerciseAttemptsTable,
    ExerciseAttemptRow,
    $$ExerciseAttemptsTableFilterComposer,
    $$ExerciseAttemptsTableOrderingComposer,
    $$ExerciseAttemptsTableAnnotationComposer,
    $$ExerciseAttemptsTableCreateCompanionBuilder,
    $$ExerciseAttemptsTableUpdateCompanionBuilder,
    (
      ExerciseAttemptRow,
      BaseReferences<_$PracticeDatabase, $ExerciseAttemptsTable,
          ExerciseAttemptRow>
    ),
    ExerciseAttemptRow,
    PrefetchHooks Function()>;
typedef $$SessionNotesTableCreateCompanionBuilder = SessionNotesCompanion
    Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  required String id,
  required String sessionRunId,
  required String body,
  Value<int> rowid,
});
typedef $$SessionNotesTableUpdateCompanionBuilder = SessionNotesCompanion
    Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<String> id,
  Value<String> sessionRunId,
  Value<String> body,
  Value<int> rowid,
});

class $$SessionNotesTableFilterComposer
    extends Composer<_$PracticeDatabase, $SessionNotesTable> {
  $$SessionNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));
}

class $$SessionNotesTableOrderingComposer
    extends Composer<_$PracticeDatabase, $SessionNotesTable> {
  $$SessionNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));
}

class $$SessionNotesTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $SessionNotesTable> {
  $$SessionNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$SessionNotesTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $SessionNotesTable,
    SessionNoteRow,
    $$SessionNotesTableFilterComposer,
    $$SessionNotesTableOrderingComposer,
    $$SessionNotesTableAnnotationComposer,
    $$SessionNotesTableCreateCompanionBuilder,
    $$SessionNotesTableUpdateCompanionBuilder,
    (
      SessionNoteRow,
      BaseReferences<_$PracticeDatabase, $SessionNotesTable, SessionNoteRow>
    ),
    SessionNoteRow,
    PrefetchHooks Function()> {
  $$SessionNotesTableTableManager(
      _$PracticeDatabase db, $SessionNotesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> sessionRunId = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SessionNotesCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            sessionRunId: sessionRunId,
            body: body,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            required String id,
            required String sessionRunId,
            required String body,
            Value<int> rowid = const Value.absent(),
          }) =>
              SessionNotesCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            sessionRunId: sessionRunId,
            body: body,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SessionNotesTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $SessionNotesTable,
    SessionNoteRow,
    $$SessionNotesTableFilterComposer,
    $$SessionNotesTableOrderingComposer,
    $$SessionNotesTableAnnotationComposer,
    $$SessionNotesTableCreateCompanionBuilder,
    $$SessionNotesTableUpdateCompanionBuilder,
    (
      SessionNoteRow,
      BaseReferences<_$PracticeDatabase, $SessionNotesTable, SessionNoteRow>
    ),
    SessionNoteRow,
    PrefetchHooks Function()>;
typedef $$PracticeDetailsTableCreateCompanionBuilder = PracticeDetailsCompanion
    Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  required String id,
  required String exerciseAttemptId,
  required String body,
  Value<int> rowid,
});
typedef $$PracticeDetailsTableUpdateCompanionBuilder = PracticeDetailsCompanion
    Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<String> id,
  Value<String> exerciseAttemptId,
  Value<String> body,
  Value<int> rowid,
});

class $$PracticeDetailsTableFilterComposer
    extends Composer<_$PracticeDatabase, $PracticeDetailsTable> {
  $$PracticeDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));
}

class $$PracticeDetailsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $PracticeDetailsTable> {
  $$PracticeDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));
}

class $$PracticeDetailsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $PracticeDetailsTable> {
  $$PracticeDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$PracticeDetailsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $PracticeDetailsTable,
    PracticeDetailRow,
    $$PracticeDetailsTableFilterComposer,
    $$PracticeDetailsTableOrderingComposer,
    $$PracticeDetailsTableAnnotationComposer,
    $$PracticeDetailsTableCreateCompanionBuilder,
    $$PracticeDetailsTableUpdateCompanionBuilder,
    (
      PracticeDetailRow,
      BaseReferences<_$PracticeDatabase, $PracticeDetailsTable,
          PracticeDetailRow>
    ),
    PracticeDetailRow,
    PrefetchHooks Function()> {
  $$PracticeDetailsTableTableManager(
      _$PracticeDatabase db, $PracticeDetailsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PracticeDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PracticeDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PracticeDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> exerciseAttemptId = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PracticeDetailsCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            exerciseAttemptId: exerciseAttemptId,
            body: body,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            required String id,
            required String exerciseAttemptId,
            required String body,
            Value<int> rowid = const Value.absent(),
          }) =>
              PracticeDetailsCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            exerciseAttemptId: exerciseAttemptId,
            body: body,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PracticeDetailsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $PracticeDetailsTable,
    PracticeDetailRow,
    $$PracticeDetailsTableFilterComposer,
    $$PracticeDetailsTableOrderingComposer,
    $$PracticeDetailsTableAnnotationComposer,
    $$PracticeDetailsTableCreateCompanionBuilder,
    $$PracticeDetailsTableUpdateCompanionBuilder,
    (
      PracticeDetailRow,
      BaseReferences<_$PracticeDatabase, $PracticeDetailsTable,
          PracticeDetailRow>
    ),
    PracticeDetailRow,
    PrefetchHooks Function()>;
typedef $$AttemptAssessmentsTableCreateCompanionBuilder
    = AttemptAssessmentsCompanion Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  required String id,
  required String exerciseAttemptId,
  required String outcome,
  Value<int?> fatigueRating,
  Value<int?> qualityScore,
  Value<int> rowid,
});
typedef $$AttemptAssessmentsTableUpdateCompanionBuilder
    = AttemptAssessmentsCompanion Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<String> id,
  Value<String> exerciseAttemptId,
  Value<String> outcome,
  Value<int?> fatigueRating,
  Value<int?> qualityScore,
  Value<int> rowid,
});

class $$AttemptAssessmentsTableFilterComposer
    extends Composer<_$PracticeDatabase, $AttemptAssessmentsTable> {
  $$AttemptAssessmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fatigueRating => $composableBuilder(
      column: $table.fatigueRating, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qualityScore => $composableBuilder(
      column: $table.qualityScore, builder: (column) => ColumnFilters(column));
}

class $$AttemptAssessmentsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $AttemptAssessmentsTable> {
  $$AttemptAssessmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fatigueRating => $composableBuilder(
      column: $table.fatigueRating,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qualityScore => $composableBuilder(
      column: $table.qualityScore,
      builder: (column) => ColumnOrderings(column));
}

class $$AttemptAssessmentsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $AttemptAssessmentsTable> {
  $$AttemptAssessmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<int> get fatigueRating => $composableBuilder(
      column: $table.fatigueRating, builder: (column) => column);

  GeneratedColumn<int> get qualityScore => $composableBuilder(
      column: $table.qualityScore, builder: (column) => column);
}

class $$AttemptAssessmentsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $AttemptAssessmentsTable,
    AttemptAssessmentRow,
    $$AttemptAssessmentsTableFilterComposer,
    $$AttemptAssessmentsTableOrderingComposer,
    $$AttemptAssessmentsTableAnnotationComposer,
    $$AttemptAssessmentsTableCreateCompanionBuilder,
    $$AttemptAssessmentsTableUpdateCompanionBuilder,
    (
      AttemptAssessmentRow,
      BaseReferences<_$PracticeDatabase, $AttemptAssessmentsTable,
          AttemptAssessmentRow>
    ),
    AttemptAssessmentRow,
    PrefetchHooks Function()> {
  $$AttemptAssessmentsTableTableManager(
      _$PracticeDatabase db, $AttemptAssessmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttemptAssessmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttemptAssessmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttemptAssessmentsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> exerciseAttemptId = const Value.absent(),
            Value<String> outcome = const Value.absent(),
            Value<int?> fatigueRating = const Value.absent(),
            Value<int?> qualityScore = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttemptAssessmentsCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            exerciseAttemptId: exerciseAttemptId,
            outcome: outcome,
            fatigueRating: fatigueRating,
            qualityScore: qualityScore,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            required String id,
            required String exerciseAttemptId,
            required String outcome,
            Value<int?> fatigueRating = const Value.absent(),
            Value<int?> qualityScore = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttemptAssessmentsCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            exerciseAttemptId: exerciseAttemptId,
            outcome: outcome,
            fatigueRating: fatigueRating,
            qualityScore: qualityScore,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AttemptAssessmentsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $AttemptAssessmentsTable,
    AttemptAssessmentRow,
    $$AttemptAssessmentsTableFilterComposer,
    $$AttemptAssessmentsTableOrderingComposer,
    $$AttemptAssessmentsTableAnnotationComposer,
    $$AttemptAssessmentsTableCreateCompanionBuilder,
    $$AttemptAssessmentsTableUpdateCompanionBuilder,
    (
      AttemptAssessmentRow,
      BaseReferences<_$PracticeDatabase, $AttemptAssessmentsTable,
          AttemptAssessmentRow>
    ),
    AttemptAssessmentRow,
    PrefetchHooks Function()>;
typedef $$ObservationsTableCreateCompanionBuilder = ObservationsCompanion
    Function({
  required int createdAtUtc,
  required int updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  required String id,
  required String sessionRunId,
  Value<String?> exerciseId,
  Value<String?> exerciseAttemptId,
  required String exerciseNameSnapshot,
  required String body,
  Value<int?> bpmAtTime,
  required int practiceLocalDate,
  Value<int> rowid,
});
typedef $$ObservationsTableUpdateCompanionBuilder = ObservationsCompanion
    Function({
  Value<int> createdAtUtc,
  Value<int> updatedAtUtc,
  Value<int?> deletedAtUtc,
  Value<int> revision,
  Value<String> id,
  Value<String> sessionRunId,
  Value<String?> exerciseId,
  Value<String?> exerciseAttemptId,
  Value<String> exerciseNameSnapshot,
  Value<String> body,
  Value<int?> bpmAtTime,
  Value<int> practiceLocalDate,
  Value<int> rowid,
});

class $$ObservationsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ObservationsTable> {
  $$ObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseNameSnapshot => $composableBuilder(
      column: $table.exerciseNameSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bpmAtTime => $composableBuilder(
      column: $table.bpmAtTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get practiceLocalDate => $composableBuilder(
      column: $table.practiceLocalDate,
      builder: (column) => ColumnFilters(column));
}

class $$ObservationsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ObservationsTable> {
  $$ObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision => $composableBuilder(
      column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseNameSnapshot => $composableBuilder(
      column: $table.exerciseNameSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bpmAtTime => $composableBuilder(
      column: $table.bpmAtTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get practiceLocalDate => $composableBuilder(
      column: $table.practiceLocalDate,
      builder: (column) => ColumnOrderings(column));
}

class $$ObservationsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ObservationsTable> {
  $$ObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
      column: $table.createdAtUtc, builder: (column) => column);

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
      column: $table.updatedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get deletedAtUtc => $composableBuilder(
      column: $table.deletedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionRunId => $composableBuilder(
      column: $table.sessionRunId, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
      column: $table.exerciseId, builder: (column) => column);

  GeneratedColumn<String> get exerciseAttemptId => $composableBuilder(
      column: $table.exerciseAttemptId, builder: (column) => column);

  GeneratedColumn<String> get exerciseNameSnapshot => $composableBuilder(
      column: $table.exerciseNameSnapshot, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get bpmAtTime =>
      $composableBuilder(column: $table.bpmAtTime, builder: (column) => column);

  GeneratedColumn<int> get practiceLocalDate => $composableBuilder(
      column: $table.practiceLocalDate, builder: (column) => column);
}

class $$ObservationsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ObservationsTable,
    ObservationRow,
    $$ObservationsTableFilterComposer,
    $$ObservationsTableOrderingComposer,
    $$ObservationsTableAnnotationComposer,
    $$ObservationsTableCreateCompanionBuilder,
    $$ObservationsTableUpdateCompanionBuilder,
    (
      ObservationRow,
      BaseReferences<_$PracticeDatabase, $ObservationsTable, ObservationRow>
    ),
    ObservationRow,
    PrefetchHooks Function()> {
  $$ObservationsTableTableManager(
      _$PracticeDatabase db, $ObservationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> createdAtUtc = const Value.absent(),
            Value<int> updatedAtUtc = const Value.absent(),
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            Value<String> id = const Value.absent(),
            Value<String> sessionRunId = const Value.absent(),
            Value<String?> exerciseId = const Value.absent(),
            Value<String?> exerciseAttemptId = const Value.absent(),
            Value<String> exerciseNameSnapshot = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<int?> bpmAtTime = const Value.absent(),
            Value<int> practiceLocalDate = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ObservationsCompanion(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            sessionRunId: sessionRunId,
            exerciseId: exerciseId,
            exerciseAttemptId: exerciseAttemptId,
            exerciseNameSnapshot: exerciseNameSnapshot,
            body: body,
            bpmAtTime: bpmAtTime,
            practiceLocalDate: practiceLocalDate,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int createdAtUtc,
            required int updatedAtUtc,
            Value<int?> deletedAtUtc = const Value.absent(),
            Value<int> revision = const Value.absent(),
            required String id,
            required String sessionRunId,
            Value<String?> exerciseId = const Value.absent(),
            Value<String?> exerciseAttemptId = const Value.absent(),
            required String exerciseNameSnapshot,
            required String body,
            Value<int?> bpmAtTime = const Value.absent(),
            required int practiceLocalDate,
            Value<int> rowid = const Value.absent(),
          }) =>
              ObservationsCompanion.insert(
            createdAtUtc: createdAtUtc,
            updatedAtUtc: updatedAtUtc,
            deletedAtUtc: deletedAtUtc,
            revision: revision,
            id: id,
            sessionRunId: sessionRunId,
            exerciseId: exerciseId,
            exerciseAttemptId: exerciseAttemptId,
            exerciseNameSnapshot: exerciseNameSnapshot,
            body: body,
            bpmAtTime: bpmAtTime,
            practiceLocalDate: practiceLocalDate,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ObservationsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ObservationsTable,
    ObservationRow,
    $$ObservationsTableFilterComposer,
    $$ObservationsTableOrderingComposer,
    $$ObservationsTableAnnotationComposer,
    $$ObservationsTableCreateCompanionBuilder,
    $$ObservationsTableUpdateCompanionBuilder,
    (
      ObservationRow,
      BaseReferences<_$PracticeDatabase, $ObservationsTable, ObservationRow>
    ),
    ObservationRow,
    PrefetchHooks Function()>;
typedef $$SettingsRowsTableCreateCompanionBuilder = SettingsRowsCompanion
    Function({
  Value<int> id,
  required String sectionCompletionMode,
  required String themeId,
  required bool keepScreenOn,
  Value<int> metronomeBpm,
  Value<String> metronomeSoundPackId,
  Value<String?> practiceFields,
  Value<String?> language,
});
typedef $$SettingsRowsTableUpdateCompanionBuilder = SettingsRowsCompanion
    Function({
  Value<int> id,
  Value<String> sectionCompletionMode,
  Value<String> themeId,
  Value<bool> keepScreenOn,
  Value<int> metronomeBpm,
  Value<String> metronomeSoundPackId,
  Value<String?> practiceFields,
  Value<String?> language,
});

class $$SettingsRowsTableFilterComposer
    extends Composer<_$PracticeDatabase, $SettingsRowsTable> {
  $$SettingsRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sectionCompletionMode => $composableBuilder(
      column: $table.sectionCompletionMode,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get themeId => $composableBuilder(
      column: $table.themeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get keepScreenOn => $composableBuilder(
      column: $table.keepScreenOn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get metronomeBpm => $composableBuilder(
      column: $table.metronomeBpm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metronomeSoundPackId => $composableBuilder(
      column: $table.metronomeSoundPackId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get practiceFields => $composableBuilder(
      column: $table.practiceFields,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnFilters(column));
}

class $$SettingsRowsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $SettingsRowsTable> {
  $$SettingsRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sectionCompletionMode => $composableBuilder(
      column: $table.sectionCompletionMode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get themeId => $composableBuilder(
      column: $table.themeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get keepScreenOn => $composableBuilder(
      column: $table.keepScreenOn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get metronomeBpm => $composableBuilder(
      column: $table.metronomeBpm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metronomeSoundPackId => $composableBuilder(
      column: $table.metronomeSoundPackId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get practiceFields => $composableBuilder(
      column: $table.practiceFields,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnOrderings(column));
}

class $$SettingsRowsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $SettingsRowsTable> {
  $$SettingsRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sectionCompletionMode => $composableBuilder(
      column: $table.sectionCompletionMode, builder: (column) => column);

  GeneratedColumn<String> get themeId =>
      $composableBuilder(column: $table.themeId, builder: (column) => column);

  GeneratedColumn<bool> get keepScreenOn => $composableBuilder(
      column: $table.keepScreenOn, builder: (column) => column);

  GeneratedColumn<int> get metronomeBpm => $composableBuilder(
      column: $table.metronomeBpm, builder: (column) => column);

  GeneratedColumn<String> get metronomeSoundPackId => $composableBuilder(
      column: $table.metronomeSoundPackId, builder: (column) => column);

  GeneratedColumn<String> get practiceFields => $composableBuilder(
      column: $table.practiceFields, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);
}

class $$SettingsRowsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $SettingsRowsTable,
    SettingsRow,
    $$SettingsRowsTableFilterComposer,
    $$SettingsRowsTableOrderingComposer,
    $$SettingsRowsTableAnnotationComposer,
    $$SettingsRowsTableCreateCompanionBuilder,
    $$SettingsRowsTableUpdateCompanionBuilder,
    (
      SettingsRow,
      BaseReferences<_$PracticeDatabase, $SettingsRowsTable, SettingsRow>
    ),
    SettingsRow,
    PrefetchHooks Function()> {
  $$SettingsRowsTableTableManager(
      _$PracticeDatabase db, $SettingsRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> sectionCompletionMode = const Value.absent(),
            Value<String> themeId = const Value.absent(),
            Value<bool> keepScreenOn = const Value.absent(),
            Value<int> metronomeBpm = const Value.absent(),
            Value<String> metronomeSoundPackId = const Value.absent(),
            Value<String?> practiceFields = const Value.absent(),
            Value<String?> language = const Value.absent(),
          }) =>
              SettingsRowsCompanion(
            id: id,
            sectionCompletionMode: sectionCompletionMode,
            themeId: themeId,
            keepScreenOn: keepScreenOn,
            metronomeBpm: metronomeBpm,
            metronomeSoundPackId: metronomeSoundPackId,
            practiceFields: practiceFields,
            language: language,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String sectionCompletionMode,
            required String themeId,
            required bool keepScreenOn,
            Value<int> metronomeBpm = const Value.absent(),
            Value<String> metronomeSoundPackId = const Value.absent(),
            Value<String?> practiceFields = const Value.absent(),
            Value<String?> language = const Value.absent(),
          }) =>
              SettingsRowsCompanion.insert(
            id: id,
            sectionCompletionMode: sectionCompletionMode,
            themeId: themeId,
            keepScreenOn: keepScreenOn,
            metronomeBpm: metronomeBpm,
            metronomeSoundPackId: metronomeSoundPackId,
            practiceFields: practiceFields,
            language: language,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsRowsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $SettingsRowsTable,
    SettingsRow,
    $$SettingsRowsTableFilterComposer,
    $$SettingsRowsTableOrderingComposer,
    $$SettingsRowsTableAnnotationComposer,
    $$SettingsRowsTableCreateCompanionBuilder,
    $$SettingsRowsTableUpdateCompanionBuilder,
    (
      SettingsRow,
      BaseReferences<_$PracticeDatabase, $SettingsRowsTable, SettingsRow>
    ),
    SettingsRow,
    PrefetchHooks Function()>;
typedef $$ActiveSessionsTableCreateCompanionBuilder = ActiveSessionsCompanion
    Function({
  Value<int> id,
  required int savedAtUtc,
  required int formatVersion,
  required String payload,
});
typedef $$ActiveSessionsTableUpdateCompanionBuilder = ActiveSessionsCompanion
    Function({
  Value<int> id,
  Value<int> savedAtUtc,
  Value<int> formatVersion,
  Value<String> payload,
});

class $$ActiveSessionsTableFilterComposer
    extends Composer<_$PracticeDatabase, $ActiveSessionsTable> {
  $$ActiveSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get savedAtUtc => $composableBuilder(
      column: $table.savedAtUtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get formatVersion => $composableBuilder(
      column: $table.formatVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));
}

class $$ActiveSessionsTableOrderingComposer
    extends Composer<_$PracticeDatabase, $ActiveSessionsTable> {
  $$ActiveSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get savedAtUtc => $composableBuilder(
      column: $table.savedAtUtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get formatVersion => $composableBuilder(
      column: $table.formatVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));
}

class $$ActiveSessionsTableAnnotationComposer
    extends Composer<_$PracticeDatabase, $ActiveSessionsTable> {
  $$ActiveSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get savedAtUtc => $composableBuilder(
      column: $table.savedAtUtc, builder: (column) => column);

  GeneratedColumn<int> get formatVersion => $composableBuilder(
      column: $table.formatVersion, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);
}

class $$ActiveSessionsTableTableManager extends RootTableManager<
    _$PracticeDatabase,
    $ActiveSessionsTable,
    ActiveSessionRow,
    $$ActiveSessionsTableFilterComposer,
    $$ActiveSessionsTableOrderingComposer,
    $$ActiveSessionsTableAnnotationComposer,
    $$ActiveSessionsTableCreateCompanionBuilder,
    $$ActiveSessionsTableUpdateCompanionBuilder,
    (
      ActiveSessionRow,
      BaseReferences<_$PracticeDatabase, $ActiveSessionsTable, ActiveSessionRow>
    ),
    ActiveSessionRow,
    PrefetchHooks Function()> {
  $$ActiveSessionsTableTableManager(
      _$PracticeDatabase db, $ActiveSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> savedAtUtc = const Value.absent(),
            Value<int> formatVersion = const Value.absent(),
            Value<String> payload = const Value.absent(),
          }) =>
              ActiveSessionsCompanion(
            id: id,
            savedAtUtc: savedAtUtc,
            formatVersion: formatVersion,
            payload: payload,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int savedAtUtc,
            required int formatVersion,
            required String payload,
          }) =>
              ActiveSessionsCompanion.insert(
            id: id,
            savedAtUtc: savedAtUtc,
            formatVersion: formatVersion,
            payload: payload,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ActiveSessionsTableProcessedTableManager = ProcessedTableManager<
    _$PracticeDatabase,
    $ActiveSessionsTable,
    ActiveSessionRow,
    $$ActiveSessionsTableFilterComposer,
    $$ActiveSessionsTableOrderingComposer,
    $$ActiveSessionsTableAnnotationComposer,
    $$ActiveSessionsTableCreateCompanionBuilder,
    $$ActiveSessionsTableUpdateCompanionBuilder,
    (
      ActiveSessionRow,
      BaseReferences<_$PracticeDatabase, $ActiveSessionsTable, ActiveSessionRow>
    ),
    ActiveSessionRow,
    PrefetchHooks Function()>;

class $PracticeDatabaseManager {
  final _$PracticeDatabase _db;
  $PracticeDatabaseManager(this._db);
  $$GuitarDnaProfilesTableTableManager get guitarDnaProfiles =>
      $$GuitarDnaProfilesTableTableManager(_db, _db.guitarDnaProfiles);
  $$ProfileInspirationsTableTableManager get profileInspirations =>
      $$ProfileInspirationsTableTableManager(_db, _db.profileInspirations);
  $$ProfileInspirationTraitsTableTableManager get profileInspirationTraits =>
      $$ProfileInspirationTraitsTableTableManager(
          _db, _db.profileInspirationTraits);
  $$ProfileStylesTableTableManager get profileStyles =>
      $$ProfileStylesTableTableManager(_db, _db.profileStyles);
  $$PracticeTagsTableTableManager get practiceTags =>
      $$PracticeTagsTableTableManager(_db, _db.practiceTags);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$ExerciseTagsTableTableManager get exerciseTags =>
      $$ExerciseTagsTableTableManager(_db, _db.exerciseTags);
  $$ExerciseTopicsTableTableManager get exerciseTopics =>
      $$ExerciseTopicsTableTableManager(_db, _db.exerciseTopics);
  $$SessionTemplatesTableTableManager get sessionTemplates =>
      $$SessionTemplatesTableTableManager(_db, _db.sessionTemplates);
  $$SectionTemplatesTableTableManager get sectionTemplates =>
      $$SectionTemplatesTableTableManager(_db, _db.sectionTemplates);
  $$ExerciseSlotsTableTableManager get exerciseSlots =>
      $$ExerciseSlotsTableTableManager(_db, _db.exerciseSlots);
  $$SessionRunsTableTableManager get sessionRuns =>
      $$SessionRunsTableTableManager(_db, _db.sessionRuns);
  $$SectionRunsTableTableManager get sectionRuns =>
      $$SectionRunsTableTableManager(_db, _db.sectionRuns);
  $$ExerciseAttemptsTableTableManager get exerciseAttempts =>
      $$ExerciseAttemptsTableTableManager(_db, _db.exerciseAttempts);
  $$SessionNotesTableTableManager get sessionNotes =>
      $$SessionNotesTableTableManager(_db, _db.sessionNotes);
  $$PracticeDetailsTableTableManager get practiceDetails =>
      $$PracticeDetailsTableTableManager(_db, _db.practiceDetails);
  $$AttemptAssessmentsTableTableManager get attemptAssessments =>
      $$AttemptAssessmentsTableTableManager(_db, _db.attemptAssessments);
  $$ObservationsTableTableManager get observations =>
      $$ObservationsTableTableManager(_db, _db.observations);
  $$SettingsRowsTableTableManager get settingsRows =>
      $$SettingsRowsTableTableManager(_db, _db.settingsRows);
  $$ActiveSessionsTableTableManager get activeSessions =>
      $$ActiveSessionsTableTableManager(_db, _db.activeSessions);
}
