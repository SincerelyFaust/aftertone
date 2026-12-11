// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../app_database.dart';

// ignore_for_file: type=lint
class $SongsTable extends Songs with TableInfo<$SongsTable, StoredSong> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SongsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trackNameMeta = const VerificationMeta(
    'trackName',
  );
  @override
  late final GeneratedColumn<String> trackName = GeneratedColumn<String>(
    'track_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artistNameMeta = const VerificationMeta(
    'artistName',
  );
  @override
  late final GeneratedColumn<String> artistName = GeneratedColumn<String>(
    'artist_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _albumNameMeta = const VerificationMeta(
    'albumName',
  );
  @override
  late final GeneratedColumn<String> albumName = GeneratedColumn<String>(
    'album_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, trackName, artistName, albumName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'songs';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoredSong> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('track_name')) {
      context.handle(
        _trackNameMeta,
        trackName.isAcceptableOrUnknown(data['track_name']!, _trackNameMeta),
      );
    } else if (isInserting) {
      context.missing(_trackNameMeta);
    }
    if (data.containsKey('artist_name')) {
      context.handle(
        _artistNameMeta,
        artistName.isAcceptableOrUnknown(data['artist_name']!, _artistNameMeta),
      );
    } else if (isInserting) {
      context.missing(_artistNameMeta);
    }
    if (data.containsKey('album_name')) {
      context.handle(
        _albumNameMeta,
        albumName.isAcceptableOrUnknown(data['album_name']!, _albumNameMeta),
      );
    } else if (isInserting) {
      context.missing(_albumNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StoredSong map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoredSong(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      trackName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_name'],
      )!,
      artistName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist_name'],
      )!,
      albumName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}album_name'],
      )!,
    );
  }

  @override
  $SongsTable createAlias(String alias) {
    return $SongsTable(attachedDatabase, alias);
  }
}

class StoredSong extends DataClass implements Insertable<StoredSong> {
  final int id;
  final String trackName;
  final String artistName;
  final String albumName;
  const StoredSong({
    required this.id,
    required this.trackName,
    required this.artistName,
    required this.albumName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['track_name'] = Variable<String>(trackName);
    map['artist_name'] = Variable<String>(artistName);
    map['album_name'] = Variable<String>(albumName);
    return map;
  }

  SongsCompanion toCompanion(bool nullToAbsent) {
    return SongsCompanion(
      id: Value(id),
      trackName: Value(trackName),
      artistName: Value(artistName),
      albumName: Value(albumName),
    );
  }

  factory StoredSong.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoredSong(
      id: serializer.fromJson<int>(json['id']),
      trackName: serializer.fromJson<String>(json['trackName']),
      artistName: serializer.fromJson<String>(json['artistName']),
      albumName: serializer.fromJson<String>(json['albumName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'trackName': serializer.toJson<String>(trackName),
      'artistName': serializer.toJson<String>(artistName),
      'albumName': serializer.toJson<String>(albumName),
    };
  }

  StoredSong copyWith({
    int? id,
    String? trackName,
    String? artistName,
    String? albumName,
  }) => StoredSong(
    id: id ?? this.id,
    trackName: trackName ?? this.trackName,
    artistName: artistName ?? this.artistName,
    albumName: albumName ?? this.albumName,
  );
  StoredSong copyWithCompanion(SongsCompanion data) {
    return StoredSong(
      id: data.id.present ? data.id.value : this.id,
      trackName: data.trackName.present ? data.trackName.value : this.trackName,
      artistName: data.artistName.present
          ? data.artistName.value
          : this.artistName,
      albumName: data.albumName.present ? data.albumName.value : this.albumName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoredSong(')
          ..write('id: $id, ')
          ..write('trackName: $trackName, ')
          ..write('artistName: $artistName, ')
          ..write('albumName: $albumName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, trackName, artistName, albumName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoredSong &&
          other.id == this.id &&
          other.trackName == this.trackName &&
          other.artistName == this.artistName &&
          other.albumName == this.albumName);
}

class SongsCompanion extends UpdateCompanion<StoredSong> {
  final Value<int> id;
  final Value<String> trackName;
  final Value<String> artistName;
  final Value<String> albumName;
  const SongsCompanion({
    this.id = const Value.absent(),
    this.trackName = const Value.absent(),
    this.artistName = const Value.absent(),
    this.albumName = const Value.absent(),
  });
  SongsCompanion.insert({
    this.id = const Value.absent(),
    required String trackName,
    required String artistName,
    required String albumName,
  }) : trackName = Value(trackName),
       artistName = Value(artistName),
       albumName = Value(albumName);
  static Insertable<StoredSong> custom({
    Expression<int>? id,
    Expression<String>? trackName,
    Expression<String>? artistName,
    Expression<String>? albumName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackName != null) 'track_name': trackName,
      if (artistName != null) 'artist_name': artistName,
      if (albumName != null) 'album_name': albumName,
    });
  }

  SongsCompanion copyWith({
    Value<int>? id,
    Value<String>? trackName,
    Value<String>? artistName,
    Value<String>? albumName,
  }) {
    return SongsCompanion(
      id: id ?? this.id,
      trackName: trackName ?? this.trackName,
      artistName: artistName ?? this.artistName,
      albumName: albumName ?? this.albumName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (trackName.present) {
      map['track_name'] = Variable<String>(trackName.value);
    }
    if (artistName.present) {
      map['artist_name'] = Variable<String>(artistName.value);
    }
    if (albumName.present) {
      map['album_name'] = Variable<String>(albumName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SongsCompanion(')
          ..write('id: $id, ')
          ..write('trackName: $trackName, ')
          ..write('artistName: $artistName, ')
          ..write('albumName: $albumName')
          ..write(')'))
        .toString();
  }
}

class $FavouriteSongsTable extends FavouriteSongs
    with TableInfo<$FavouriteSongsTable, FavouriteSong> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavouriteSongsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _songIdMeta = const VerificationMeta('songId');
  @override
  late final GeneratedColumn<int> songId = GeneratedColumn<int>(
    'song_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES songs (id)',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [songId, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favourite_songs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavouriteSong> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('song_id')) {
      context.handle(
        _songIdMeta,
        songId.isAcceptableOrUnknown(data['song_id']!, _songIdMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {songId};
  @override
  FavouriteSong map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavouriteSong(
      songId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}song_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $FavouriteSongsTable createAlias(String alias) {
    return $FavouriteSongsTable(attachedDatabase, alias);
  }
}

class FavouriteSong extends DataClass implements Insertable<FavouriteSong> {
  final int songId;
  final int position;
  const FavouriteSong({required this.songId, required this.position});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['song_id'] = Variable<int>(songId);
    map['position'] = Variable<int>(position);
    return map;
  }

  FavouriteSongsCompanion toCompanion(bool nullToAbsent) {
    return FavouriteSongsCompanion(
      songId: Value(songId),
      position: Value(position),
    );
  }

  factory FavouriteSong.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavouriteSong(
      songId: serializer.fromJson<int>(json['songId']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'songId': serializer.toJson<int>(songId),
      'position': serializer.toJson<int>(position),
    };
  }

  FavouriteSong copyWith({int? songId, int? position}) => FavouriteSong(
    songId: songId ?? this.songId,
    position: position ?? this.position,
  );
  FavouriteSong copyWithCompanion(FavouriteSongsCompanion data) {
    return FavouriteSong(
      songId: data.songId.present ? data.songId.value : this.songId,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavouriteSong(')
          ..write('songId: $songId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(songId, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavouriteSong &&
          other.songId == this.songId &&
          other.position == this.position);
}

class FavouriteSongsCompanion extends UpdateCompanion<FavouriteSong> {
  final Value<int> songId;
  final Value<int> position;
  const FavouriteSongsCompanion({
    this.songId = const Value.absent(),
    this.position = const Value.absent(),
  });
  FavouriteSongsCompanion.insert({
    this.songId = const Value.absent(),
    required int position,
  }) : position = Value(position);
  static Insertable<FavouriteSong> custom({
    Expression<int>? songId,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (songId != null) 'song_id': songId,
      if (position != null) 'position': position,
    });
  }

  FavouriteSongsCompanion copyWith({Value<int>? songId, Value<int>? position}) {
    return FavouriteSongsCompanion(
      songId: songId ?? this.songId,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (songId.present) {
      map['song_id'] = Variable<int>(songId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavouriteSongsCompanion(')
          ..write('songId: $songId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $RecentSongsTable extends RecentSongs
    with TableInfo<$RecentSongsTable, RecentSong> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecentSongsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _songIdMeta = const VerificationMeta('songId');
  @override
  late final GeneratedColumn<int> songId = GeneratedColumn<int>(
    'song_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES songs (id)',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [songId, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recent_songs';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecentSong> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('song_id')) {
      context.handle(
        _songIdMeta,
        songId.isAcceptableOrUnknown(data['song_id']!, _songIdMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {songId};
  @override
  RecentSong map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecentSong(
      songId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}song_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $RecentSongsTable createAlias(String alias) {
    return $RecentSongsTable(attachedDatabase, alias);
  }
}

class RecentSong extends DataClass implements Insertable<RecentSong> {
  final int songId;
  final int position;
  const RecentSong({required this.songId, required this.position});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['song_id'] = Variable<int>(songId);
    map['position'] = Variable<int>(position);
    return map;
  }

  RecentSongsCompanion toCompanion(bool nullToAbsent) {
    return RecentSongsCompanion(
      songId: Value(songId),
      position: Value(position),
    );
  }

  factory RecentSong.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecentSong(
      songId: serializer.fromJson<int>(json['songId']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'songId': serializer.toJson<int>(songId),
      'position': serializer.toJson<int>(position),
    };
  }

  RecentSong copyWith({int? songId, int? position}) => RecentSong(
    songId: songId ?? this.songId,
    position: position ?? this.position,
  );
  RecentSong copyWithCompanion(RecentSongsCompanion data) {
    return RecentSong(
      songId: data.songId.present ? data.songId.value : this.songId,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecentSong(')
          ..write('songId: $songId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(songId, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecentSong &&
          other.songId == this.songId &&
          other.position == this.position);
}

class RecentSongsCompanion extends UpdateCompanion<RecentSong> {
  final Value<int> songId;
  final Value<int> position;
  const RecentSongsCompanion({
    this.songId = const Value.absent(),
    this.position = const Value.absent(),
  });
  RecentSongsCompanion.insert({
    this.songId = const Value.absent(),
    required int position,
  }) : position = Value(position);
  static Insertable<RecentSong> custom({
    Expression<int>? songId,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (songId != null) 'song_id': songId,
      if (position != null) 'position': position,
    });
  }

  RecentSongsCompanion copyWith({Value<int>? songId, Value<int>? position}) {
    return RecentSongsCompanion(
      songId: songId ?? this.songId,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (songId.present) {
      map['song_id'] = Variable<int>(songId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecentSongsCompanion(')
          ..write('songId: $songId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $SavedLyricExcerptsTable extends SavedLyricExcerpts
    with TableInfo<$SavedLyricExcerptsTable, SavedLyricExcerpt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedLyricExcerptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _songIdMeta = const VerificationMeta('songId');
  @override
  late final GeneratedColumn<int> songId = GeneratedColumn<int>(
    'song_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES songs (id)',
    ),
  );
  static const VerificationMeta _lyricsMeta = const VerificationMeta('lyrics');
  @override
  late final GeneratedColumn<String> lyrics = GeneratedColumn<String>(
    'lyrics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, songId, lyrics, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_lyric_excerpts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedLyricExcerpt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('song_id')) {
      context.handle(
        _songIdMeta,
        songId.isAcceptableOrUnknown(data['song_id']!, _songIdMeta),
      );
    } else if (isInserting) {
      context.missing(_songIdMeta);
    }
    if (data.containsKey('lyrics')) {
      context.handle(
        _lyricsMeta,
        lyrics.isAcceptableOrUnknown(data['lyrics']!, _lyricsMeta),
      );
    } else if (isInserting) {
      context.missing(_lyricsMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {songId, lyrics},
  ];
  @override
  SavedLyricExcerpt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedLyricExcerpt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      songId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}song_id'],
      )!,
      lyrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lyrics'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $SavedLyricExcerptsTable createAlias(String alias) {
    return $SavedLyricExcerptsTable(attachedDatabase, alias);
  }
}

class SavedLyricExcerpt extends DataClass
    implements Insertable<SavedLyricExcerpt> {
  final int id;
  final int songId;
  final String lyrics;
  final int position;
  const SavedLyricExcerpt({
    required this.id,
    required this.songId,
    required this.lyrics,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['song_id'] = Variable<int>(songId);
    map['lyrics'] = Variable<String>(lyrics);
    map['position'] = Variable<int>(position);
    return map;
  }

  SavedLyricExcerptsCompanion toCompanion(bool nullToAbsent) {
    return SavedLyricExcerptsCompanion(
      id: Value(id),
      songId: Value(songId),
      lyrics: Value(lyrics),
      position: Value(position),
    );
  }

  factory SavedLyricExcerpt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedLyricExcerpt(
      id: serializer.fromJson<int>(json['id']),
      songId: serializer.fromJson<int>(json['songId']),
      lyrics: serializer.fromJson<String>(json['lyrics']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'songId': serializer.toJson<int>(songId),
      'lyrics': serializer.toJson<String>(lyrics),
      'position': serializer.toJson<int>(position),
    };
  }

  SavedLyricExcerpt copyWith({
    int? id,
    int? songId,
    String? lyrics,
    int? position,
  }) => SavedLyricExcerpt(
    id: id ?? this.id,
    songId: songId ?? this.songId,
    lyrics: lyrics ?? this.lyrics,
    position: position ?? this.position,
  );
  SavedLyricExcerpt copyWithCompanion(SavedLyricExcerptsCompanion data) {
    return SavedLyricExcerpt(
      id: data.id.present ? data.id.value : this.id,
      songId: data.songId.present ? data.songId.value : this.songId,
      lyrics: data.lyrics.present ? data.lyrics.value : this.lyrics,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedLyricExcerpt(')
          ..write('id: $id, ')
          ..write('songId: $songId, ')
          ..write('lyrics: $lyrics, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, songId, lyrics, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedLyricExcerpt &&
          other.id == this.id &&
          other.songId == this.songId &&
          other.lyrics == this.lyrics &&
          other.position == this.position);
}

class SavedLyricExcerptsCompanion extends UpdateCompanion<SavedLyricExcerpt> {
  final Value<int> id;
  final Value<int> songId;
  final Value<String> lyrics;
  final Value<int> position;
  const SavedLyricExcerptsCompanion({
    this.id = const Value.absent(),
    this.songId = const Value.absent(),
    this.lyrics = const Value.absent(),
    this.position = const Value.absent(),
  });
  SavedLyricExcerptsCompanion.insert({
    this.id = const Value.absent(),
    required int songId,
    required String lyrics,
    required int position,
  }) : songId = Value(songId),
       lyrics = Value(lyrics),
       position = Value(position);
  static Insertable<SavedLyricExcerpt> custom({
    Expression<int>? id,
    Expression<int>? songId,
    Expression<String>? lyrics,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (songId != null) 'song_id': songId,
      if (lyrics != null) 'lyrics': lyrics,
      if (position != null) 'position': position,
    });
  }

  SavedLyricExcerptsCompanion copyWith({
    Value<int>? id,
    Value<int>? songId,
    Value<String>? lyrics,
    Value<int>? position,
  }) {
    return SavedLyricExcerptsCompanion(
      id: id ?? this.id,
      songId: songId ?? this.songId,
      lyrics: lyrics ?? this.lyrics,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (songId.present) {
      map['song_id'] = Variable<int>(songId.value);
    }
    if (lyrics.present) {
      map['lyrics'] = Variable<String>(lyrics.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedLyricExcerptsCompanion(')
          ..write('id: $id, ')
          ..write('songId: $songId, ')
          ..write('lyrics: $lyrics, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $SearchHistoryEntriesTable extends SearchHistoryEntries
    with TableInfo<$SearchHistoryEntriesTable, SearchHistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SearchHistoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _normalizedQueryMeta = const VerificationMeta(
    'normalizedQuery',
  );
  @override
  late final GeneratedColumn<String> normalizedQuery = GeneratedColumn<String>(
    'normalized_query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
    'query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [normalizedQuery, query, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'search_history_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SearchHistoryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('normalized_query')) {
      context.handle(
        _normalizedQueryMeta,
        normalizedQuery.isAcceptableOrUnknown(
          data['normalized_query']!,
          _normalizedQueryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedQueryMeta);
    }
    if (data.containsKey('query')) {
      context.handle(
        _queryMeta,
        query.isAcceptableOrUnknown(data['query']!, _queryMeta),
      );
    } else if (isInserting) {
      context.missing(_queryMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {normalizedQuery};
  @override
  SearchHistoryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SearchHistoryEntry(
      normalizedQuery: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_query'],
      )!,
      query: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $SearchHistoryEntriesTable createAlias(String alias) {
    return $SearchHistoryEntriesTable(attachedDatabase, alias);
  }
}

class SearchHistoryEntry extends DataClass
    implements Insertable<SearchHistoryEntry> {
  final String normalizedQuery;
  final String query;
  final int position;
  const SearchHistoryEntry({
    required this.normalizedQuery,
    required this.query,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['normalized_query'] = Variable<String>(normalizedQuery);
    map['query'] = Variable<String>(query);
    map['position'] = Variable<int>(position);
    return map;
  }

  SearchHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return SearchHistoryEntriesCompanion(
      normalizedQuery: Value(normalizedQuery),
      query: Value(query),
      position: Value(position),
    );
  }

  factory SearchHistoryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SearchHistoryEntry(
      normalizedQuery: serializer.fromJson<String>(json['normalizedQuery']),
      query: serializer.fromJson<String>(json['query']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'normalizedQuery': serializer.toJson<String>(normalizedQuery),
      'query': serializer.toJson<String>(query),
      'position': serializer.toJson<int>(position),
    };
  }

  SearchHistoryEntry copyWith({
    String? normalizedQuery,
    String? query,
    int? position,
  }) => SearchHistoryEntry(
    normalizedQuery: normalizedQuery ?? this.normalizedQuery,
    query: query ?? this.query,
    position: position ?? this.position,
  );
  SearchHistoryEntry copyWithCompanion(SearchHistoryEntriesCompanion data) {
    return SearchHistoryEntry(
      normalizedQuery: data.normalizedQuery.present
          ? data.normalizedQuery.value
          : this.normalizedQuery,
      query: data.query.present ? data.query.value : this.query,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryEntry(')
          ..write('normalizedQuery: $normalizedQuery, ')
          ..write('query: $query, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(normalizedQuery, query, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SearchHistoryEntry &&
          other.normalizedQuery == this.normalizedQuery &&
          other.query == this.query &&
          other.position == this.position);
}

class SearchHistoryEntriesCompanion
    extends UpdateCompanion<SearchHistoryEntry> {
  final Value<String> normalizedQuery;
  final Value<String> query;
  final Value<int> position;
  final Value<int> rowid;
  const SearchHistoryEntriesCompanion({
    this.normalizedQuery = const Value.absent(),
    this.query = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SearchHistoryEntriesCompanion.insert({
    required String normalizedQuery,
    required String query,
    required int position,
    this.rowid = const Value.absent(),
  }) : normalizedQuery = Value(normalizedQuery),
       query = Value(query),
       position = Value(position);
  static Insertable<SearchHistoryEntry> custom({
    Expression<String>? normalizedQuery,
    Expression<String>? query,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (normalizedQuery != null) 'normalized_query': normalizedQuery,
      if (query != null) 'query': query,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SearchHistoryEntriesCompanion copyWith({
    Value<String>? normalizedQuery,
    Value<String>? query,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return SearchHistoryEntriesCompanion(
      normalizedQuery: normalizedQuery ?? this.normalizedQuery,
      query: query ?? this.query,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (normalizedQuery.present) {
      map['normalized_query'] = Variable<String>(normalizedQuery.value);
    }
    if (query.present) {
      map['query'] = Variable<String>(query.value);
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
    return (StringBuffer('SearchHistoryEntriesCompanion(')
          ..write('normalizedQuery: $normalizedQuery, ')
          ..write('query: $query, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StorageMigrationsTable extends StorageMigrations
    with TableInfo<$StorageMigrationsTable, StorageMigration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StorageMigrationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'storage_migrations';
  @override
  VerificationContext validateIntegrity(
    Insertable<StorageMigration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  StorageMigration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StorageMigration(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
    );
  }

  @override
  $StorageMigrationsTable createAlias(String alias) {
    return $StorageMigrationsTable(attachedDatabase, alias);
  }
}

class StorageMigration extends DataClass
    implements Insertable<StorageMigration> {
  final String key;
  const StorageMigration({required this.key});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    return map;
  }

  StorageMigrationsCompanion toCompanion(bool nullToAbsent) {
    return StorageMigrationsCompanion(key: Value(key));
  }

  factory StorageMigration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StorageMigration(key: serializer.fromJson<String>(json['key']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'key': serializer.toJson<String>(key)};
  }

  StorageMigration copyWith({String? key}) =>
      StorageMigration(key: key ?? this.key);
  StorageMigration copyWithCompanion(StorageMigrationsCompanion data) {
    return StorageMigration(key: data.key.present ? data.key.value : this.key);
  }

  @override
  String toString() {
    return (StringBuffer('StorageMigration(')
          ..write('key: $key')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => key.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StorageMigration && other.key == this.key);
}

class StorageMigrationsCompanion extends UpdateCompanion<StorageMigration> {
  final Value<String> key;
  final Value<int> rowid;
  const StorageMigrationsCompanion({
    this.key = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StorageMigrationsCompanion.insert({
    required String key,
    this.rowid = const Value.absent(),
  }) : key = Value(key);
  static Insertable<StorageMigration> custom({
    Expression<String>? key,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StorageMigrationsCompanion copyWith({Value<String>? key, Value<int>? rowid}) {
    return StorageMigrationsCompanion(
      key: key ?? this.key,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StorageMigrationsCompanion(')
          ..write('key: $key, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SongsTable songs = $SongsTable(this);
  late final $FavouriteSongsTable favouriteSongs = $FavouriteSongsTable(this);
  late final $RecentSongsTable recentSongs = $RecentSongsTable(this);
  late final $SavedLyricExcerptsTable savedLyricExcerpts =
      $SavedLyricExcerptsTable(this);
  late final $SearchHistoryEntriesTable searchHistoryEntries =
      $SearchHistoryEntriesTable(this);
  late final $StorageMigrationsTable storageMigrations =
      $StorageMigrationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    songs,
    favouriteSongs,
    recentSongs,
    savedLyricExcerpts,
    searchHistoryEntries,
    storageMigrations,
  ];
}

typedef $$SongsTableCreateCompanionBuilder = SongsCompanion Function({
  Value<int> id,
  required String trackName,
  required String artistName,
  required String albumName,
});
typedef $$SongsTableUpdateCompanionBuilder = SongsCompanion Function({
  Value<int> id,
  Value<String> trackName,
  Value<String> artistName,
  Value<String> albumName,
});

final class $$SongsTableReferences
    extends BaseReferences<_$AppDatabase, $SongsTable, StoredSong> {
  $$SongsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FavouriteSongsTable, List<FavouriteSong>>
  _favouriteSongsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.favouriteSongs,
    aliasName: 'songs__id__favourite_songs__song_id',
  );

  $$FavouriteSongsTableProcessedTableManager get favouriteSongsRefs {
    final manager = $$FavouriteSongsTableTableManager(
      $_db,
      $_db.favouriteSongs,
    ).filter((f) => f.songId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_favouriteSongsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecentSongsTable, List<RecentSong>>
  _recentSongsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recentSongs,
    aliasName: 'songs__id__recent_songs__song_id',
  );

  $$RecentSongsTableProcessedTableManager get recentSongsRefs {
    final manager = $$RecentSongsTableTableManager(
      $_db,
      $_db.recentSongs,
    ).filter((f) => f.songId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recentSongsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SavedLyricExcerptsTable, List<SavedLyricExcerpt>>
  _savedLyricExcerptsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.savedLyricExcerpts,
        aliasName: 'songs__id__saved_lyric_excerpts__song_id',
      );

  $$SavedLyricExcerptsTableProcessedTableManager get savedLyricExcerptsRefs {
    final manager = $$SavedLyricExcerptsTableTableManager(
      $_db,
      $_db.savedLyricExcerpts,
    ).filter((f) => f.songId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _savedLyricExcerptsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SongsTableFilterComposer extends Composer<_$AppDatabase, $SongsTable> {
  $$SongsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackName => $composableBuilder(
    column: $table.trackName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get albumName => $composableBuilder(
    column: $table.albumName,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> favouriteSongsRefs(
    Expression<bool> Function($$FavouriteSongsTableFilterComposer f) f,
  ) {
    final $$FavouriteSongsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favouriteSongs,
      getReferencedColumn: (t) => t.songId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavouriteSongsTableFilterComposer(
            $db: $db,
            $table: $db.favouriteSongs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recentSongsRefs(
    Expression<bool> Function($$RecentSongsTableFilterComposer f) f,
  ) {
    final $$RecentSongsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recentSongs,
      getReferencedColumn: (t) => t.songId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecentSongsTableFilterComposer(
            $db: $db,
            $table: $db.recentSongs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> savedLyricExcerptsRefs(
    Expression<bool> Function($$SavedLyricExcerptsTableFilterComposer f) f,
  ) {
    final $$SavedLyricExcerptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savedLyricExcerpts,
      getReferencedColumn: (t) => t.songId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedLyricExcerptsTableFilterComposer(
            $db: $db,
            $table: $db.savedLyricExcerpts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SongsTableOrderingComposer
    extends Composer<_$AppDatabase, $SongsTable> {
  $$SongsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackName => $composableBuilder(
    column: $table.trackName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get albumName => $composableBuilder(
    column: $table.albumName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SongsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SongsTable> {
  $$SongsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get trackName =>
      $composableBuilder(column: $table.trackName, builder: (column) => column);

  GeneratedColumn<String> get artistName => $composableBuilder(
    column: $table.artistName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get albumName =>
      $composableBuilder(column: $table.albumName, builder: (column) => column);

  Expression<T> favouriteSongsRefs<T extends Object>(
    Expression<T> Function($$FavouriteSongsTableAnnotationComposer a) f,
  ) {
    final $$FavouriteSongsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favouriteSongs,
      getReferencedColumn: (t) => t.songId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavouriteSongsTableAnnotationComposer(
            $db: $db,
            $table: $db.favouriteSongs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recentSongsRefs<T extends Object>(
    Expression<T> Function($$RecentSongsTableAnnotationComposer a) f,
  ) {
    final $$RecentSongsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recentSongs,
      getReferencedColumn: (t) => t.songId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecentSongsTableAnnotationComposer(
            $db: $db,
            $table: $db.recentSongs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> savedLyricExcerptsRefs<T extends Object>(
    Expression<T> Function($$SavedLyricExcerptsTableAnnotationComposer a) f,
  ) {
    final $$SavedLyricExcerptsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.savedLyricExcerpts,
          getReferencedColumn: (t) => t.songId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SavedLyricExcerptsTableAnnotationComposer(
                $db: $db,
                $table: $db.savedLyricExcerpts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SongsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SongsTable,
          StoredSong,
          $$SongsTableFilterComposer,
          $$SongsTableOrderingComposer,
          $$SongsTableAnnotationComposer,
          $$SongsTableCreateCompanionBuilder,
          $$SongsTableUpdateCompanionBuilder,
          (StoredSong, $$SongsTableReferences),
          StoredSong,
          PrefetchHooks Function({
            bool favouriteSongsRefs,
            bool recentSongsRefs,
            bool savedLyricExcerptsRefs,
          })
        > {
  $$SongsTableTableManager(_$AppDatabase db, $SongsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SongsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SongsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SongsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> trackName = const Value.absent(),
                Value<String> artistName = const Value.absent(),
                Value<String> albumName = const Value.absent(),
              }) => SongsCompanion(
                id: id,
                trackName: trackName,
                artistName: artistName,
                albumName: albumName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String trackName,
                required String artistName,
                required String albumName,
              }) => SongsCompanion.insert(
                id: id,
                trackName: trackName,
                artistName: artistName,
                albumName: albumName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SongsTable, StoredSong>(table),
                  $$SongsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                favouriteSongsRefs = false,
                recentSongsRefs = false,
                savedLyricExcerptsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (favouriteSongsRefs) db.favouriteSongs,
                    if (recentSongsRefs) db.recentSongs,
                    if (savedLyricExcerptsRefs) db.savedLyricExcerpts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (favouriteSongsRefs)
                        await $_getPrefetchedDataByColumns<
                          StoredSong,
                          $SongsTable,
                          FavouriteSong,
                          $FavouriteSongsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SongsTableReferences
                              ._favouriteSongsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SongsTableReferences(
                                db,
                                table,
                                p0,
                              ).favouriteSongsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'song_id',
                          typedResults: items,
                        ),
                      if (recentSongsRefs)
                        await $_getPrefetchedDataByColumns<
                          StoredSong,
                          $SongsTable,
                          RecentSong,
                          $RecentSongsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SongsTableReferences
                              ._recentSongsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SongsTableReferences(
                                db,
                                table,
                                p0,
                              ).recentSongsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'song_id',
                          typedResults: items,
                        ),
                      if (savedLyricExcerptsRefs)
                        await $_getPrefetchedDataByColumns<
                          StoredSong,
                          $SongsTable,
                          SavedLyricExcerpt,
                          $SavedLyricExcerptsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SongsTableReferences
                              ._savedLyricExcerptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SongsTableReferences(
                                db,
                                table,
                                p0,
                              ).savedLyricExcerptsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'song_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SongsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SongsTable,
      StoredSong,
      $$SongsTableFilterComposer,
      $$SongsTableOrderingComposer,
      $$SongsTableAnnotationComposer,
      $$SongsTableCreateCompanionBuilder,
      $$SongsTableUpdateCompanionBuilder,
      (StoredSong, $$SongsTableReferences),
      StoredSong,
      PrefetchHooks Function({
        bool favouriteSongsRefs,
        bool recentSongsRefs,
        bool savedLyricExcerptsRefs,
      })
    >;
typedef $$FavouriteSongsTableCreateCompanionBuilder =
    FavouriteSongsCompanion Function({
      Value<int> songId,
      required int position,
    });
typedef $$FavouriteSongsTableUpdateCompanionBuilder =
    FavouriteSongsCompanion Function({Value<int> songId, Value<int> position});

final class $$FavouriteSongsTableReferences
    extends BaseReferences<_$AppDatabase, $FavouriteSongsTable, FavouriteSong> {
  $$FavouriteSongsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SongsTable _songIdTable(_$AppDatabase db) =>
      db.songs.createAlias('favourite_songs__song_id__songs__id');

  $$SongsTableProcessedTableManager get songId {
    final $_column = $_itemColumn<int>('song_id')!;

    final manager = $$SongsTableTableManager(
      $_db,
      $_db.songs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_songIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FavouriteSongsTableFilterComposer
    extends Composer<_$AppDatabase, $FavouriteSongsTable> {
  $$FavouriteSongsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$SongsTableFilterComposer get songId {
    final $$SongsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableFilterComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavouriteSongsTableOrderingComposer
    extends Composer<_$AppDatabase, $FavouriteSongsTable> {
  $$FavouriteSongsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$SongsTableOrderingComposer get songId {
    final $$SongsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableOrderingComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavouriteSongsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavouriteSongsTable> {
  $$FavouriteSongsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$SongsTableAnnotationComposer get songId {
    final $$SongsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableAnnotationComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavouriteSongsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavouriteSongsTable,
          FavouriteSong,
          $$FavouriteSongsTableFilterComposer,
          $$FavouriteSongsTableOrderingComposer,
          $$FavouriteSongsTableAnnotationComposer,
          $$FavouriteSongsTableCreateCompanionBuilder,
          $$FavouriteSongsTableUpdateCompanionBuilder,
          (FavouriteSong, $$FavouriteSongsTableReferences),
          FavouriteSong,
          PrefetchHooks Function({bool songId})
        > {
  $$FavouriteSongsTableTableManager(
    _$AppDatabase db,
    $FavouriteSongsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavouriteSongsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavouriteSongsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavouriteSongsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> songId = const Value.absent(),
            Value<int> position = const Value.absent(),
          }) => FavouriteSongsCompanion(songId: songId, position: position),
          createCompanionCallback:
              ({
                Value<int> songId = const Value.absent(),
                required int position,
              }) => FavouriteSongsCompanion.insert(
                songId: songId,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavouriteSongsTable, FavouriteSong>(table),
                  $$FavouriteSongsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({songId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (songId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.songId,
                        referencedTable: $$FavouriteSongsTableReferences
                            ._songIdTable(db),
                        referencedColumn: $$FavouriteSongsTableReferences
                            ._songIdTable(db)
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
        ),
      );
}

typedef $$FavouriteSongsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavouriteSongsTable,
      FavouriteSong,
      $$FavouriteSongsTableFilterComposer,
      $$FavouriteSongsTableOrderingComposer,
      $$FavouriteSongsTableAnnotationComposer,
      $$FavouriteSongsTableCreateCompanionBuilder,
      $$FavouriteSongsTableUpdateCompanionBuilder,
      (FavouriteSong, $$FavouriteSongsTableReferences),
      FavouriteSong,
      PrefetchHooks Function({bool songId})
    >;
typedef $$RecentSongsTableCreateCompanionBuilder =
    RecentSongsCompanion Function({Value<int> songId, required int position});
typedef $$RecentSongsTableUpdateCompanionBuilder =
    RecentSongsCompanion Function({Value<int> songId, Value<int> position});

final class $$RecentSongsTableReferences
    extends BaseReferences<_$AppDatabase, $RecentSongsTable, RecentSong> {
  $$RecentSongsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SongsTable _songIdTable(_$AppDatabase db) =>
      db.songs.createAlias('recent_songs__song_id__songs__id');

  $$SongsTableProcessedTableManager get songId {
    final $_column = $_itemColumn<int>('song_id')!;

    final manager = $$SongsTableTableManager(
      $_db,
      $_db.songs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_songIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecentSongsTableFilterComposer
    extends Composer<_$AppDatabase, $RecentSongsTable> {
  $$RecentSongsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$SongsTableFilterComposer get songId {
    final $$SongsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableFilterComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecentSongsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecentSongsTable> {
  $$RecentSongsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$SongsTableOrderingComposer get songId {
    final $$SongsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableOrderingComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecentSongsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecentSongsTable> {
  $$RecentSongsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$SongsTableAnnotationComposer get songId {
    final $$SongsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableAnnotationComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecentSongsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecentSongsTable,
          RecentSong,
          $$RecentSongsTableFilterComposer,
          $$RecentSongsTableOrderingComposer,
          $$RecentSongsTableAnnotationComposer,
          $$RecentSongsTableCreateCompanionBuilder,
          $$RecentSongsTableUpdateCompanionBuilder,
          (RecentSong, $$RecentSongsTableReferences),
          RecentSong,
          PrefetchHooks Function({bool songId})
        > {
  $$RecentSongsTableTableManager(_$AppDatabase db, $RecentSongsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecentSongsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecentSongsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecentSongsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> songId = const Value.absent(),
            Value<int> position = const Value.absent(),
          }) => RecentSongsCompanion(songId: songId, position: position),
          createCompanionCallback: ({
            Value<int> songId = const Value.absent(),
            required int position,
          }) => RecentSongsCompanion.insert(songId: songId, position: position),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecentSongsTable, RecentSong>(table),
                  $$RecentSongsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({songId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (songId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.songId,
                        referencedTable: $$RecentSongsTableReferences
                            ._songIdTable(db),
                        referencedColumn: $$RecentSongsTableReferences
                            ._songIdTable(db)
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
        ),
      );
}

typedef $$RecentSongsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecentSongsTable,
      RecentSong,
      $$RecentSongsTableFilterComposer,
      $$RecentSongsTableOrderingComposer,
      $$RecentSongsTableAnnotationComposer,
      $$RecentSongsTableCreateCompanionBuilder,
      $$RecentSongsTableUpdateCompanionBuilder,
      (RecentSong, $$RecentSongsTableReferences),
      RecentSong,
      PrefetchHooks Function({bool songId})
    >;
typedef $$SavedLyricExcerptsTableCreateCompanionBuilder =
    SavedLyricExcerptsCompanion Function({
      Value<int> id,
      required int songId,
      required String lyrics,
      required int position,
    });
typedef $$SavedLyricExcerptsTableUpdateCompanionBuilder =
    SavedLyricExcerptsCompanion Function({
      Value<int> id,
      Value<int> songId,
      Value<String> lyrics,
      Value<int> position,
    });

final class $$SavedLyricExcerptsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SavedLyricExcerptsTable,
          SavedLyricExcerpt
        > {
  $$SavedLyricExcerptsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SongsTable _songIdTable(_$AppDatabase db) =>
      db.songs.createAlias('saved_lyric_excerpts__song_id__songs__id');

  $$SongsTableProcessedTableManager get songId {
    final $_column = $_itemColumn<int>('song_id')!;

    final manager = $$SongsTableTableManager(
      $_db,
      $_db.songs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_songIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SavedLyricExcerptsTableFilterComposer
    extends Composer<_$AppDatabase, $SavedLyricExcerptsTable> {
  $$SavedLyricExcerptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$SongsTableFilterComposer get songId {
    final $$SongsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableFilterComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedLyricExcerptsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedLyricExcerptsTable> {
  $$SavedLyricExcerptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$SongsTableOrderingComposer get songId {
    final $$SongsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableOrderingComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedLyricExcerptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedLyricExcerptsTable> {
  $$SavedLyricExcerptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lyrics =>
      $composableBuilder(column: $table.lyrics, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$SongsTableAnnotationComposer get songId {
    final $$SongsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.songId,
      referencedTable: $db.songs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SongsTableAnnotationComposer(
            $db: $db,
            $table: $db.songs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedLyricExcerptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedLyricExcerptsTable,
          SavedLyricExcerpt,
          $$SavedLyricExcerptsTableFilterComposer,
          $$SavedLyricExcerptsTableOrderingComposer,
          $$SavedLyricExcerptsTableAnnotationComposer,
          $$SavedLyricExcerptsTableCreateCompanionBuilder,
          $$SavedLyricExcerptsTableUpdateCompanionBuilder,
          (SavedLyricExcerpt, $$SavedLyricExcerptsTableReferences),
          SavedLyricExcerpt,
          PrefetchHooks Function({bool songId})
        > {
  $$SavedLyricExcerptsTableTableManager(
    _$AppDatabase db,
    $SavedLyricExcerptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedLyricExcerptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedLyricExcerptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedLyricExcerptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> songId = const Value.absent(),
                Value<String> lyrics = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => SavedLyricExcerptsCompanion(
                id: id,
                songId: songId,
                lyrics: lyrics,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int songId,
                required String lyrics,
                required int position,
              }) => SavedLyricExcerptsCompanion.insert(
                id: id,
                songId: songId,
                lyrics: lyrics,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedLyricExcerptsTable, SavedLyricExcerpt>(
                    table,
                  ),
                  $$SavedLyricExcerptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({songId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (songId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.songId,
                        referencedTable: $$SavedLyricExcerptsTableReferences
                            ._songIdTable(db),
                        referencedColumn: $$SavedLyricExcerptsTableReferences
                            ._songIdTable(db)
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
        ),
      );
}

typedef $$SavedLyricExcerptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedLyricExcerptsTable,
      SavedLyricExcerpt,
      $$SavedLyricExcerptsTableFilterComposer,
      $$SavedLyricExcerptsTableOrderingComposer,
      $$SavedLyricExcerptsTableAnnotationComposer,
      $$SavedLyricExcerptsTableCreateCompanionBuilder,
      $$SavedLyricExcerptsTableUpdateCompanionBuilder,
      (SavedLyricExcerpt, $$SavedLyricExcerptsTableReferences),
      SavedLyricExcerpt,
      PrefetchHooks Function({bool songId})
    >;
typedef $$SearchHistoryEntriesTableCreateCompanionBuilder =
    SearchHistoryEntriesCompanion Function({
      required String normalizedQuery,
      required String query,
      required int position,
      Value<int> rowid,
    });
typedef $$SearchHistoryEntriesTableUpdateCompanionBuilder =
    SearchHistoryEntriesCompanion Function({
      Value<String> normalizedQuery,
      Value<String> query,
      Value<int> position,
      Value<int> rowid,
    });

class $$SearchHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SearchHistoryEntriesTable> {
  $$SearchHistoryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get normalizedQuery => $composableBuilder(
    column: $table.normalizedQuery,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SearchHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SearchHistoryEntriesTable> {
  $$SearchHistoryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get normalizedQuery => $composableBuilder(
    column: $table.normalizedQuery,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SearchHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SearchHistoryEntriesTable> {
  $$SearchHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get normalizedQuery => $composableBuilder(
    column: $table.normalizedQuery,
    builder: (column) => column,
  );

  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$SearchHistoryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SearchHistoryEntriesTable,
          SearchHistoryEntry,
          $$SearchHistoryEntriesTableFilterComposer,
          $$SearchHistoryEntriesTableOrderingComposer,
          $$SearchHistoryEntriesTableAnnotationComposer,
          $$SearchHistoryEntriesTableCreateCompanionBuilder,
          $$SearchHistoryEntriesTableUpdateCompanionBuilder,
          (
            SearchHistoryEntry,
            BaseReferences<
              _$AppDatabase,
              $SearchHistoryEntriesTable,
              SearchHistoryEntry
            >,
          ),
          SearchHistoryEntry,
          PrefetchHooks Function()
        > {
  $$SearchHistoryEntriesTableTableManager(
    _$AppDatabase db,
    $SearchHistoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SearchHistoryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SearchHistoryEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SearchHistoryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> normalizedQuery = const Value.absent(),
                Value<String> query = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryEntriesCompanion(
                normalizedQuery: normalizedQuery,
                query: query,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String normalizedQuery,
                required String query,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryEntriesCompanion.insert(
                normalizedQuery: normalizedQuery,
                query: query,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SearchHistoryEntriesTable, SearchHistoryEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SearchHistoryEntriesTable,
                    SearchHistoryEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SearchHistoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SearchHistoryEntriesTable,
      SearchHistoryEntry,
      $$SearchHistoryEntriesTableFilterComposer,
      $$SearchHistoryEntriesTableOrderingComposer,
      $$SearchHistoryEntriesTableAnnotationComposer,
      $$SearchHistoryEntriesTableCreateCompanionBuilder,
      $$SearchHistoryEntriesTableUpdateCompanionBuilder,
      (
        SearchHistoryEntry,
        BaseReferences<
          _$AppDatabase,
          $SearchHistoryEntriesTable,
          SearchHistoryEntry
        >,
      ),
      SearchHistoryEntry,
      PrefetchHooks Function()
    >;
typedef $$StorageMigrationsTableCreateCompanionBuilder =
    StorageMigrationsCompanion Function({
      required String key,
      Value<int> rowid,
    });
typedef $$StorageMigrationsTableUpdateCompanionBuilder =
    StorageMigrationsCompanion Function({Value<String> key, Value<int> rowid});

class $$StorageMigrationsTableFilterComposer
    extends Composer<_$AppDatabase, $StorageMigrationsTable> {
  $$StorageMigrationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StorageMigrationsTableOrderingComposer
    extends Composer<_$AppDatabase, $StorageMigrationsTable> {
  $$StorageMigrationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StorageMigrationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StorageMigrationsTable> {
  $$StorageMigrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);
}

class $$StorageMigrationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StorageMigrationsTable,
          StorageMigration,
          $$StorageMigrationsTableFilterComposer,
          $$StorageMigrationsTableOrderingComposer,
          $$StorageMigrationsTableAnnotationComposer,
          $$StorageMigrationsTableCreateCompanionBuilder,
          $$StorageMigrationsTableUpdateCompanionBuilder,
          (
            StorageMigration,
            BaseReferences<
              _$AppDatabase,
              $StorageMigrationsTable,
              StorageMigration
            >,
          ),
          StorageMigration,
          PrefetchHooks Function()
        > {
  $$StorageMigrationsTableTableManager(
    _$AppDatabase db,
    $StorageMigrationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StorageMigrationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StorageMigrationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StorageMigrationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => StorageMigrationsCompanion(key: key, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            Value<int> rowid = const Value.absent(),
          }) => StorageMigrationsCompanion.insert(key: key, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StorageMigrationsTable, StorageMigration>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StorageMigrationsTable,
                    StorageMigration
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StorageMigrationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StorageMigrationsTable,
      StorageMigration,
      $$StorageMigrationsTableFilterComposer,
      $$StorageMigrationsTableOrderingComposer,
      $$StorageMigrationsTableAnnotationComposer,
      $$StorageMigrationsTableCreateCompanionBuilder,
      $$StorageMigrationsTableUpdateCompanionBuilder,
      (
        StorageMigration,
        BaseReferences<
          _$AppDatabase,
          $StorageMigrationsTable,
          StorageMigration
        >,
      ),
      StorageMigration,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SongsTableTableManager get songs =>
      $$SongsTableTableManager(_db, _db.songs);
  $$FavouriteSongsTableTableManager get favouriteSongs =>
      $$FavouriteSongsTableTableManager(_db, _db.favouriteSongs);
  $$RecentSongsTableTableManager get recentSongs =>
      $$RecentSongsTableTableManager(_db, _db.recentSongs);
  $$SavedLyricExcerptsTableTableManager get savedLyricExcerpts =>
      $$SavedLyricExcerptsTableTableManager(_db, _db.savedLyricExcerpts);
  $$SearchHistoryEntriesTableTableManager get searchHistoryEntries =>
      $$SearchHistoryEntriesTableTableManager(_db, _db.searchHistoryEntries);
  $$StorageMigrationsTableTableManager get storageMigrations =>
      $$StorageMigrationsTableTableManager(_db, _db.storageMigrations);
}
