// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'season_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SeasonState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeasonState()';
}


}

/// @nodoc
class $SeasonStateCopyWith<$Res>  {
$SeasonStateCopyWith(SeasonState _, $Res Function(SeasonState) __);
}


/// Adds pattern-matching-related methods to [SeasonState].
extension SeasonStatePatterns on SeasonState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SeasonInitial value)?  initial,TResult Function( SeasonLoading value)?  loading,TResult Function( SeasonLoaded value)?  loaded,TResult Function( SeasonError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SeasonInitial() when initial != null:
return initial(_that);case SeasonLoading() when loading != null:
return loading(_that);case SeasonLoaded() when loaded != null:
return loaded(_that);case SeasonError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SeasonInitial value)  initial,required TResult Function( SeasonLoading value)  loading,required TResult Function( SeasonLoaded value)  loaded,required TResult Function( SeasonError value)  error,}){
final _that = this;
switch (_that) {
case SeasonInitial():
return initial(_that);case SeasonLoading():
return loading(_that);case SeasonLoaded():
return loaded(_that);case SeasonError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SeasonInitial value)?  initial,TResult? Function( SeasonLoading value)?  loading,TResult? Function( SeasonLoaded value)?  loaded,TResult? Function( SeasonError value)?  error,}){
final _that = this;
switch (_that) {
case SeasonInitial() when initial != null:
return initial(_that);case SeasonLoading() when loading != null:
return loading(_that);case SeasonLoaded() when loaded != null:
return loaded(_that);case SeasonError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Season> seasons,  Season? activeSeason)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SeasonInitial() when initial != null:
return initial();case SeasonLoading() when loading != null:
return loading();case SeasonLoaded() when loaded != null:
return loaded(_that.seasons,_that.activeSeason);case SeasonError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Season> seasons,  Season? activeSeason)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case SeasonInitial():
return initial();case SeasonLoading():
return loading();case SeasonLoaded():
return loaded(_that.seasons,_that.activeSeason);case SeasonError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Season> seasons,  Season? activeSeason)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case SeasonInitial() when initial != null:
return initial();case SeasonLoading() when loading != null:
return loading();case SeasonLoaded() when loaded != null:
return loaded(_that.seasons,_that.activeSeason);case SeasonError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SeasonInitial implements SeasonState {
  const SeasonInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeasonState.initial()';
}


}




/// @nodoc


class SeasonLoading implements SeasonState {
  const SeasonLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SeasonState.loading()';
}


}




/// @nodoc


class SeasonLoaded implements SeasonState {
  const SeasonLoaded({required final  List<Season> seasons, this.activeSeason}): _seasons = seasons;
  

 final  List<Season> _seasons;
 List<Season> get seasons {
  if (_seasons is EqualUnmodifiableListView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seasons);
}

 final  Season? activeSeason;

/// Create a copy of SeasonState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeasonLoadedCopyWith<SeasonLoaded> get copyWith => _$SeasonLoadedCopyWithImpl<SeasonLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonLoaded&&const DeepCollectionEquality().equals(other._seasons, _seasons)&&(identical(other.activeSeason, activeSeason) || other.activeSeason == activeSeason));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_seasons),activeSeason);

@override
String toString() {
  return 'SeasonState.loaded(seasons: $seasons, activeSeason: $activeSeason)';
}


}

/// @nodoc
abstract mixin class $SeasonLoadedCopyWith<$Res> implements $SeasonStateCopyWith<$Res> {
  factory $SeasonLoadedCopyWith(SeasonLoaded value, $Res Function(SeasonLoaded) _then) = _$SeasonLoadedCopyWithImpl;
@useResult
$Res call({
 List<Season> seasons, Season? activeSeason
});




}
/// @nodoc
class _$SeasonLoadedCopyWithImpl<$Res>
    implements $SeasonLoadedCopyWith<$Res> {
  _$SeasonLoadedCopyWithImpl(this._self, this._then);

  final SeasonLoaded _self;
  final $Res Function(SeasonLoaded) _then;

/// Create a copy of SeasonState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seasons = null,Object? activeSeason = freezed,}) {
  return _then(SeasonLoaded(
seasons: null == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<Season>,activeSeason: freezed == activeSeason ? _self.activeSeason : activeSeason // ignore: cast_nullable_to_non_nullable
as Season?,
  ));
}


}

/// @nodoc


class SeasonError implements SeasonState {
  const SeasonError(this.message);
  

 final  String message;

/// Create a copy of SeasonState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeasonErrorCopyWith<SeasonError> get copyWith => _$SeasonErrorCopyWithImpl<SeasonError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SeasonState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $SeasonErrorCopyWith<$Res> implements $SeasonStateCopyWith<$Res> {
  factory $SeasonErrorCopyWith(SeasonError value, $Res Function(SeasonError) _then) = _$SeasonErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$SeasonErrorCopyWithImpl<$Res>
    implements $SeasonErrorCopyWith<$Res> {
  _$SeasonErrorCopyWithImpl(this._self, this._then);

  final SeasonError _self;
  final $Res Function(SeasonError) _then;

/// Create a copy of SeasonState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(SeasonError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
