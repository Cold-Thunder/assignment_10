// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeBoard {

 List<Notice> get notices;/// Ids with a save in flight (double-tap guard).
 Set<String> get saving; bool get markingAll; SaveFailedEvent? get failure;
/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardCopyWith<NoticeBoard> get copyWith => _$NoticeBoardCopyWithImpl<NoticeBoard>(this as NoticeBoard, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoard&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&const DeepCollectionEquality().equals(other.saving, _this.saving)&&(identical(other.markingAll, _this.markingAll) || other.markingAll == _this.markingAll)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as NoticeBoard;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),const DeepCollectionEquality().hash(_this.saving),_this.markingAll,_this.failure);
}

@override
String toString() {
  final _this = this as NoticeBoard;
  return 'NoticeBoard(notices: ${_this.notices}, saving: ${_this.saving}, markingAll: ${_this.markingAll}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardCopyWith<$Res>  {
  factory $NoticeBoardCopyWith(NoticeBoard value, $Res Function(NoticeBoard) _then) = _$NoticeBoardCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, Set<String> saving, bool markingAll, SaveFailedEvent? failure
});




}
/// @nodoc
class _$NoticeBoardCopyWithImpl<$Res>
    implements $NoticeBoardCopyWith<$Res> {
  _$NoticeBoardCopyWithImpl(this._self, this._then);

  final NoticeBoard _self;
  final $Res Function(NoticeBoard) _then;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? saving = null,Object? markingAll = null,Object? failure = freezed,}) {
  return _then(NoticeBoard(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as Set<String>,markingAll: null == markingAll ? _self.markingAll : markingAll // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as SaveFailedEvent?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeBoard].
extension NoticeBoardPatterns on NoticeBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoard value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoard value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  Set<String> saving,  bool markingAll,  SaveFailedEvent? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
return $default(_that.notices,_that.saving,_that.markingAll,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  Set<String> saving,  bool markingAll,  SaveFailedEvent? failure)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoard():
return $default(_that.notices,_that.saving,_that.markingAll,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  Set<String> saving,  bool markingAll,  SaveFailedEvent? failure)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
return $default(_that.notices,_that.saving,_that.markingAll,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoard extends NoticeBoard {
  const _NoticeBoard({required  List<Notice> notices,  Set<String> saving = const <String>{}, this.markingAll = false, this.failure}): _notices = notices,_saving = saving,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

/// Ids with a save in flight (double-tap guard).
 final  Set<String> _saving;
/// Ids with a save in flight (double-tap guard).
@override@JsonKey() Set<String> get saving {
  if (_saving is EqualUnmodifiableSetView) return _saving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_saving);
}

@override@JsonKey() final  bool markingAll;
@override final  SaveFailedEvent? failure;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardCopyWith<_NoticeBoard> get copyWith => __$NoticeBoardCopyWithImpl<_NoticeBoard>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoard&&const DeepCollectionEquality().equals(other.notices, _notices)&&const DeepCollectionEquality().equals(other.saving, _saving)&&(identical(other.markingAll, markingAll) || other.markingAll == markingAll)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),const DeepCollectionEquality().hash(_saving),markingAll,failure);
}

@override
String toString() {
    return 'NoticeBoard(notices: $notices, saving: $saving, markingAll: $markingAll, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardCopyWith<$Res> implements $NoticeBoardCopyWith<$Res> {
  factory _$NoticeBoardCopyWith(_NoticeBoard value, $Res Function(_NoticeBoard) _then) = __$NoticeBoardCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, Set<String> saving, bool markingAll, SaveFailedEvent? failure
});




}
/// @nodoc
class __$NoticeBoardCopyWithImpl<$Res>
    implements _$NoticeBoardCopyWith<$Res> {
  __$NoticeBoardCopyWithImpl(this._self, this._then);

  final _NoticeBoard _self;
  final $Res Function(_NoticeBoard) _then;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? saving = null,Object? markingAll = null,Object? failure = freezed,}) {
  return _then(_NoticeBoard(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,saving: null == saving ? _self._saving : saving // ignore: cast_nullable_to_non_nullable
as Set<String>,markingAll: null == markingAll ? _self.markingAll : markingAll // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as SaveFailedEvent?,
  ));
}


}

// dart format on
