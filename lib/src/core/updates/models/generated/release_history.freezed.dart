// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../release_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReleaseHistory {

 List<Release> get releases;@JsonKey(required: true) int? get latestReleaseId; DownloadCounts get counts; bool get stale;
/// Create a copy of ReleaseHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReleaseHistoryCopyWith<ReleaseHistory> get copyWith => _$ReleaseHistoryCopyWithImpl<ReleaseHistory>(this as ReleaseHistory, _$identity);

  /// Serializes this ReleaseHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReleaseHistory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReleaseHistory&&const DeepCollectionEquality().equals(other.releases, _this.releases)&&(identical(other.latestReleaseId, _this.latestReleaseId) || other.latestReleaseId == _this.latestReleaseId)&&(identical(other.counts, _this.counts) || other.counts == _this.counts)&&(identical(other.stale, _this.stale) || other.stale == _this.stale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReleaseHistory;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.releases),_this.latestReleaseId,_this.counts,_this.stale);
}

@override
String toString() {
  final _this = this as ReleaseHistory;
  return 'ReleaseHistory(releases: ${_this.releases}, latestReleaseId: ${_this.latestReleaseId}, counts: ${_this.counts}, stale: ${_this.stale})';
}


}

/// @nodoc
abstract mixin class $ReleaseHistoryCopyWith<$Res>  {
  factory $ReleaseHistoryCopyWith(ReleaseHistory value, $Res Function(ReleaseHistory) _then) = _$ReleaseHistoryCopyWithImpl;
@useResult
$Res call({
 List<Release> releases,@JsonKey(required: true) int? latestReleaseId, DownloadCounts counts, bool stale
});


$DownloadCountsCopyWith<$Res> get counts;

}
/// @nodoc
class _$ReleaseHistoryCopyWithImpl<$Res>
    implements $ReleaseHistoryCopyWith<$Res> {
  _$ReleaseHistoryCopyWithImpl(this._self, this._then);

  final ReleaseHistory _self;
  final $Res Function(ReleaseHistory) _then;

/// Create a copy of ReleaseHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? releases = null,Object? latestReleaseId = freezed,Object? counts = null,Object? stale = null,}) {
  return _then(ReleaseHistory(
releases: null == releases ? _self.releases : releases // ignore: cast_nullable_to_non_nullable
as List<Release>,latestReleaseId: freezed == latestReleaseId ? _self.latestReleaseId : latestReleaseId // ignore: cast_nullable_to_non_nullable
as int?,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as DownloadCounts,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ReleaseHistory
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadCountsCopyWith<$Res> get counts {
  
  return $DownloadCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReleaseHistory].
extension ReleaseHistoryPatterns on ReleaseHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReleaseHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReleaseHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReleaseHistory value)  $default,){
final _that = this;
switch (_that) {
case _ReleaseHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReleaseHistory value)?  $default,){
final _that = this;
switch (_that) {
case _ReleaseHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Release> releases, @JsonKey(required: true)  int? latestReleaseId,  DownloadCounts counts,  bool stale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReleaseHistory() when $default != null:
return $default(_that.releases,_that.latestReleaseId,_that.counts,_that.stale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Release> releases, @JsonKey(required: true)  int? latestReleaseId,  DownloadCounts counts,  bool stale)  $default,) {final _that = this;
switch (_that) {
case _ReleaseHistory():
return $default(_that.releases,_that.latestReleaseId,_that.counts,_that.stale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Release> releases, @JsonKey(required: true)  int? latestReleaseId,  DownloadCounts counts,  bool stale)?  $default,) {final _that = this;
switch (_that) {
case _ReleaseHistory() when $default != null:
return $default(_that.releases,_that.latestReleaseId,_that.counts,_that.stale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReleaseHistory implements ReleaseHistory {
  const _ReleaseHistory({required  List<Release> releases, @JsonKey(required: true) required this.latestReleaseId, required this.counts, required this.stale}): _releases = releases;
  factory _ReleaseHistory.fromJson(Map<String, dynamic> json) => _$ReleaseHistoryFromJson(json);

 final  List<Release> _releases;
@override List<Release> get releases {
  if (_releases is EqualUnmodifiableListView) return _releases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_releases);
}

@override@JsonKey(required: true) final  int? latestReleaseId;
@override final  DownloadCounts counts;
@override final  bool stale;

/// Create a copy of ReleaseHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReleaseHistoryCopyWith<_ReleaseHistory> get copyWith => __$ReleaseHistoryCopyWithImpl<_ReleaseHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReleaseHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReleaseHistory&&const DeepCollectionEquality().equals(other.releases, _releases)&&(identical(other.latestReleaseId, latestReleaseId) || other.latestReleaseId == latestReleaseId)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.stale, stale) || other.stale == stale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_releases),latestReleaseId,counts,stale);
}

@override
String toString() {
    return 'ReleaseHistory(releases: $releases, latestReleaseId: $latestReleaseId, counts: $counts, stale: $stale)';
}


}

/// @nodoc
abstract mixin class _$ReleaseHistoryCopyWith<$Res> implements $ReleaseHistoryCopyWith<$Res> {
  factory _$ReleaseHistoryCopyWith(_ReleaseHistory value, $Res Function(_ReleaseHistory) _then) = __$ReleaseHistoryCopyWithImpl;
@override @useResult
$Res call({
 List<Release> releases,@JsonKey(required: true) int? latestReleaseId, DownloadCounts counts, bool stale
});


@override $DownloadCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$ReleaseHistoryCopyWithImpl<$Res>
    implements _$ReleaseHistoryCopyWith<$Res> {
  __$ReleaseHistoryCopyWithImpl(this._self, this._then);

  final _ReleaseHistory _self;
  final $Res Function(_ReleaseHistory) _then;

/// Create a copy of ReleaseHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? releases = null,Object? latestReleaseId = freezed,Object? counts = null,Object? stale = null,}) {
  return _then(_ReleaseHistory(
releases: null == releases ? _self._releases : releases // ignore: cast_nullable_to_non_nullable
as List<Release>,latestReleaseId: freezed == latestReleaseId ? _self.latestReleaseId : latestReleaseId // ignore: cast_nullable_to_non_nullable
as int?,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as DownloadCounts,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ReleaseHistory
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadCountsCopyWith<$Res> get counts {
  
  return $DownloadCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

// dart format on
