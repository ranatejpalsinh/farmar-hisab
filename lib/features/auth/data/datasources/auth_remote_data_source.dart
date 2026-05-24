import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client_helper.dart';
import '../models/auth_user_response_model.dart';
import '../models/send_otp_response_model.dart';
import '../models/user_model.dart';
import '../models/verify_otp_response_model.dart';

/// Remote auth API contract.
abstract class AuthRemoteDataSource {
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

  Future<UserModel> getCurrentUser();

  Future<void> logout();
}

/// Dio implementation of [AuthRemoteDataSource].
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<SendOtpResponseModel> sendOtp(String mobile) {
    return executeRequest(
      () => _dio.post<Map<String, dynamic>>(
        ApiConstants.sendOtp,
        data: {'mobile': mobile},
      ),
      (response) => parseEnvelope(
        response,
        SendOtpResponseModel.fromJson,
      ),
    );
  }

  @override
  Future<VerifyOtpResponseModel> verifyOtp({
    required String mobile,
    required String otp,
  }) {
    return executeRequest(
      () => _dio.post<Map<String, dynamic>>(
        ApiConstants.verifyOtp,
        data: {'mobile': mobile, 'otp': otp},
      ),
      (response) => parseEnvelope(
        response,
        VerifyOtpResponseModel.fromJson,
      ),
    );
  }

  @override
  Future<AuthUserResponseModel> completeProfile({
    required String name,
    required String state,
    required String city,
    required String pincode,
  }) {
    return executeRequest(
      () => _dio.post<Map<String, dynamic>>(
        ApiConstants.completeProfile,
        data: {
          'name': name,
          'state': state,
          'city': city,
          'pincode': pincode,
        },
      ),
      (response) => parseEnvelope(
        response,
        AuthUserResponseModel.fromJson,
      ),
    );
  }

  @override
  Future<UserModel> getCurrentUser() {
    return executeRequest(
      () => _dio.get<Map<String, dynamic>>(ApiConstants.me),
      (response) => parseEnvelope(response, UserModel.fromJson),
    );
  }

  @override
  Future<void> logout() {
    return executeRequest(
      () => _dio.post<Map<String, dynamic>>(ApiConstants.logout),
      parseEmptyEnvelope,
    );
  }
}
