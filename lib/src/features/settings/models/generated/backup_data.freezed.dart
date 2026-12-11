// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../backup_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackupData {

 String get format; int get schemaVersion; String get appVersion; DateTime get exportedAt;@JsonKey(includeIfNull: false) List<SongMetadata>? get favourites;@JsonKey(includeIfNull: false) List<SavedLines>? get lines;@JsonKey(includeIfNull: false) List<SongMetadata>? get recent;@JsonKey(includeIfNull: false) List<String>? get searchHistory;@JsonKey(includeIfNull: false) BackupPreferences? get preferences;
/// Create a copy of BackupData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupDataCopyWith<BackupData> get copyWith => _$BackupDataCopyWithImpl<BackupData>(this as BackupData, _$identity);

  /// Serializes this BackupData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupData&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.appVersion, _this.appVersion) || other.appVersion == _this.appVersion)&&(identical(other.exportedAt, _this.exportedAt) || other.exportedAt == _this.exportedAt)&&const DeepCollectionEquality().equals(other.favourites, _this.favourites)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.recent, _this.recent)&&const DeepCollectionEquality().equals(other.searchHistory, _this.searchHistory)&&(identical(other.preferences, _this.preferences) || other.preferences == _this.preferences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupData;
  return Object.hash(runtimeType,_this.format,_this.schemaVersion,_this.appVersion,_this.exportedAt,const DeepCollectionEquality().hash(_this.favourites),const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.recent),const DeepCollectionEquality().hash(_this.searchHistory),_this.preferences);
}

@override
String toString() {
  final _this = this as BackupData;
  return 'BackupData(format: ${_this.format}, schemaVersion: ${_this.schemaVersion}, appVersion: ${_this.appVersion}, exportedAt: ${_this.exportedAt}, favourites: ${_this.favourites}, lines: ${_this.lines}, recent: ${_this.recent}, searchHistory: ${_this.searchHistory}, preferences: ${_this.preferences})';
}


}

/// @nodoc
abstract mixin class $BackupDataCopyWith<$Res>  {
  factory $BackupDataCopyWith(BackupData value, $Res Function(BackupData) _then) = _$BackupDataCopyWithImpl;
@useResult
$Res call({
 String format, int schemaVersion, String appVersion, DateTime exportedAt,@JsonKey(includeIfNull: false) List<SongMetadata>? favourites,@JsonKey(includeIfNull: false) List<SavedLines>? lines,@JsonKey(includeIfNull: false) List<SongMetadata>? recent,@JsonKey(includeIfNull: false) List<String>? searchHistory,@JsonKey(includeIfNull: false) BackupPreferences? preferences
});


$BackupPreferencesCopyWith<$Res>? get preferences;

}
/// @nodoc
class _$BackupDataCopyWithImpl<$Res>
    implements $BackupDataCopyWith<$Res> {
  _$BackupDataCopyWithImpl(this._self, this._then);

  final BackupData _self;
  final $Res Function(BackupData) _then;

/// Create a copy of BackupData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? format = null,Object? schemaVersion = null,Object? appVersion = null,Object? exportedAt = null,Object? favourites = freezed,Object? lines = freezed,Object? recent = freezed,Object? searchHistory = freezed,Object? preferences = freezed,}) {
  return _then(BackupData(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,favourites: freezed == favourites ? _self.favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<SavedLines>?,recent: freezed == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>?,searchHistory: freezed == searchHistory ? _self.searchHistory : searchHistory // ignore: cast_nullable_to_non_nullable
as List<String>?,preferences: freezed == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as BackupPreferences?,
  ));
}
/// Create a copy of BackupData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupPreferencesCopyWith<$Res>? get preferences {
    if (_self.preferences == null) {
    return null;
  }

  return $BackupPreferencesCopyWith<$Res>(_self.preferences!, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupData].
extension BackupDataPatterns on BackupData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupData value)  $default,){
final _that = this;
switch (_that) {
case _BackupData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupData value)?  $default,){
final _that = this;
switch (_that) {
case _BackupData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String format,  int schemaVersion,  String appVersion,  DateTime exportedAt, @JsonKey(includeIfNull: false)  List<SongMetadata>? favourites, @JsonKey(includeIfNull: false)  List<SavedLines>? lines, @JsonKey(includeIfNull: false)  List<SongMetadata>? recent, @JsonKey(includeIfNull: false)  List<String>? searchHistory, @JsonKey(includeIfNull: false)  BackupPreferences? preferences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupData() when $default != null:
return $default(_that.format,_that.schemaVersion,_that.appVersion,_that.exportedAt,_that.favourites,_that.lines,_that.recent,_that.searchHistory,_that.preferences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String format,  int schemaVersion,  String appVersion,  DateTime exportedAt, @JsonKey(includeIfNull: false)  List<SongMetadata>? favourites, @JsonKey(includeIfNull: false)  List<SavedLines>? lines, @JsonKey(includeIfNull: false)  List<SongMetadata>? recent, @JsonKey(includeIfNull: false)  List<String>? searchHistory, @JsonKey(includeIfNull: false)  BackupPreferences? preferences)  $default,) {final _that = this;
switch (_that) {
case _BackupData():
return $default(_that.format,_that.schemaVersion,_that.appVersion,_that.exportedAt,_that.favourites,_that.lines,_that.recent,_that.searchHistory,_that.preferences);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String format,  int schemaVersion,  String appVersion,  DateTime exportedAt, @JsonKey(includeIfNull: false)  List<SongMetadata>? favourites, @JsonKey(includeIfNull: false)  List<SavedLines>? lines, @JsonKey(includeIfNull: false)  List<SongMetadata>? recent, @JsonKey(includeIfNull: false)  List<String>? searchHistory, @JsonKey(includeIfNull: false)  BackupPreferences? preferences)?  $default,) {final _that = this;
switch (_that) {
case _BackupData() when $default != null:
return $default(_that.format,_that.schemaVersion,_that.appVersion,_that.exportedAt,_that.favourites,_that.lines,_that.recent,_that.searchHistory,_that.preferences);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupData extends BackupData {
  const _BackupData({required this.format, required this.schemaVersion, required this.appVersion, required this.exportedAt, @JsonKey(includeIfNull: false)  List<SongMetadata>? favourites, @JsonKey(includeIfNull: false)  List<SavedLines>? lines, @JsonKey(includeIfNull: false)  List<SongMetadata>? recent, @JsonKey(includeIfNull: false)  List<String>? searchHistory, @JsonKey(includeIfNull: false) this.preferences}): _favourites = favourites,_lines = lines,_recent = recent,_searchHistory = searchHistory,super._();
  factory _BackupData.fromJson(Map<String, dynamic> json) => _$BackupDataFromJson(json);

@override final  String format;
@override final  int schemaVersion;
@override final  String appVersion;
@override final  DateTime exportedAt;
 final  List<SongMetadata>? _favourites;
@override@JsonKey(includeIfNull: false) List<SongMetadata>? get favourites {
  final value = _favourites;
  if (value == null) return null;
  if (_favourites is EqualUnmodifiableListView) return _favourites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<SavedLines>? _lines;
@override@JsonKey(includeIfNull: false) List<SavedLines>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<SongMetadata>? _recent;
@override@JsonKey(includeIfNull: false) List<SongMetadata>? get recent {
  final value = _recent;
  if (value == null) return null;
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _searchHistory;
@override@JsonKey(includeIfNull: false) List<String>? get searchHistory {
  final value = _searchHistory;
  if (value == null) return null;
  if (_searchHistory is EqualUnmodifiableListView) return _searchHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(includeIfNull: false) final  BackupPreferences? preferences;

/// Create a copy of BackupData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupDataCopyWith<_BackupData> get copyWith => __$BackupDataCopyWithImpl<_BackupData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupData&&(identical(other.format, format) || other.format == format)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.exportedAt, exportedAt) || other.exportedAt == exportedAt)&&const DeepCollectionEquality().equals(other.favourites, _favourites)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.recent, _recent)&&const DeepCollectionEquality().equals(other.searchHistory, _searchHistory)&&(identical(other.preferences, preferences) || other.preferences == preferences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,format,schemaVersion,appVersion,exportedAt,const DeepCollectionEquality().hash(_favourites),const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_recent),const DeepCollectionEquality().hash(_searchHistory),preferences);
}

@override
String toString() {
    return 'BackupData(format: $format, schemaVersion: $schemaVersion, appVersion: $appVersion, exportedAt: $exportedAt, favourites: $favourites, lines: $lines, recent: $recent, searchHistory: $searchHistory, preferences: $preferences)';
}


}

/// @nodoc
abstract mixin class _$BackupDataCopyWith<$Res> implements $BackupDataCopyWith<$Res> {
  factory _$BackupDataCopyWith(_BackupData value, $Res Function(_BackupData) _then) = __$BackupDataCopyWithImpl;
@override @useResult
$Res call({
 String format, int schemaVersion, String appVersion, DateTime exportedAt,@JsonKey(includeIfNull: false) List<SongMetadata>? favourites,@JsonKey(includeIfNull: false) List<SavedLines>? lines,@JsonKey(includeIfNull: false) List<SongMetadata>? recent,@JsonKey(includeIfNull: false) List<String>? searchHistory,@JsonKey(includeIfNull: false) BackupPreferences? preferences
});


@override $BackupPreferencesCopyWith<$Res>? get preferences;

}
/// @nodoc
class __$BackupDataCopyWithImpl<$Res>
    implements _$BackupDataCopyWith<$Res> {
  __$BackupDataCopyWithImpl(this._self, this._then);

  final _BackupData _self;
  final $Res Function(_BackupData) _then;

/// Create a copy of BackupData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? format = null,Object? schemaVersion = null,Object? appVersion = null,Object? exportedAt = null,Object? favourites = freezed,Object? lines = freezed,Object? recent = freezed,Object? searchHistory = freezed,Object? preferences = freezed,}) {
  return _then(_BackupData(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,favourites: freezed == favourites ? _self._favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<SavedLines>?,recent: freezed == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<SongMetadata>?,searchHistory: freezed == searchHistory ? _self._searchHistory : searchHistory // ignore: cast_nullable_to_non_nullable
as List<String>?,preferences: freezed == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as BackupPreferences?,
  ));
}

/// Create a copy of BackupData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupPreferencesCopyWith<$Res>? get preferences {
    if (_self.preferences == null) {
    return null;
  }

  return $BackupPreferencesCopyWith<$Res>(_self.preferences!, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}
}


/// @nodoc
mixin _$BackupPreferences {

 String get theme; String get language;
/// Create a copy of BackupPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupPreferencesCopyWith<BackupPreferences> get copyWith => _$BackupPreferencesCopyWithImpl<BackupPreferences>(this as BackupPreferences, _$identity);

  /// Serializes this BackupPreferences to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupPreferences;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupPreferences&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.language, _this.language) || other.language == _this.language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupPreferences;
  return Object.hash(runtimeType,_this.theme,_this.language);
}

@override
String toString() {
  final _this = this as BackupPreferences;
  return 'BackupPreferences(theme: ${_this.theme}, language: ${_this.language})';
}


}

/// @nodoc
abstract mixin class $BackupPreferencesCopyWith<$Res>  {
  factory $BackupPreferencesCopyWith(BackupPreferences value, $Res Function(BackupPreferences) _then) = _$BackupPreferencesCopyWithImpl;
@useResult
$Res call({
 String theme, String language
});




}
/// @nodoc
class _$BackupPreferencesCopyWithImpl<$Res>
    implements $BackupPreferencesCopyWith<$Res> {
  _$BackupPreferencesCopyWithImpl(this._self, this._then);

  final BackupPreferences _self;
  final $Res Function(BackupPreferences) _then;

/// Create a copy of BackupPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? theme = null,Object? language = null,}) {
  return _then(BackupPreferences(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupPreferences].
extension BackupPreferencesPatterns on BackupPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupPreferences value)  $default,){
final _that = this;
switch (_that) {
case _BackupPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _BackupPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String theme,  String language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupPreferences() when $default != null:
return $default(_that.theme,_that.language);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String theme,  String language)  $default,) {final _that = this;
switch (_that) {
case _BackupPreferences():
return $default(_that.theme,_that.language);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String theme,  String language)?  $default,) {final _that = this;
switch (_that) {
case _BackupPreferences() when $default != null:
return $default(_that.theme,_that.language);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupPreferences implements BackupPreferences {
  const _BackupPreferences({required this.theme, required this.language});
  factory _BackupPreferences.fromJson(Map<String, dynamic> json) => _$BackupPreferencesFromJson(json);

@override final  String theme;
@override final  String language;

/// Create a copy of BackupPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupPreferencesCopyWith<_BackupPreferences> get copyWith => __$BackupPreferencesCopyWithImpl<_BackupPreferences>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupPreferencesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupPreferences&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,theme,language);
}

@override
String toString() {
    return 'BackupPreferences(theme: $theme, language: $language)';
}


}

/// @nodoc
abstract mixin class _$BackupPreferencesCopyWith<$Res> implements $BackupPreferencesCopyWith<$Res> {
  factory _$BackupPreferencesCopyWith(_BackupPreferences value, $Res Function(_BackupPreferences) _then) = __$BackupPreferencesCopyWithImpl;
@override @useResult
$Res call({
 String theme, String language
});




}
/// @nodoc
class __$BackupPreferencesCopyWithImpl<$Res>
    implements _$BackupPreferencesCopyWith<$Res> {
  __$BackupPreferencesCopyWithImpl(this._self, this._then);

  final _BackupPreferences _self;
  final $Res Function(_BackupPreferences) _then;

/// Create a copy of BackupPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? theme = null,Object? language = null,}) {
  return _then(_BackupPreferences(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
