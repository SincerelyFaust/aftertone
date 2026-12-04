// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../song.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Song {

 int get id; String get trackName; String get artistName; String get albumName; double get duration; bool get instrumental; String? get plainLyrics; String? get syncedLyrics;
/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongCopyWith<Song> get copyWith => _$SongCopyWithImpl<Song>(this as Song, _$identity);

  /// Serializes this Song to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Song;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Song&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.trackName, _this.trackName) || other.trackName == _this.trackName)&&(identical(other.artistName, _this.artistName) || other.artistName == _this.artistName)&&(identical(other.albumName, _this.albumName) || other.albumName == _this.albumName)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.instrumental, _this.instrumental) || other.instrumental == _this.instrumental)&&(identical(other.plainLyrics, _this.plainLyrics) || other.plainLyrics == _this.plainLyrics)&&(identical(other.syncedLyrics, _this.syncedLyrics) || other.syncedLyrics == _this.syncedLyrics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Song;
  return Object.hash(runtimeType,_this.id,_this.trackName,_this.artistName,_this.albumName,_this.duration,_this.instrumental,_this.plainLyrics,_this.syncedLyrics);
}

@override
String toString() {
  final _this = this as Song;
  return 'Song(id: ${_this.id}, trackName: ${_this.trackName}, artistName: ${_this.artistName}, albumName: ${_this.albumName}, duration: ${_this.duration}, instrumental: ${_this.instrumental}, plainLyrics: ${_this.plainLyrics}, syncedLyrics: ${_this.syncedLyrics})';
}


}

/// @nodoc
abstract mixin class $SongCopyWith<$Res>  {
  factory $SongCopyWith(Song value, $Res Function(Song) _then) = _$SongCopyWithImpl;
@useResult
$Res call({
 int id, String trackName, String artistName, String albumName, double duration, bool instrumental, String? plainLyrics, String? syncedLyrics
});




}
/// @nodoc
class _$SongCopyWithImpl<$Res>
    implements $SongCopyWith<$Res> {
  _$SongCopyWithImpl(this._self, this._then);

  final Song _self;
  final $Res Function(Song) _then;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? trackName = null,Object? artistName = null,Object? albumName = null,Object? duration = null,Object? instrumental = null,Object? plainLyrics = freezed,Object? syncedLyrics = freezed,}) {
  return _then(Song(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,instrumental: null == instrumental ? _self.instrumental : instrumental // ignore: cast_nullable_to_non_nullable
as bool,plainLyrics: freezed == plainLyrics ? _self.plainLyrics : plainLyrics // ignore: cast_nullable_to_non_nullable
as String?,syncedLyrics: freezed == syncedLyrics ? _self.syncedLyrics : syncedLyrics // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Song].
extension SongPatterns on Song {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Song value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Song value)  $default,){
final _that = this;
switch (_that) {
case _Song():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Song value)?  $default,){
final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String trackName,  String artistName,  String albumName,  double duration,  bool instrumental,  String? plainLyrics,  String? syncedLyrics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName,_that.duration,_that.instrumental,_that.plainLyrics,_that.syncedLyrics);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String trackName,  String artistName,  String albumName,  double duration,  bool instrumental,  String? plainLyrics,  String? syncedLyrics)  $default,) {final _that = this;
switch (_that) {
case _Song():
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName,_that.duration,_that.instrumental,_that.plainLyrics,_that.syncedLyrics);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String trackName,  String artistName,  String albumName,  double duration,  bool instrumental,  String? plainLyrics,  String? syncedLyrics)?  $default,) {final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName,_that.duration,_that.instrumental,_that.plainLyrics,_that.syncedLyrics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Song extends Song {
  const _Song({required this.id, this.trackName = '', this.artistName = '', this.albumName = '', this.duration = 0.0, this.instrumental = false, this.plainLyrics, this.syncedLyrics}): super._();
  factory _Song.fromJson(Map<String, dynamic> json) => _$SongFromJson(json);

@override final  int id;
@override@JsonKey() final  String trackName;
@override@JsonKey() final  String artistName;
@override@JsonKey() final  String albumName;
@override@JsonKey() final  double duration;
@override@JsonKey() final  bool instrumental;
@override final  String? plainLyrics;
@override final  String? syncedLyrics;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongCopyWith<_Song> get copyWith => __$SongCopyWithImpl<_Song>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Song&&(identical(other.id, id) || other.id == id)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.artistName, artistName) || other.artistName == artistName)&&(identical(other.albumName, albumName) || other.albumName == albumName)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.instrumental, instrumental) || other.instrumental == instrumental)&&(identical(other.plainLyrics, plainLyrics) || other.plainLyrics == plainLyrics)&&(identical(other.syncedLyrics, syncedLyrics) || other.syncedLyrics == syncedLyrics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,trackName,artistName,albumName,duration,instrumental,plainLyrics,syncedLyrics);
}

@override
String toString() {
    return 'Song(id: $id, trackName: $trackName, artistName: $artistName, albumName: $albumName, duration: $duration, instrumental: $instrumental, plainLyrics: $plainLyrics, syncedLyrics: $syncedLyrics)';
}


}

/// @nodoc
abstract mixin class _$SongCopyWith<$Res> implements $SongCopyWith<$Res> {
  factory _$SongCopyWith(_Song value, $Res Function(_Song) _then) = __$SongCopyWithImpl;
@override @useResult
$Res call({
 int id, String trackName, String artistName, String albumName, double duration, bool instrumental, String? plainLyrics, String? syncedLyrics
});




}
/// @nodoc
class __$SongCopyWithImpl<$Res>
    implements _$SongCopyWith<$Res> {
  __$SongCopyWithImpl(this._self, this._then);

  final _Song _self;
  final $Res Function(_Song) _then;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? trackName = null,Object? artistName = null,Object? albumName = null,Object? duration = null,Object? instrumental = null,Object? plainLyrics = freezed,Object? syncedLyrics = freezed,}) {
  return _then(_Song(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,instrumental: null == instrumental ? _self.instrumental : instrumental // ignore: cast_nullable_to_non_nullable
as bool,plainLyrics: freezed == plainLyrics ? _self.plainLyrics : plainLyrics // ignore: cast_nullable_to_non_nullable
as String?,syncedLyrics: freezed == syncedLyrics ? _self.syncedLyrics : syncedLyrics // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
