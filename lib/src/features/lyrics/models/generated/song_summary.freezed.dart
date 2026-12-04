// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../song_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SongSummary {

 int get id; String get trackName; String get artistName; String get albumName; double get duration; bool get instrumental; bool get hasWordSync; bool get hasPlainLyrics; bool get hasSyncedLyrics; bool get hasLyricsfile;
/// Create a copy of SongSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongSummaryCopyWith<SongSummary> get copyWith => _$SongSummaryCopyWithImpl<SongSummary>(this as SongSummary, _$identity);

  /// Serializes this SongSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SongSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.trackName, _this.trackName) || other.trackName == _this.trackName)&&(identical(other.artistName, _this.artistName) || other.artistName == _this.artistName)&&(identical(other.albumName, _this.albumName) || other.albumName == _this.albumName)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.instrumental, _this.instrumental) || other.instrumental == _this.instrumental)&&(identical(other.hasWordSync, _this.hasWordSync) || other.hasWordSync == _this.hasWordSync)&&(identical(other.hasPlainLyrics, _this.hasPlainLyrics) || other.hasPlainLyrics == _this.hasPlainLyrics)&&(identical(other.hasSyncedLyrics, _this.hasSyncedLyrics) || other.hasSyncedLyrics == _this.hasSyncedLyrics)&&(identical(other.hasLyricsfile, _this.hasLyricsfile) || other.hasLyricsfile == _this.hasLyricsfile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SongSummary;
  return Object.hash(runtimeType,_this.id,_this.trackName,_this.artistName,_this.albumName,_this.duration,_this.instrumental,_this.hasWordSync,_this.hasPlainLyrics,_this.hasSyncedLyrics,_this.hasLyricsfile);
}

@override
String toString() {
  final _this = this as SongSummary;
  return 'SongSummary(id: ${_this.id}, trackName: ${_this.trackName}, artistName: ${_this.artistName}, albumName: ${_this.albumName}, duration: ${_this.duration}, instrumental: ${_this.instrumental}, hasWordSync: ${_this.hasWordSync}, hasPlainLyrics: ${_this.hasPlainLyrics}, hasSyncedLyrics: ${_this.hasSyncedLyrics}, hasLyricsfile: ${_this.hasLyricsfile})';
}


}

/// @nodoc
abstract mixin class $SongSummaryCopyWith<$Res>  {
  factory $SongSummaryCopyWith(SongSummary value, $Res Function(SongSummary) _then) = _$SongSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String trackName, String artistName, String albumName, double duration, bool instrumental, bool hasWordSync, bool hasPlainLyrics, bool hasSyncedLyrics, bool hasLyricsfile
});




}
/// @nodoc
class _$SongSummaryCopyWithImpl<$Res>
    implements $SongSummaryCopyWith<$Res> {
  _$SongSummaryCopyWithImpl(this._self, this._then);

  final SongSummary _self;
  final $Res Function(SongSummary) _then;

/// Create a copy of SongSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? trackName = null,Object? artistName = null,Object? albumName = null,Object? duration = null,Object? instrumental = null,Object? hasWordSync = null,Object? hasPlainLyrics = null,Object? hasSyncedLyrics = null,Object? hasLyricsfile = null,}) {
  return _then(SongSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,instrumental: null == instrumental ? _self.instrumental : instrumental // ignore: cast_nullable_to_non_nullable
as bool,hasWordSync: null == hasWordSync ? _self.hasWordSync : hasWordSync // ignore: cast_nullable_to_non_nullable
as bool,hasPlainLyrics: null == hasPlainLyrics ? _self.hasPlainLyrics : hasPlainLyrics // ignore: cast_nullable_to_non_nullable
as bool,hasSyncedLyrics: null == hasSyncedLyrics ? _self.hasSyncedLyrics : hasSyncedLyrics // ignore: cast_nullable_to_non_nullable
as bool,hasLyricsfile: null == hasLyricsfile ? _self.hasLyricsfile : hasLyricsfile // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SongSummary].
extension SongSummaryPatterns on SongSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SongSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SongSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SongSummary value)  $default,){
final _that = this;
switch (_that) {
case _SongSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SongSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SongSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String trackName,  String artistName,  String albumName,  double duration,  bool instrumental,  bool hasWordSync,  bool hasPlainLyrics,  bool hasSyncedLyrics,  bool hasLyricsfile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SongSummary() when $default != null:
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName,_that.duration,_that.instrumental,_that.hasWordSync,_that.hasPlainLyrics,_that.hasSyncedLyrics,_that.hasLyricsfile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String trackName,  String artistName,  String albumName,  double duration,  bool instrumental,  bool hasWordSync,  bool hasPlainLyrics,  bool hasSyncedLyrics,  bool hasLyricsfile)  $default,) {final _that = this;
switch (_that) {
case _SongSummary():
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName,_that.duration,_that.instrumental,_that.hasWordSync,_that.hasPlainLyrics,_that.hasSyncedLyrics,_that.hasLyricsfile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String trackName,  String artistName,  String albumName,  double duration,  bool instrumental,  bool hasWordSync,  bool hasPlainLyrics,  bool hasSyncedLyrics,  bool hasLyricsfile)?  $default,) {final _that = this;
switch (_that) {
case _SongSummary() when $default != null:
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName,_that.duration,_that.instrumental,_that.hasWordSync,_that.hasPlainLyrics,_that.hasSyncedLyrics,_that.hasLyricsfile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SongSummary extends SongSummary {
  const _SongSummary({required this.id, this.trackName = '', this.artistName = '', this.albumName = '', this.duration = 0.0, this.instrumental = false, this.hasWordSync = false, this.hasPlainLyrics = false, this.hasSyncedLyrics = false, this.hasLyricsfile = false}): super._();
  factory _SongSummary.fromJson(Map<String, dynamic> json) => _$SongSummaryFromJson(json);

@override final  int id;
@override@JsonKey() final  String trackName;
@override@JsonKey() final  String artistName;
@override@JsonKey() final  String albumName;
@override@JsonKey() final  double duration;
@override@JsonKey() final  bool instrumental;
@override@JsonKey() final  bool hasWordSync;
@override@JsonKey() final  bool hasPlainLyrics;
@override@JsonKey() final  bool hasSyncedLyrics;
@override@JsonKey() final  bool hasLyricsfile;

/// Create a copy of SongSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongSummaryCopyWith<_SongSummary> get copyWith => __$SongSummaryCopyWithImpl<_SongSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SongSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.artistName, artistName) || other.artistName == artistName)&&(identical(other.albumName, albumName) || other.albumName == albumName)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.instrumental, instrumental) || other.instrumental == instrumental)&&(identical(other.hasWordSync, hasWordSync) || other.hasWordSync == hasWordSync)&&(identical(other.hasPlainLyrics, hasPlainLyrics) || other.hasPlainLyrics == hasPlainLyrics)&&(identical(other.hasSyncedLyrics, hasSyncedLyrics) || other.hasSyncedLyrics == hasSyncedLyrics)&&(identical(other.hasLyricsfile, hasLyricsfile) || other.hasLyricsfile == hasLyricsfile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,trackName,artistName,albumName,duration,instrumental,hasWordSync,hasPlainLyrics,hasSyncedLyrics,hasLyricsfile);
}

@override
String toString() {
    return 'SongSummary(id: $id, trackName: $trackName, artistName: $artistName, albumName: $albumName, duration: $duration, instrumental: $instrumental, hasWordSync: $hasWordSync, hasPlainLyrics: $hasPlainLyrics, hasSyncedLyrics: $hasSyncedLyrics, hasLyricsfile: $hasLyricsfile)';
}


}

/// @nodoc
abstract mixin class _$SongSummaryCopyWith<$Res> implements $SongSummaryCopyWith<$Res> {
  factory _$SongSummaryCopyWith(_SongSummary value, $Res Function(_SongSummary) _then) = __$SongSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String trackName, String artistName, String albumName, double duration, bool instrumental, bool hasWordSync, bool hasPlainLyrics, bool hasSyncedLyrics, bool hasLyricsfile
});




}
/// @nodoc
class __$SongSummaryCopyWithImpl<$Res>
    implements _$SongSummaryCopyWith<$Res> {
  __$SongSummaryCopyWithImpl(this._self, this._then);

  final _SongSummary _self;
  final $Res Function(_SongSummary) _then;

/// Create a copy of SongSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? trackName = null,Object? artistName = null,Object? albumName = null,Object? duration = null,Object? instrumental = null,Object? hasWordSync = null,Object? hasPlainLyrics = null,Object? hasSyncedLyrics = null,Object? hasLyricsfile = null,}) {
  return _then(_SongSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,instrumental: null == instrumental ? _self.instrumental : instrumental // ignore: cast_nullable_to_non_nullable
as bool,hasWordSync: null == hasWordSync ? _self.hasWordSync : hasWordSync // ignore: cast_nullable_to_non_nullable
as bool,hasPlainLyrics: null == hasPlainLyrics ? _self.hasPlainLyrics : hasPlainLyrics // ignore: cast_nullable_to_non_nullable
as bool,hasSyncedLyrics: null == hasSyncedLyrics ? _self.hasSyncedLyrics : hasSyncedLyrics // ignore: cast_nullable_to_non_nullable
as bool,hasLyricsfile: null == hasLyricsfile ? _self.hasLyricsfile : hasLyricsfile // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
