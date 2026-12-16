// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'locale_storage_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocaleStorageState {

 Locale get locale;
/// Create a copy of LocaleStorageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocaleStorageStateCopyWith<LocaleStorageState> get copyWith => _$LocaleStorageStateCopyWithImpl<LocaleStorageState>(this as LocaleStorageState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocaleStorageState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocaleStorageState&&(identical(other.locale, _this.locale) || other.locale == _this.locale));
}


@override
int get hashCode {
  final _this = this as LocaleStorageState;
  return Object.hash(runtimeType,_this.locale);
}

@override
String toString() {
  final _this = this as LocaleStorageState;
  return 'LocaleStorageState(locale: ${_this.locale})';
}


}

/// @nodoc
abstract mixin class $LocaleStorageStateCopyWith<$Res>  {
  factory $LocaleStorageStateCopyWith(LocaleStorageState value, $Res Function(LocaleStorageState) _then) = _$LocaleStorageStateCopyWithImpl;
@useResult
$Res call({
 Locale locale
});




}
/// @nodoc
class _$LocaleStorageStateCopyWithImpl<$Res>
    implements $LocaleStorageStateCopyWith<$Res> {
  _$LocaleStorageStateCopyWithImpl(this._self, this._then);

  final LocaleStorageState _self;
  final $Res Function(LocaleStorageState) _then;

/// Create a copy of LocaleStorageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locale = null,}) {
  return _then(LocaleStorageState(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as Locale,
  ));
}

}


/// Adds pattern-matching-related methods to [LocaleStorageState].
extension LocaleStorageStatePatterns on LocaleStorageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalStorageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalStorageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalStorageState value)  $default,){
final _that = this;
switch (_that) {
case _LocalStorageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalStorageState value)?  $default,){
final _that = this;
switch (_that) {
case _LocalStorageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Locale locale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalStorageState() when $default != null:
return $default(_that.locale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Locale locale)  $default,) {final _that = this;
switch (_that) {
case _LocalStorageState():
return $default(_that.locale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Locale locale)?  $default,) {final _that = this;
switch (_that) {
case _LocalStorageState() when $default != null:
return $default(_that.locale);case _:
  return null;

}
}

}

/// @nodoc


class _LocalStorageState extends LocaleStorageState {
  const _LocalStorageState({this.locale = AppLocale.english}): super._();
  

@override@JsonKey() final  Locale locale;

/// Create a copy of LocaleStorageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalStorageStateCopyWith<_LocalStorageState> get copyWith => __$LocalStorageStateCopyWithImpl<_LocalStorageState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalStorageState&&(identical(other.locale, locale) || other.locale == locale));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locale);
}

@override
String toString() {
    return 'LocaleStorageState(locale: $locale)';
}


}

/// @nodoc
abstract mixin class _$LocalStorageStateCopyWith<$Res> implements $LocaleStorageStateCopyWith<$Res> {
  factory _$LocalStorageStateCopyWith(_LocalStorageState value, $Res Function(_LocalStorageState) _then) = __$LocalStorageStateCopyWithImpl;
@override @useResult
$Res call({
 Locale locale
});




}
/// @nodoc
class __$LocalStorageStateCopyWithImpl<$Res>
    implements _$LocalStorageStateCopyWith<$Res> {
  __$LocalStorageStateCopyWithImpl(this._self, this._then);

  final _LocalStorageState _self;
  final $Res Function(_LocalStorageState) _then;

/// Create a copy of LocaleStorageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locale = null,}) {
  return _then(_LocalStorageState(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as Locale,
  ));
}


}

// dart format on
