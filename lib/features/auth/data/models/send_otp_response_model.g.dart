// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_otp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SendOtpResponseModel _$SendOtpResponseModelFromJson(
  Map<String, dynamic> json,
) => _SendOtpResponseModel(
  mobile: json['mobile'] as String,
  expiresInSeconds: (json['expires_in_seconds'] as num).toInt(),
  otp: json['otp'] as String?,
);

Map<String, dynamic> _$SendOtpResponseModelToJson(
  _SendOtpResponseModel instance,
) => <String, dynamic>{
  'mobile': instance.mobile,
  'expires_in_seconds': instance.expiresInSeconds,
  'otp': instance.otp,
};
