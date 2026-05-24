import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_model.dart';

part 'auth_user_response_model.freezed.dart';
part 'auth_user_response_model.g.dart';

/// Auth response with access token and user (verify existing / complete-profile).
@freezed
abstract class AuthUserResponseModel with _$AuthUserResponseModel {
  const factory AuthUserResponseModel({
    required String token,
    @JsonKey(name: 'token_type') required String tokenType,
    @JsonKey(name: 'is_new_user') required bool isNewUser,
    required UserModel user,
  }) = _AuthUserResponseModel;

  factory AuthUserResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthUserResponseModelFromJson(json);
}
