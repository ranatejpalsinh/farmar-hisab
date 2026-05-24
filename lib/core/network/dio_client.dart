import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../constants/api_constants.dart';
import '../storage/secure_storage_service.dart';
import 'api_exception.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

/// Creates and configures the shared Dio HTTP client.
Dio createDioClient({
  required AppConfig config,
  required SecureStorageService storage,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      headers: {
        'Accept': ApiConstants.acceptJson,
        'Content-Type': ApiConstants.contentTypeJson,
      },
    ),
  );

  dio.interceptors.addAll([
    LoggingInterceptor(config),
    AuthInterceptor(storage),
  ]);

  return dio;
}

/// Global Dio provider for API calls.
final dioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  final storage = ref.watch(secureStorageProvider);
  return createDioClient(config: config, storage: storage);
});

/// Maps [DioException] to typed [ApiException] instances.
ApiException mapDioException(DioException error) {
  final response = error.response;
  final statusCode = response?.statusCode;
  final data = response?.data;

  String message = 'Something went wrong. Please try again.';
  Map<String, dynamic>? errors;

  if (data is Map<String, dynamic>) {
    message = data['message'] as String? ?? message;
    final rawErrors = data['errors'];
    if (rawErrors is Map<String, dynamic>) {
      errors = rawErrors;
    }
  }

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return NetworkException(
        'Unable to connect. Please check your internet connection.',
        statusCode: statusCode,
      );
    case DioExceptionType.badResponse:
      if (statusCode == 401) {
        return UnauthorizedException(message, statusCode: statusCode);
      }
      if (statusCode == 409) {
        return ConflictException(message, statusCode: statusCode, errors: errors);
      }
      if (statusCode == 422) {
        return ValidationException(
          message,
          statusCode: statusCode,
          errors: errors,
        );
      }
      if (statusCode != null && statusCode >= 500) {
        return ServerException(
          message,
          statusCode: statusCode,
          errors: errors,
        );
      }
      return UnknownApiException(
        message,
        statusCode: statusCode,
        errors: errors,
      );
    case DioExceptionType.cancel:
      return const NetworkException('Request was cancelled.');
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return UnknownApiException(message, statusCode: statusCode, errors: errors);
  }
}
