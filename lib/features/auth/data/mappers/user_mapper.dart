import '../../data/models/auth_user_response_model.dart';
import '../../data/models/send_otp_response_model.dart';
import '../../data/models/user_model.dart';
import '../../data/models/verify_otp_response_model.dart';
import '../../domain/entities/user.dart';

/// Maps auth data models to domain entities.
extension UserModelMapper on UserModel {
  User toEntity() {
    return User(
      id: id,
      name: name,
      mobile: mobile,
      state: state,
      city: city,
      pincode: pincode,
    );
  }
}

/// Convenience mapper for auth responses containing a user.
extension AuthUserResponseMapper on AuthUserResponseModel {
  User toEntity() => user.toEntity();
}

/// Convenience mapper for verify OTP when user is present.
extension VerifyOtpResponseMapper on VerifyOtpResponseModel {
  User? toEntity() => user?.toEntity();
}

/// Re-export for repository return types.
typedef SendOtpResult = SendOtpResponseModel;
typedef VerifyOtpResult = VerifyOtpResponseModel;
typedef AuthUserResult = AuthUserResponseModel;
