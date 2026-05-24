// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_season_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateSeasonState {

 SeasonType? get seasonType; int get year; String get name; DateTime? get startDate; bool get isSubmitting; String? get errorMessage;
/// Create a copy of CreateSeasonState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateSeasonStateCopyWith<CreateSeasonState> get copyWith => _$CreateSeasonStateCopyWithImpl<CreateSeasonState>(this as CreateSeasonState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateSeasonState&&(identical(other.seasonType, seasonType) || other.seasonType == seasonType)&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,seasonType,year,name,startDate,isSubmitting,errorMessage);

@override
String toString() {
  return 'CreateSeasonState(seasonType: $seasonType, year: $year, name: $name, startDate: $startDate, isSubmitting: $isSubmitting, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CreateSeasonStateCopyWith<$Res>  {
  factory $CreateSeasonStateCopyWith(CreateSeasonState value, $Res Function(CreateSeasonState) _then) = _$CreateSeasonStateCopyWithImpl;
@useResult
$Res call({
 SeasonType? seasonType, int year, String name, DateTime? startDate, bool isSubmitting, String? errorMessage
});




}
/// @nodoc
class _$CreateSeasonStateCopyWithImpl<$Res>
    implements $CreateSeasonStateCopyWith<$Res> {
  _$CreateSeasonStateCopyWithImpl(this._self, this._then);

  final CreateSeasonState _self;
  final $Res Function(CreateSeasonState) _then;

/// Create a copy of CreateSeasonState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seasonType = freezed,Object? year = null,Object? name = null,Object? startDate = freezed,Object? isSubmitting = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
seasonType: freezed == seasonType ? _self.seasonType : seasonType // ignore: cast_nullable_to_non_nullable
as SeasonType?,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateSeasonState].
extension CreateSeasonStatePatterns on CreateSeasonState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateSeasonState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateSeasonState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateSeasonState value)  $default,){
final _that = this;
switch (_that) {
case _CreateSeasonState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateSeasonState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateSeasonState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SeasonType? seasonType,  int year,  String name,  DateTime? startDate,  bool isSubmitting,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateSeasonState() when $default != null:
return $default(_that.seasonType,_that.year,_that.name,_that.startDate,_that.isSubmitting,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SeasonType? seasonType,  int year,  String name,  DateTime? startDate,  bool isSubmitting,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CreateSeasonState():
return $default(_that.seasonType,_that.year,_that.name,_that.startDate,_that.isSubmitting,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SeasonType? seasonType,  int year,  String name,  DateTime? startDate,  bool isSubmitting,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CreateSeasonState() when $default != null:
return $default(_that.seasonType,_that.year,_that.name,_that.startDate,_that.isSubmitting,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CreateSeasonState implements CreateSeasonState {
  const _CreateSeasonState({this.seasonType, this.year = 0, this.name = '', this.startDate, this.isSubmitting = false, this.errorMessage});
  

@override final  SeasonType? seasonType;
@override@JsonKey() final  int year;
@override@JsonKey() final  String name;
@override final  DateTime? startDate;
@override@JsonKey() final  bool isSubmitting;
@override final  String? errorMessage;

/// Create a copy of CreateSeasonState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateSeasonStateCopyWith<_CreateSeasonState> get copyWith => __$CreateSeasonStateCopyWithImpl<_CreateSeasonState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateSeasonState&&(identical(other.seasonType, seasonType) || other.seasonType == seasonType)&&(identical(other.year, year) || other.year == year)&&(identical(other.name, name) || other.name == name)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,seasonType,year,name,startDate,isSubmitting,errorMessage);

@override
String toString() {
  return 'CreateSeasonState(seasonType: $seasonType, year: $year, name: $name, startDate: $startDate, isSubmitting: $isSubmitting, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CreateSeasonStateCopyWith<$Res> implements $CreateSeasonStateCopyWith<$Res> {
  factory _$CreateSeasonStateCopyWith(_CreateSeasonState value, $Res Function(_CreateSeasonState) _then) = __$CreateSeasonStateCopyWithImpl;
@override @useResult
$Res call({
 SeasonType? seasonType, int year, String name, DateTime? startDate, bool isSubmitting, String? errorMessage
});




}
/// @nodoc
class __$CreateSeasonStateCopyWithImpl<$Res>
    implements _$CreateSeasonStateCopyWith<$Res> {
  __$CreateSeasonStateCopyWithImpl(this._self, this._then);

  final _CreateSeasonState _self;
  final $Res Function(_CreateSeasonState) _then;

/// Create a copy of CreateSeasonState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seasonType = freezed,Object? year = null,Object? name = null,Object? startDate = freezed,Object? isSubmitting = null,Object? errorMessage = freezed,}) {
  return _then(_CreateSeasonState(
seasonType: freezed == seasonType ? _self.seasonType : seasonType // ignore: cast_nullable_to_non_nullable
as SeasonType?,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
