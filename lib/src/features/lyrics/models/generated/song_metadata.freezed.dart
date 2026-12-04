// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../song_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SongMetadata {

 int get id; String get trackName; String get artistName; String get albumName;
/// Create a copy of SongMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongMetadataCopyWith<SongMetadata> get copyWith => _$SongMetadataCopyWithImpl<SongMetadata>(this as SongMetadata, _$identity);

  /// Serializes this SongMetadata to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SongMetadata;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongMetadata&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.trackName, _this.trackName) || other.trackName == _this.trackName)&&(identical(other.artistName, _this.artistName) || other.artistName == _this.artistName)&&(identical(other.albumName, _this.albumName) || other.albumName == _this.albumName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SongMetadata;
  return Object.hash(runtimeType,_this.id,_this.trackName,_this.artistName,_this.albumName);
}

@override
String toString() {
  final _this = this as SongMetadata;
  return 'SongMetadata(id: ${_this.id}, trackName: ${_this.trackName}, artistName: ${_this.artistName}, albumName: ${_this.albumName})';
}


}

/// @nodoc
abstract mixin class $SongMetadataCopyWith<$Res>  {
  factory $SongMetadataCopyWith(SongMetadata value, $Res Function(SongMetadata) _then) = _$SongMetadataCopyWithImpl;
@useResult
$Res call({
 int id, String trackName, String artistName, String albumName
});




}
/// @nodoc
class _$SongMetadataCopyWithImpl<$Res>
    implements $SongMetadataCopyWith<$Res> {
  _$SongMetadataCopyWithImpl(this._self, this._then);

  final SongMetadata _self;
  final $Res Function(SongMetadata) _then;

/// Create a copy of SongMetadata
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? trackName = null,Object? artistName = null,Object? albumName = null,}) {
  return _then(SongMetadata(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SongMetadata].
extension SongMetadataPatterns on SongMetadata {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SongMetadata value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SongMetadata() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SongMetadata value)  $default,){
final _that = this;
switch (_that) {
case _SongMetadata():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SongMetadata value)?  $default,){
final _that = this;
switch (_that) {
case _SongMetadata() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String trackName,  String artistName,  String albumName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SongMetadata() when $default != null:
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String trackName,  String artistName,  String albumName)  $default,) {final _that = this;
switch (_that) {
case _SongMetadata():
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String trackName,  String artistName,  String albumName)?  $default,) {final _that = this;
switch (_that) {
case _SongMetadata() when $default != null:
return $default(_that.id,_that.trackName,_that.artistName,_that.albumName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SongMetadata extends SongMetadata {
  const _SongMetadata({required this.id, this.trackName = '', this.artistName = '', this.albumName = ''}): super._();
  factory _SongMetadata.fromJson(Map<String, dynamic> json) => _$SongMetadataFromJson(json);

@override final  int id;
@override@JsonKey() final  String trackName;
@override@JsonKey() final  String artistName;
@override@JsonKey() final  String albumName;

/// Create a copy of SongMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongMetadataCopyWith<_SongMetadata> get copyWith => __$SongMetadataCopyWithImpl<_SongMetadata>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongMetadataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SongMetadata&&(identical(other.id, id) || other.id == id)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.artistName, artistName) || other.artistName == artistName)&&(identical(other.albumName, albumName) || other.albumName == albumName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,trackName,artistName,albumName);
}

@override
String toString() {
    return 'SongMetadata(id: $id, trackName: $trackName, artistName: $artistName, albumName: $albumName)';
}


}

/// @nodoc
abstract mixin class _$SongMetadataCopyWith<$Res> implements $SongMetadataCopyWith<$Res> {
  factory _$SongMetadataCopyWith(_SongMetadata value, $Res Function(_SongMetadata) _then) = __$SongMetadataCopyWithImpl;
@override @useResult
$Res call({
 int id, String trackName, String artistName, String albumName
});




}
/// @nodoc
class __$SongMetadataCopyWithImpl<$Res>
    implements _$SongMetadataCopyWith<$Res> {
  __$SongMetadataCopyWithImpl(this._self, this._then);

  final _SongMetadata _self;
  final $Res Function(_SongMetadata) _then;

/// Create a copy of SongMetadata
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? trackName = null,Object? artistName = null,Object? albumName = null,}) {
  return _then(_SongMetadata(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,albumName: null == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
