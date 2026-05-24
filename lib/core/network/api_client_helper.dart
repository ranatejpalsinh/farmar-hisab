import 'package:dio/dio.dart';

import 'api_exception.dart';
import 'api_response.dart';
import 'dio_client.dart';

/// Parses the standard Laravel API envelope and returns typed [data].
T parseEnvelope<T>(
  Response<dynamic> response,
  T Function(Map<String, dynamic> json) fromJson,
) {
  final rawData = response.data;
  if (rawData is! Map<String, dynamic>) {
    throw const UnknownApiException('Invalid response format from server.');
  }

  final envelope = ApiResponse<Map<String, dynamic>>.fromJson(
    rawData,
    (json) => json as Map<String, dynamic>,
  );

  if (!envelope.success) {
    throw _mapFailureException(
      message: envelope.message,
      statusCode: response.statusCode,
      errors: envelope.errors,
    );
  }

  final data = envelope.data;
  if (data == null) {
    if (T == Null || null is T) {
      return null as T;
    }
    throw UnknownApiException(
      envelope.message,
      statusCode: response.statusCode,
    );
  }

  return fromJson(data);
}

/// Parses envelope when [data] is a JSON array.
List<T> parseEnvelopeList<T>(
  Response<dynamic> response,
  T Function(Map<String, dynamic> json) fromJson,
) {
  final rawData = response.data;
  if (rawData is! Map<String, dynamic>) {
    throw const UnknownApiException('Invalid response format from server.');
  }

  final envelope = ApiResponse<List<dynamic>>.fromJson(
    rawData,
    (json) => json as List<dynamic>,
  );

  if (!envelope.success) {
    throw _mapFailureException(
      message: envelope.message,
      statusCode: response.statusCode,
      errors: envelope.errors,
    );
  }

  final data = envelope.data;
  if (data == null) {
    return [];
  }

  return data
      .whereType<Map<String, dynamic>>()
      .map(fromJson)
      .toList(growable: false);
}

/// Parses envelope when [data] may be null (e.g. no active season).
T? parseEnvelopeNullable<T>(
  Response<dynamic> response,
  T Function(Map<String, dynamic> json) fromJson,
) {
  final rawData = response.data;
  if (rawData is! Map<String, dynamic>) {
    throw const UnknownApiException('Invalid response format from server.');
  }

  final envelope = ApiResponse<Map<String, dynamic>>.fromJson(
    rawData,
    (json) => json as Map<String, dynamic>,
  );

  if (!envelope.success) {
    throw _mapFailureException(
      message: envelope.message,
      statusCode: response.statusCode,
      errors: envelope.errors,
    );
  }

  final data = envelope.data;
  if (data == null) {
    return null;
  }

  return fromJson(data);
}

/// Parses envelope when [data] is null (e.g. logout).
void parseEmptyEnvelope(Response<dynamic> response) {
  final rawData = response.data;
  if (rawData is! Map<String, dynamic>) {
    throw const UnknownApiException('Invalid response format from server.');
  }

  final envelope = ApiResponse<dynamic>.fromJson(rawData, (json) => json);
  if (!envelope.success) {
    throw _mapFailureException(
      message: envelope.message,
      statusCode: response.statusCode,
      errors: envelope.errors,
    );
  }
}

/// Wraps Dio calls and maps [DioException] to [ApiException].
Future<T> executeRequest<T>(
  Future<Response<dynamic>> Function() request,
  T Function(Response<dynamic> response) parser,
) async {
  try {
    final response = await request();
    return parser(response);
  } on DioException catch (error) {
    throw mapDioException(error);
  }
}

ApiException _mapFailureException({
  required String message,
  required int? statusCode,
  Map<String, dynamic>? errors,
}) {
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
}
