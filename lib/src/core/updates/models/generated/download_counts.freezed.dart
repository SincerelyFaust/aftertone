// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../download_counts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadCounts {

 int get android; int get ios; DateTime get updatedAt;
/// Create a copy of DownloadCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadCountsCopyWith<DownloadCounts> get copyWith => _$DownloadCountsCopyWithImpl<DownloadCounts>(this as DownloadCounts, _$identity);

  /// Serializes this DownloadCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadCounts&&(identical(other.android, _this.android) || other.android == _this.android)&&(identical(other.ios, _this.ios) || other.ios == _this.ios)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadCounts;
  return Object.hash(runtimeType,_this.android,_this.ios,_this.updatedAt);
}

@override
String toString() {
  final _this = this as DownloadCounts;
  return 'DownloadCounts(android: ${_this.android}, ios: ${_this.ios}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $DownloadCountsCopyWith<$Res>  {
  factory $DownloadCountsCopyWith(DownloadCounts value, $Res Function(DownloadCounts) _then) = _$DownloadCountsCopyWithImpl;
@useResult
$Res call({
 int android, int ios, DateTime updatedAt
});




}
/// @nodoc
class _$DownloadCountsCopyWithImpl<$Res>
    implements $DownloadCountsCopyWith<$Res> {
  _$DownloadCountsCopyWithImpl(this._self, this._then);

  final DownloadCounts _self;
  final $Res Function(DownloadCounts) _then;

/// Create a copy of DownloadCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? android = null,Object? ios = null,Object? updatedAt = null,}) {
  return _then(DownloadCounts(
android: null == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as int,ios: null == ios ? _self.ios : ios // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadCounts].
extension DownloadCountsPatterns on DownloadCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadCounts value)  $default,){
final _that = this;
switch (_that) {
case _DownloadCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadCounts value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int android,  int ios,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadCounts() when $default != null:
return $default(_that.android,_that.ios,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int android,  int ios,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DownloadCounts():
return $default(_that.android,_that.ios,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int android,  int ios,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DownloadCounts() when $default != null:
return $default(_that.android,_that.ios,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadCounts implements DownloadCounts {
  const _DownloadCounts({required this.android, required this.ios, required this.updatedAt});
  factory _DownloadCounts.fromJson(Map<String, dynamic> json) => _$DownloadCountsFromJson(json);

@override final  int android;
@override final  int ios;
@override final  DateTime updatedAt;

/// Create a copy of DownloadCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadCountsCopyWith<_DownloadCounts> get copyWith => __$DownloadCountsCopyWithImpl<_DownloadCounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadCountsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadCounts&&(identical(other.android, android) || other.android == android)&&(identical(other.ios, ios) || other.ios == ios)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,android,ios,updatedAt);
}

@override
String toString() {
    return 'DownloadCounts(android: $android, ios: $ios, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DownloadCountsCopyWith<$Res> implements $DownloadCountsCopyWith<$Res> {
  factory _$DownloadCountsCopyWith(_DownloadCounts value, $Res Function(_DownloadCounts) _then) = __$DownloadCountsCopyWithImpl;
@override @useResult
$Res call({
 int android, int ios, DateTime updatedAt
});




}
/// @nodoc
class __$DownloadCountsCopyWithImpl<$Res>
    implements _$DownloadCountsCopyWith<$Res> {
  __$DownloadCountsCopyWithImpl(this._self, this._then);

  final _DownloadCounts _self;
  final $Res Function(_DownloadCounts) _then;

/// Create a copy of DownloadCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? android = null,Object? ios = null,Object? updatedAt = null,}) {
  return _then(_DownloadCounts(
android: null == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as int,ios: null == ios ? _self.ios : ios // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
