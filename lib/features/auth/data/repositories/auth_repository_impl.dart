import '../../../../core/network/api_exception.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../mappers/user_mapper.dart';
import '../models/auth_user_response_model.dart';
import '../models/send_otp_response_model.dart';
import '../models/verify_otp_response_model.dart';

/// Repository implementation coordinating API calls and token storage.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._remoteDataSource,
    this._storage,
  );

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _storage;

  @override
  Future<SendOtpResponseModel> sendOtp(String mobile) {
    return _remoteDataSource.sendOtp(mobile);
  }

  @override
  Future<VerifyOtpResponseModel> verifyOtp({
    required String mobile,
    required String otp,
  }) async {
    final response = await _remoteDataSource.verifyOtp(
      mobile: mobile,
      otp: otp,
    );

    if (response.isNewUser) {
      final tempToken = response.tempToken;
      if (tempToken == null || tempToken.isEmpty) {
        throw const UnknownApiException('Signup token missing from server.');
      }
      await _storage.deleteAccessToken();
      await _storage.saveSignupToken(tempToken);
      await _storage.savePendingMobile(mobile);
    } else {
      final token = response.token;
      if (token == null || token.isEmpty) {
        throw const UnknownApiException('Access token missing from server.');
      }
      await _storage.saveAccessToken(token);
      await _storage.deleteSignupToken();
      await _storage.deletePendingMobile();
    }

    return response;
  }

  @override
  Future<AuthUserResponseModel> completeProfile({
    required String name,
    required String state,
    required String city,
    required String pincode,
  }) async {
    final response = await _remoteDataSource.completeProfile(
      name: name,
      state: state,
      city: city,
      pincode: pincode,
    );

    await _storage.saveAccessToken(response.token);
    await _storage.deleteSignupToken();
    await _storage.deletePendingMobile();

    return response;
  }

  @override
  Future<User> getCurrentUser() async {
    final user = await _remoteDataSource.getCurrentUser();
    return user.toEntity();
  }

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();
    } on ApiException catch (error) {
      // Clear local session even if server logout fails (except network).
      if (error is NetworkException) {
        rethrow;
      }
    } finally {
      await _storage.clearAllTokens();
    }
  }

  @override
  Future<User?> restoreSession() async {
    final hasAccessToken = await _storage.hasAccessToken();
    if (!hasAccessToken) {
      return null;
    }

    try {
      return await getCurrentUser();
    } on UnauthorizedException {
      await _storage.clearAllTokens();
      return null;
    }
  }

  @override
  Future<String?> getSignupPendingMobile() async {
    final signupToken = await _storage.getSignupToken();
    if (signupToken == null || signupToken.isEmpty) {
      return null;
    }
    return _storage.getPendingMobile();
  }
}
