/// Form validators aligned with Laravel backend rules.
abstract final class Validators {
  static final RegExp _indianMobileRegex = RegExp(r'^[6-9]\d{9}$');

  /// Validates a 10-digit Indian mobile number (must start with 6-9).
  static String? validateIndianMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }

    final mobile = value.trim();
    if (mobile.length != 10) {
      return 'Enter a valid 10-digit mobile number';
    }

    if (!_indianMobileRegex.hasMatch(mobile)) {
      return 'Enter a valid 10-digit Indian mobile number';
    }

    return null;
  }

  /// Validates a 6-digit OTP.
  static String? validateOtp(String? value, {int length = 6}) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }
    if (value.length != length) {
      return 'Enter a valid $length-digit OTP';
    }
    return null;
  }

  /// Validates required text fields.
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validates a 6-digit pincode.
  static String? validatePincode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Pincode is required';
    }
    if (value.length != 6) {
      return 'Enter a valid 6-digit pincode';
    }
    return null;
  }
}
