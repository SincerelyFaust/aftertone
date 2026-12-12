// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../latest_release.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LatestRelease {

@JsonKey(required: true) Release? get release; DateTime get updatedAt; bool get stale;
/// Create a copy of LatestRelease
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatestReleaseCopyWith<LatestRelease> get copyWith => _$LatestReleaseCopyWithImpl<LatestRelease>(this as LatestRelease, _$identity);

  /// Serializes this LatestRelease to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LatestRelease;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatestRelease&&(identical(other.release, _this.release) || other.release == _this.release)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.stale, _this.stale) || other.stale == _this.stale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LatestRelease;
  return Object.hash(runtimeType,_this.release,_this.updatedAt,_this.stale);
}

@override
String toString() {
  final _this = this as LatestRelease;
  return 'LatestRelease(release: ${_this.release}, updatedAt: ${_this.updatedAt}, stale: ${_this.stale})';
}


}

/// @nodoc
abstract mixin class $LatestReleaseCopyWith<$Res>  {
  factory $LatestReleaseCopyWith(LatestRelease value, $Res Function(LatestRelease) _then) = _$LatestReleaseCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true) Release? release, DateTime updatedAt, bool stale
});


$ReleaseCopyWith<$Res>? get release;

}
/// @nodoc
class _$LatestReleaseCopyWithImpl<$Res>
    implements $LatestReleaseCopyWith<$Res> {
  _$LatestReleaseCopyWithImpl(this._self, this._then);

  final LatestRelease _self;
  final $Res Function(LatestRelease) _then;

/// Create a copy of LatestRelease
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? release = freezed,Object? updatedAt = null,Object? stale = null,}) {
  return _then(LatestRelease(
release: freezed == release ? _self.release : release // ignore: cast_nullable_to_non_nullable
as Release?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LatestRelease
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReleaseCopyWith<$Res>? get release {
    if (_self.release == null) {
    return null;
  }

  return $ReleaseCopyWith<$Res>(_self.release!, (value) {
    return _then(_self.copyWith(release: value));
  });
}
}


/// Adds pattern-matching-related methods to [LatestRelease].
extension LatestReleasePatterns on LatestRelease {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatestRelease value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatestRelease() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatestRelease value)  $default,){
final _that = this;
switch (_that) {
case _LatestRelease():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatestRelease value)?  $default,){
final _that = this;
switch (_that) {
case _LatestRelease() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true)  Release? release,  DateTime updatedAt,  bool stale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatestRelease() when $default != null:
return $default(_that.release,_that.updatedAt,_that.stale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true)  Release? release,  DateTime updatedAt,  bool stale)  $default,) {final _that = this;
switch (_that) {
case _LatestRelease():
return $default(_that.release,_that.updatedAt,_that.stale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true)  Release? release,  DateTime updatedAt,  bool stale)?  $default,) {final _that = this;
switch (_that) {
case _LatestRelease() when $default != null:
return $default(_that.release,_that.updatedAt,_that.stale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LatestRelease implements LatestRelease {
  const _LatestRelease({@JsonKey(required: true) required this.release, required this.updatedAt, required this.stale});
  factory _LatestRelease.fromJson(Map<String, dynamic> json) => _$LatestReleaseFromJson(json);

@override@JsonKey(required: true) final  Release? release;
@override final  DateTime updatedAt;
@override final  bool stale;

/// Create a copy of LatestRelease
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatestReleaseCopyWith<_LatestRelease> get copyWith => __$LatestReleaseCopyWithImpl<_LatestRelease>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatestReleaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatestRelease&&(identical(other.release, release) || other.release == release)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.stale, stale) || other.stale == stale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,release,updatedAt,stale);
}

@override
String toString() {
    return 'LatestRelease(release: $release, updatedAt: $updatedAt, stale: $stale)';
}


}

/// @nodoc
abstract mixin class _$LatestReleaseCopyWith<$Res> implements $LatestReleaseCopyWith<$Res> {
  factory _$LatestReleaseCopyWith(_LatestRelease value, $Res Function(_LatestRelease) _then) = __$LatestReleaseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true) Release? release, DateTime updatedAt, bool stale
});


@override $ReleaseCopyWith<$Res>? get release;

}
/// @nodoc
class __$LatestReleaseCopyWithImpl<$Res>
    implements _$LatestReleaseCopyWith<$Res> {
  __$LatestReleaseCopyWithImpl(this._self, this._then);

  final _LatestRelease _self;
  final $Res Function(_LatestRelease) _then;

/// Create a copy of LatestRelease
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? release = freezed,Object? updatedAt = null,Object? stale = null,}) {
  return _then(_LatestRelease(
release: freezed == release ? _self.release : release // ignore: cast_nullable_to_non_nullable
as Release?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LatestRelease
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReleaseCopyWith<$Res>? get release {
    if (_self.release == null) {
    return null;
  }

  return $ReleaseCopyWith<$Res>(_self.release!, (value) {
    return _then(_self.copyWith(release: value));
  });
}
}

// dart format on
