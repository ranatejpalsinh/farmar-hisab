import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_model.dart';

part 'verify_otp_response_model.freezed.dart';
part 'verify_otp_response_model.g.dart';

/// Response from POST /auth/verify-otp.
///
/// Existing user: [token] + [user] + [isNewUser] = false.
/// New user: [tempToken] + [isNewUser] = true (no [user]).
@freezed
abstract class VerifyOtpResponseModel with _$VerifyOtpResponseModel {
  const factory VerifyOtpResponseModel({
    String? token,
    @JsonKey(name: 'temp_token') String? tempToken,
    @JsonKey(name: 'token_type') required String tokenType,
    @JsonKey(name: 'is_new_user') required bool isNewUser,
    UserModel? user,
  }) = _VerifyOtpResponseModel;

  factory VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseModelFromJson(json);
}
