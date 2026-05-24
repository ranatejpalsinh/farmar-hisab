import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_response_model.freezed.dart';
part 'send_otp_response_model.g.dart';

/// Response from POST /auth/send-otp.
@freezed
abstract class SendOtpResponseModel with _$SendOtpResponseModel {
  const factory SendOtpResponseModel({
    required String mobile,
    @JsonKey(name: 'expires_in_seconds') required int expiresInSeconds,
    String? otp,
  }) = _SendOtpResponseModel;

  factory SendOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendOtpResponseModelFromJson(json);
}
