import 'package:flutter/material.dart';

import '../network/api_exception.dart';
import '../theme/app_colors.dart';

/// Utility for showing snackbar messages across the app.
abstract final class SnackbarUtils {
  static void showSuccess(BuildContext context, String message) {
    _show(context, message, AppColors.success);
  }

  static void showError(BuildContext context, String message) {
    _show(context, message, AppColors.error);
  }

  static void showApiError(BuildContext context, Object error) {
    showError(context, formatApiError(error));
  }

  /// Formats [ApiException] and other errors into a user-friendly message.
  static String formatApiError(Object error) {
    if (error is ValidationException) {
      if (error.errors != null && error.errors!.isNotEmpty) {
        return _flattenValidationErrors(error.errors!);
      }
      return error.message;
    }
    if (error is ApiException) {
      return error.message;
    }
    return 'Something went wrong. Please try again.';
  }

  static String _flattenValidationErrors(Map<String, dynamic> errors) {
    final messages = <String>[];
    for (final entry in errors.entries) {
      final value = entry.value;
      if (value is List && value.isNotEmpty) {
        messages.add(value.first.toString());
      } else if (value is String) {
        messages.add(value);
      }
    }
    return messages.isNotEmpty ? messages.first : 'Validation failed.';
  }

  static void _show(BuildContext context, String message, Color color) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: color,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}
