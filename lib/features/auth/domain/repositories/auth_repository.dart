import '../../data/models/auth_user_response_model.dart';
import '../../data/models/send_otp_response_model.dart';
import '../../data/models/verify_otp_response_model.dart';
import '../entities/user.dart';

/// Contract for authentication operations.
abstract class AuthRepository {
  Future<SendOtpResponseModel> sendOtp(String mobile);

  Future<VerifyOtpResponseModel> verifyOtp({
    required String mobile,
    required String otp,
  });

  Future<AuthUserResponseModel> completeProfile({
    required String name,
    required String state,
    required String city,
    required String pincode,
  });

  Future<User> getCurrentUser();

  Future<void> logout();

  /// Restores session from stored access token via GET /auth/me.
  /// Returns null if no token or session is invalid.
  Future<User?> restoreSession();

  /// Returns mobile if signup token exists without access token.
  Future<String?> getSignupPendingMobile();
}
