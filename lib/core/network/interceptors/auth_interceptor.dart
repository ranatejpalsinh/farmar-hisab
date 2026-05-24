import 'package:dio/dio.dart';

import '../../constants/api_constants.dart';
import '../../storage/secure_storage_service.dart';
import '../auth_session_events.dart';

/// Attaches Bearer tokens to authenticated requests.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final SecureStorageService _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_isPublicRoute(options.path)) {
      handler.next(options);
      return;
    }

    final accessToken = await _storage.getAccessToken();
    final signupToken = await _storage.getSignupToken();

    // complete-profile requires signup token specifically.
    final token = _isSignupRoute(options.path)
        ? signupToken ?? accessToken
        : accessToken ?? signupToken;

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      await _storage.clearAllTokens();
      AuthSessionEvents.instance.notifySessionExpired();
    }
    handler.next(err);
  }

  bool _isPublicRoute(String path) {
    return ApiConstants.publicRoutes.any((route) => path.contains(route));
  }

  bool _isSignupRoute(String path) {
    return path.contains(ApiConstants.completeProfile);
  }
}
