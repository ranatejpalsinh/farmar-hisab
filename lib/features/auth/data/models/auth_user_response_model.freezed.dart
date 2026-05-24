// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_user_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthUserResponseModel {

 String get token;@JsonKey(name: 'token_type') String get tokenType;@JsonKey(name: 'is_new_user') bool get isNewUser; UserModel get user;
/// Create a copy of AuthUserResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserResponseModelCopyWith<AuthUserResponseModel> get copyWith => _$AuthUserResponseModelCopyWithImpl<AuthUserResponseModel>(this as AuthUserResponseModel, _$identity);

  /// Serializes this AuthUserResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUserResponseModel&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.isNewUser, isNewUser) || other.isNewUser == isNewUser)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,tokenType,isNewUser,user);

@override
String toString() {
  return 'AuthUserResponseModel(token: $token, tokenType: $tokenType, isNewUser: $isNewUser, user: $user)';
}


}

/// @nodoc
abstract mixin class $AuthUserResponseModelCopyWith<$Res>  {
  factory $AuthUserResponseModelCopyWith(AuthUserResponseModel value, $Res Function(AuthUserResponseModel) _then) = _$AuthUserResponseModelCopyWithImpl;
@useResult
$Res call({
 String token,@JsonKey(name: 'token_type') String tokenType,@JsonKey(name: 'is_new_user') bool isNewUser, UserModel user
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthUserResponseModelCopyWithImpl<$Res>
    implements $AuthUserResponseModelCopyWith<$Res> {
  _$AuthUserResponseModelCopyWithImpl(this._self, this._then);

  final AuthUserResponseModel _self;
  final $Res Function(AuthUserResponseModel) _then;

/// Create a copy of AuthUserResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? tokenType = null,Object? isNewUser = null,Object? user = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}
/// Create a copy of AuthUserResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthUserResponseModel].
extension AuthUserResponseModelPatterns on AuthUserResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUserResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUserResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUserResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _AuthUserResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUserResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUserResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token, @JsonKey(name: 'token_type')  String tokenType, @JsonKey(name: 'is_new_user')  bool isNewUser,  UserModel user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUserResponseModel() when $default != null:
return $default(_that.token,_that.tokenType,_that.isNewUser,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token, @JsonKey(name: 'token_type')  String tokenType, @JsonKey(name: 'is_new_user')  bool isNewUser,  UserModel user)  $default,) {final _that = this;
switch (_that) {
case _AuthUserResponseModel():
return $default(_that.token,_that.tokenType,_that.isNewUser,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token, @JsonKey(name: 'token_type')  String tokenType, @JsonKey(name: 'is_new_user')  bool isNewUser,  UserModel user)?  $default,) {final _that = this;
switch (_that) {
case _AuthUserResponseModel() when $default != null:
return $default(_that.token,_that.tokenType,_that.isNewUser,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthUserResponseModel implements AuthUserResponseModel {
  const _AuthUserResponseModel({required this.token, @JsonKey(name: 'token_type') required this.tokenType, @JsonKey(name: 'is_new_user') required this.isNewUser, required this.user});
  factory _AuthUserResponseModel.fromJson(Map<String, dynamic> json) => _$AuthUserResponseModelFromJson(json);

@override final  String token;
@override@JsonKey(name: 'token_type') final  String tokenType;
@override@JsonKey(name: 'is_new_user') final  bool isNewUser;
@override final  UserModel user;

/// Create a copy of AuthUserResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUserResponseModelCopyWith<_AuthUserResponseModel> get copyWith => __$AuthUserResponseModelCopyWithImpl<_AuthUserResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthUserResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUserResponseModel&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.isNewUser, isNewUser) || other.isNewUser == isNewUser)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,tokenType,isNewUser,user);

@override
String toString() {
  return 'AuthUserResponseModel(token: $token, tokenType: $tokenType, isNewUser: $isNewUser, user: $user)';
}


}

/// @nodoc
abstract mixin class _$AuthUserResponseModelCopyWith<$Res> implements $AuthUserResponseModelCopyWith<$Res> {
  factory _$AuthUserResponseModelCopyWith(_AuthUserResponseModel value, $Res Function(_AuthUserResponseModel) _then) = __$AuthUserResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String token,@JsonKey(name: 'token_type') String tokenType,@JsonKey(name: 'is_new_user') bool isNewUser, UserModel user
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$AuthUserResponseModelCopyWithImpl<$Res>
    implements _$AuthUserResponseModelCopyWith<$Res> {
  __$AuthUserResponseModelCopyWithImpl(this._self, this._then);

  final _AuthUserResponseModel _self;
  final $Res Function(_AuthUserResponseModel) _then;

/// Create a copy of AuthUserResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? tokenType = null,Object? isNewUser = null,Object? user = null,}) {
  return _then(_AuthUserResponseModel(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}

/// Create a copy of AuthUserResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
