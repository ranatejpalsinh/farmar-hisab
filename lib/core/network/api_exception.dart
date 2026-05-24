/// Base class for all API-related exceptions.
sealed class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.errors});

  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  @override
  String toString() => message;
}

/// Thrown when the device has no connectivity or the request times out.
final class NetworkException extends ApiException {
  const NetworkException(super.message, {super.statusCode});
}

/// Thrown when the server returns a 5xx error.
final class ServerException extends ApiException {
  const ServerException(super.message, {super.statusCode, super.errors});
}

/// Thrown when the server returns 401 Unauthorized.
final class UnauthorizedException extends ApiException {
  const UnauthorizedException(super.message, {super.statusCode});
}

/// Thrown when the server returns 422 validation errors.
final class ValidationException extends ApiException {
  const ValidationException(super.message, {super.statusCode, super.errors});
}

/// Thrown when the server returns 409 Conflict.
final class ConflictException extends ApiException {
  const ConflictException(super.message, {super.statusCode, super.errors});
}

/// Thrown for unexpected or unhandled API errors.
final class UnknownApiException extends ApiException {
  const UnknownApiException(super.message, {super.statusCode, super.errors});
}
