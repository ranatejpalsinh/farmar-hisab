// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerifyOtpResponseModel _$VerifyOtpResponseModelFromJson(
  Map<String, dynamic> json,
) => _VerifyOtpResponseModel(
  token: json['token'] as String?,
  tempToken: json['temp_token'] as String?,
  tokenType: json['token_type'] as String,
  isNewUser: json['is_new_user'] as bool,
  user: json['user'] == null
      ? null
      : UserModel.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VerifyOtpResponseModelToJson(
  _VerifyOtpResponseModel instance,
) => <String, dynamic>{
  'token': instance.token,
  'temp_token': instance.tempToken,
  'token_type': instance.tokenType,
  'is_new_user': instance.isNewUser,
  'user': instance.user,
};
