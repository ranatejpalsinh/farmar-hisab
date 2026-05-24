/// API-related constants aligned with the Laravel backend.
abstract final class ApiConstants {
  static const String acceptJson = 'application/json';
  static const String contentTypeJson = 'application/json';

  // Auth endpoints (relative to base URL).
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String completeProfile = '/auth/complete-profile';
  static const String me = '/auth/me';
  static const String logout = '/auth/logout';

  // Season endpoints.
  static const String seasons = '/seasons';
  static const String seasonsActive = '/seasons/active';

  static String seasonClose(int id) => '/seasons/$id/close';

  /// Public routes that must not receive an Authorization header.
  static const List<String> publicRoutes = [
    sendOtp,
    verifyOtp,
  ];
}
