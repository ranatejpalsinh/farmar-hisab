// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthUserResponseModel _$AuthUserResponseModelFromJson(
  Map<String, dynamic> json,
) => _AuthUserResponseModel(
  token: json['token'] as String,
  tokenType: json['token_type'] as String,
  isNewUser: json['is_new_user'] as bool,
  user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AuthUserResponseModelToJson(
  _AuthUserResponseModel instance,
) => <String, dynamic>{
  'token': instance.token,
  'token_type': instance.tokenType,
  'is_new_user': instance.isNewUser,
  'user': instance.user,
};
