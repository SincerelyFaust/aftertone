// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../lyric_card_design.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LyricCardDesign {

 LyricCardPalette get palette; LyricCardLayout get layout; LyricCardFormat get format; double get fontSize; bool get includeAlbum; bool? get bold; bool? get italic; bool get underline; bool get strikethrough;
/// Create a copy of LyricCardDesign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricCardDesignCopyWith<LyricCardDesign> get copyWith => _$LyricCardDesignCopyWithImpl<LyricCardDesign>(this as LyricCardDesign, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LyricCardDesign;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricCardDesign&&(identical(other.palette, _this.palette) || other.palette == _this.palette)&&(identical(other.layout, _this.layout) || other.layout == _this.layout)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.fontSize, _this.fontSize) || other.fontSize == _this.fontSize)&&(identical(other.includeAlbum, _this.includeAlbum) || other.includeAlbum == _this.includeAlbum)&&(identical(other.bold, _this.bold) || other.bold == _this.bold)&&(identical(other.italic, _this.italic) || other.italic == _this.italic)&&(identical(other.underline, _this.underline) || other.underline == _this.underline)&&(identical(other.strikethrough, _this.strikethrough) || other.strikethrough == _this.strikethrough));
}


@override
int get hashCode {
  final _this = this as LyricCardDesign;
  return Object.hash(runtimeType,_this.palette,_this.layout,_this.format,_this.fontSize,_this.includeAlbum,_this.bold,_this.italic,_this.underline,_this.strikethrough);
}

@override
String toString() {
  final _this = this as LyricCardDesign;
  return 'LyricCardDesign(palette: ${_this.palette}, layout: ${_this.layout}, format: ${_this.format}, fontSize: ${_this.fontSize}, includeAlbum: ${_this.includeAlbum}, bold: ${_this.bold}, italic: ${_this.italic}, underline: ${_this.underline}, strikethrough: ${_this.strikethrough})';
}


}

/// @nodoc
abstract mixin class $LyricCardDesignCopyWith<$Res>  {
  factory $LyricCardDesignCopyWith(LyricCardDesign value, $Res Function(LyricCardDesign) _then) = _$LyricCardDesignCopyWithImpl;
@useResult
$Res call({
 LyricCardPalette palette, LyricCardLayout layout, LyricCardFormat format, double fontSize, bool includeAlbum, bool? bold, bool? italic, bool underline, bool strikethrough
});




}
/// @nodoc
class _$LyricCardDesignCopyWithImpl<$Res>
    implements $LyricCardDesignCopyWith<$Res> {
  _$LyricCardDesignCopyWithImpl(this._self, this._then);

  final LyricCardDesign _self;
  final $Res Function(LyricCardDesign) _then;

/// Create a copy of LyricCardDesign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? palette = null,Object? layout = null,Object? format = null,Object? fontSize = null,Object? includeAlbum = null,Object? bold = freezed,Object? italic = freezed,Object? underline = null,Object? strikethrough = null,}) {
  return _then(LyricCardDesign(
palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as LyricCardPalette,layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as LyricCardLayout,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as LyricCardFormat,fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as double,includeAlbum: null == includeAlbum ? _self.includeAlbum : includeAlbum // ignore: cast_nullable_to_non_nullable
as bool,bold: freezed == bold ? _self.bold : bold // ignore: cast_nullable_to_non_nullable
as bool?,italic: freezed == italic ? _self.italic : italic // ignore: cast_nullable_to_non_nullable
as bool?,underline: null == underline ? _self.underline : underline // ignore: cast_nullable_to_non_nullable
as bool,strikethrough: null == strikethrough ? _self.strikethrough : strikethrough // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricCardDesign].
extension LyricCardDesignPatterns on LyricCardDesign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricCardDesign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricCardDesign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricCardDesign value)  $default,){
final _that = this;
switch (_that) {
case _LyricCardDesign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricCardDesign value)?  $default,){
final _that = this;
switch (_that) {
case _LyricCardDesign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LyricCardPalette palette,  LyricCardLayout layout,  LyricCardFormat format,  double fontSize,  bool includeAlbum,  bool? bold,  bool? italic,  bool underline,  bool strikethrough)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricCardDesign() when $default != null:
return $default(_that.palette,_that.layout,_that.format,_that.fontSize,_that.includeAlbum,_that.bold,_that.italic,_that.underline,_that.strikethrough);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LyricCardPalette palette,  LyricCardLayout layout,  LyricCardFormat format,  double fontSize,  bool includeAlbum,  bool? bold,  bool? italic,  bool underline,  bool strikethrough)  $default,) {final _that = this;
switch (_that) {
case _LyricCardDesign():
return $default(_that.palette,_that.layout,_that.format,_that.fontSize,_that.includeAlbum,_that.bold,_that.italic,_that.underline,_that.strikethrough);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LyricCardPalette palette,  LyricCardLayout layout,  LyricCardFormat format,  double fontSize,  bool includeAlbum,  bool? bold,  bool? italic,  bool underline,  bool strikethrough)?  $default,) {final _that = this;
switch (_that) {
case _LyricCardDesign() when $default != null:
return $default(_that.palette,_that.layout,_that.format,_that.fontSize,_that.includeAlbum,_that.bold,_that.italic,_that.underline,_that.strikethrough);case _:
  return null;

}
}

}

/// @nodoc


class _LyricCardDesign implements LyricCardDesign {
  const _LyricCardDesign({this.palette = LyricCardPalette.ink, this.layout = LyricCardLayout.classic, this.format = LyricCardFormat.square, this.fontSize = 21.0, this.includeAlbum = false, this.bold, this.italic, this.underline = false, this.strikethrough = false});
  

@override@JsonKey() final  LyricCardPalette palette;
@override@JsonKey() final  LyricCardLayout layout;
@override@JsonKey() final  LyricCardFormat format;
@override@JsonKey() final  double fontSize;
@override@JsonKey() final  bool includeAlbum;
@override final  bool? bold;
@override final  bool? italic;
@override@JsonKey() final  bool underline;
@override@JsonKey() final  bool strikethrough;

/// Create a copy of LyricCardDesign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricCardDesignCopyWith<_LyricCardDesign> get copyWith => __$LyricCardDesignCopyWithImpl<_LyricCardDesign>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricCardDesign&&(identical(other.palette, palette) || other.palette == palette)&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.format, format) || other.format == format)&&(identical(other.fontSize, fontSize) || other.fontSize == fontSize)&&(identical(other.includeAlbum, includeAlbum) || other.includeAlbum == includeAlbum)&&(identical(other.bold, bold) || other.bold == bold)&&(identical(other.italic, italic) || other.italic == italic)&&(identical(other.underline, underline) || other.underline == underline)&&(identical(other.strikethrough, strikethrough) || other.strikethrough == strikethrough));
}


@override
int get hashCode {
    return Object.hash(runtimeType,palette,layout,format,fontSize,includeAlbum,bold,italic,underline,strikethrough);
}

@override
String toString() {
    return 'LyricCardDesign(palette: $palette, layout: $layout, format: $format, fontSize: $fontSize, includeAlbum: $includeAlbum, bold: $bold, italic: $italic, underline: $underline, strikethrough: $strikethrough)';
}


}

/// @nodoc
abstract mixin class _$LyricCardDesignCopyWith<$Res> implements $LyricCardDesignCopyWith<$Res> {
  factory _$LyricCardDesignCopyWith(_LyricCardDesign value, $Res Function(_LyricCardDesign) _then) = __$LyricCardDesignCopyWithImpl;
@override @useResult
$Res call({
 LyricCardPalette palette, LyricCardLayout layout, LyricCardFormat format, double fontSize, bool includeAlbum, bool? bold, bool? italic, bool underline, bool strikethrough
});




}
/// @nodoc
class __$LyricCardDesignCopyWithImpl<$Res>
    implements _$LyricCardDesignCopyWith<$Res> {
  __$LyricCardDesignCopyWithImpl(this._self, this._then);

  final _LyricCardDesign _self;
  final $Res Function(_LyricCardDesign) _then;

/// Create a copy of LyricCardDesign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? palette = null,Object? layout = null,Object? format = null,Object? fontSize = null,Object? includeAlbum = null,Object? bold = freezed,Object? italic = freezed,Object? underline = null,Object? strikethrough = null,}) {
  return _then(_LyricCardDesign(
palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as LyricCardPalette,layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as LyricCardLayout,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as LyricCardFormat,fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as double,includeAlbum: null == includeAlbum ? _self.includeAlbum : includeAlbum // ignore: cast_nullable_to_non_nullable
as bool,bold: freezed == bold ? _self.bold : bold // ignore: cast_nullable_to_non_nullable
as bool?,italic: freezed == italic ? _self.italic : italic // ignore: cast_nullable_to_non_nullable
as bool?,underline: null == underline ? _self.underline : underline // ignore: cast_nullable_to_non_nullable
as bool,strikethrough: null == strikethrough ? _self.strikethrough : strikethrough // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
