// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../library_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedLines {

 SongMetadata get song; String get text;
/// Create a copy of SavedLines
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedLinesCopyWith<SavedLines> get copyWith => _$SavedLinesCopyWithImpl<SavedLines>(this as SavedLines, _$identity);

  /// Serializes this SavedLines to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavedLines;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedLines&&(identical(other.song, _this.song) || other.song == _this.song)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavedLines;
  return Object.hash(runtimeType,_this.song,_this.text);
}

@override
String toString() {
  final _this = this as SavedLines;
  return 'SavedLines(song: ${_this.song}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $SavedLinesCopyWith<$Res>  {
  factory $SavedLinesCopyWith(SavedLines value, $Res Function(SavedLines) _then) = _$SavedLinesCopyWithImpl;
@useResult
$Res call({
 SongMetadata song, String text
});


$SongMetadataCopyWith<$Res> get song;

}
/// @nodoc
class _$SavedLinesCopyWithImpl<$Res>
    implements $SavedLinesCopyWith<$Res> {
  _$SavedLinesCopyWithImpl(this._self, this._then);

  final SavedLines _self;
  final $Res Function(SavedLines) _then;

/// Create a copy of SavedLines
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? song = null,Object? text = null,}) {
  return _then(SavedLines(
song: null == song ? _self.song : song // ignore: cast_nullable_to_non_nullable
as SongMetadata,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of SavedLines
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SongMetadataCopyWith<$Res> get song {
  
  return $SongMetadataCopyWith<$Res>(_self.song, (value) {
    return _then(_self.copyWith(song: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavedLines].
extension SavedLinesPatterns on SavedLines {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedLines value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedLines() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedLines value)  $default,){
final _that = this;
switch (_that) {
case _SavedLines():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedLines value)?  $default,){
final _that = this;
switch (_that) {
case _SavedLines() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SongMetadata song,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedLines() when $default != null:
return $default(_that.song,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SongMetadata song,  String text)  $default,) {final _that = this;
switch (_that) {
case _SavedLines():
return $default(_that.song,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SongMetadata song,  String text)?  $default,) {final _that = this;
switch (_that) {
case _SavedLines() when $default != null:
return $default(_that.song,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SavedLines implements SavedLines {
  const _SavedLines({required this.song, required this.text});
  factory _SavedLines.fromJson(Map<String, dynamic> json) => _$SavedLinesFromJson(json);

@override final  SongMetadata song;
@override final  String text;

/// Create a copy of SavedLines
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedLinesCopyWith<_SavedLines> get copyWith => __$SavedLinesCopyWithImpl<_SavedLines>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedLinesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedLines&&(identical(other.song, song) || other.song == song)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,song,text);
}

@override
String toString() {
    return 'SavedLines(song: $song, text: $text)';
}


}

/// @nodoc
abstract mixin class _$SavedLinesCopyWith<$Res> implements $SavedLinesCopyWith<$Res> {
  factory _$SavedLinesCopyWith(_SavedLines value, $Res Function(_SavedLines) _then) = __$SavedLinesCopyWithImpl;
@override @useResult
$Res call({
 SongMetadata song, String text
});


@override $SongMetadataCopyWith<$Res> get song;

}
/// @nodoc
class __$SavedLinesCopyWithImpl<$Res>
    implements _$SavedLinesCopyWith<$Res> {
  __$SavedLinesCopyWithImpl(this._self, this._then);

  final _SavedLines _self;
  final $Res Function(_SavedLines) _then;

/// Create a copy of SavedLines
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? song = null,Object? text = null,}) {
  return _then(_SavedLines(
song: null == song ? _self.song : song // ignore: cast_nullable_to_non_nullable
as SongMetadata,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of SavedLines
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SongMetadataCopyWith<$Res> get song {
  
  return $SongMetadataCopyWith<$Res>(_self.song, (value) {
    return _then(_self.copyWith(song: value));
  });
}
}


/// @nodoc
mixin _$LibraryData {

 List<SongMetadata> get favourites; List<SongMetadata> get recent; List<SavedLines> get lines;
/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<LibraryData> get copyWith => _$LibraryDataCopyWithImpl<LibraryData>(this as LibraryData, _$identity);

  /// Serializes this LibraryData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryData&&const DeepCollectionEquality().equals(other.favourites, _this.favourites)&&const DeepCollectionEquality().equals(other.recent, _this.recent)&&const DeepCollectionEquality().equals(other.lines, _this.lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryData;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.favourites),const DeepCollectionEquality().hash(_this.recent),const DeepCollectionEquality().hash(_this.lines));
}

@override
String toString() {
  final _this = this as LibraryData;
  return 'LibraryData(favourites: ${_this.favourites}, recent: ${_this.recent}, lines: ${_this.lines})';
}


}

/// @nodoc
abstract mixin class $LibraryDataCopyWith<$Res>  {
  factory $LibraryDataCopyWith(LibraryData value, $Res Function(LibraryData) _then) = _$LibraryDataCopyWithImpl;
@useResult
$Res call({
 List<SongMetadata> favourites, List<SongMetadata> recent, List<SavedLines> lines
});




}
/// @nodoc
class _$LibraryDataCopyWithImpl<$Res>
    implements $LibraryDataCopyWith<$Res> {
  _$LibraryDataCopyWithImpl(this._self, this._then);

  final LibraryData _self;
  final $Res Function(LibraryData) _then;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favourites = null,Object? recent = null,Object? lines = null,}) {
  return _then(LibraryData(
favourites: null == favourites ? _self.favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<SavedLines>,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryData].
extension LibraryDataPatterns on LibraryData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryData value)  $default,){
final _that = this;
switch (_that) {
case _LibraryData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryData value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SongMetadata> favourites,  List<SongMetadata> recent,  List<SavedLines> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that.favourites,_that.recent,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SongMetadata> favourites,  List<SongMetadata> recent,  List<SavedLines> lines)  $default,) {final _that = this;
switch (_that) {
case _LibraryData():
return $default(_that.favourites,_that.recent,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SongMetadata> favourites,  List<SongMetadata> recent,  List<SavedLines> lines)?  $default,) {final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that.favourites,_that.recent,_that.lines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryData implements LibraryData {
  const _LibraryData({ List<SongMetadata> favourites = const <SongMetadata>[],  List<SongMetadata> recent = const <SongMetadata>[],  List<SavedLines> lines = const <SavedLines>[]}): _favourites = favourites,_recent = recent,_lines = lines;
  factory _LibraryData.fromJson(Map<String, dynamic> json) => _$LibraryDataFromJson(json);

 final  List<SongMetadata> _favourites;
@override@JsonKey() List<SongMetadata> get favourites {
  if (_favourites is EqualUnmodifiableListView) return _favourites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favourites);
}

 final  List<SongMetadata> _recent;
@override@JsonKey() List<SongMetadata> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}

 final  List<SavedLines> _lines;
@override@JsonKey() List<SavedLines> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryDataCopyWith<_LibraryData> get copyWith => __$LibraryDataCopyWithImpl<_LibraryData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryData&&const DeepCollectionEquality().equals(other.favourites, _favourites)&&const DeepCollectionEquality().equals(other.recent, _recent)&&const DeepCollectionEquality().equals(other.lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_favourites),const DeepCollectionEquality().hash(_recent),const DeepCollectionEquality().hash(_lines));
}

@override
String toString() {
    return 'LibraryData(favourites: $favourites, recent: $recent, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$LibraryDataCopyWith<$Res> implements $LibraryDataCopyWith<$Res> {
  factory _$LibraryDataCopyWith(_LibraryData value, $Res Function(_LibraryData) _then) = __$LibraryDataCopyWithImpl;
@override @useResult
$Res call({
 List<SongMetadata> favourites, List<SongMetadata> recent, List<SavedLines> lines
});




}
/// @nodoc
class __$LibraryDataCopyWithImpl<$Res>
    implements _$LibraryDataCopyWith<$Res> {
  __$LibraryDataCopyWithImpl(this._self, this._then);

  final _LibraryData _self;
  final $Res Function(_LibraryData) _then;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favourites = null,Object? recent = null,Object? lines = null,}) {
  return _then(_LibraryData(
favourites: null == favourites ? _self._favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<SavedLines>,
  ));
}


}

// dart format on
