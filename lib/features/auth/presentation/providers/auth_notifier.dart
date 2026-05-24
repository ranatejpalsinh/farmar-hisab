import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/auth_session_events.dart';
import '../../data/mappers/user_mapper.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

/// Manages authentication state and coordinates auth operations.
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._repository) : super(const AuthState.initial()) {
    _sessionSubscription = AuthSessionEvents.instance.stream.listen((_) {
      sessionExpired();
    });
  }

  final AuthRepository _repository;
  StreamSubscription<void>? _sessionSubscription;

  /// Restores session on app launch.
  Future<void> checkSession() async {
    state = const AuthState.loading();

    try {
      final user = await _repository.restoreSession();
      if (user != null) {
        state = AuthState.authenticated(user);
        return;
      }

      final pendingMobile = await _repository.getSignupPendingMobile();
      if (pendingMobile != null && pendingMobile.isNotEmpty) {
        state = AuthState.signupPending(mobile: pendingMobile);
        return;
      }

      state = const AuthState.unauthenticated();
    } catch (_) {
      state = const AuthState.unauthenticated();
    }
  }

  /// Sends OTP to [mobile]. Returns expiry seconds for resend timer.
  Future<int> sendOtp(String mobile) async {
    state = const AuthState.loading();

    try {
      final response = await _repository.sendOtp(mobile);
      state = const AuthState.unauthenticated();
      return response.expiresInSeconds;
    } catch (error) {
      state = AuthState.error(_messageFrom(error));
      rethrow;
    }
  }

  /// Resends OTP without changing navigation state.
  Future<int> resendOtp(String mobile) async {
    final previous = state;
    state = const AuthState.loading();

    try {
      final response = await _repository.sendOtp(mobile);
      state = previous is AuthSignupPending || previous is AuthUnauthenticated
          ? previous
          : const AuthState.unauthenticated();
      return response.expiresInSeconds;
    } catch (error) {
      state = previous;
      rethrow;
    }
  }

  /// Verifies OTP and updates session state.
  Future<void> verifyOtp({
    required String mobile,
    required String otp,
  }) async {
    state = const AuthState.loading();

    try {
      final response = await _repository.verifyOtp(mobile: mobile, otp: otp);

      if (response.isNewUser) {
        state = AuthState.signupPending(mobile: mobile);
        return;
      }

      final user = response.toEntity();
      if (user == null) {
        throw Exception('User data missing from server.');
      }

      state = AuthState.authenticated(user);
    } catch (error) {
      state = AuthState.error(_messageFrom(error));
      rethrow;
    }
  }

  /// Completes profile for new users.
  Future<void> completeProfile({
    required String name,
    required String stateValue,
    required String city,
    required String pincode,
  }) async {
    state = const AuthState.loading();

    try {
      final response = await _repository.completeProfile(
        name: name,
        state: stateValue,
        city: city,
        pincode: pincode,
      );

      state = AuthState.authenticated(response.toEntity());
    } catch (error) {
      final pendingMobile = await _repository.getSignupPendingMobile();
      if (pendingMobile != null && pendingMobile.isNotEmpty) {
        state = AuthState.signupPending(mobile: pendingMobile);
      } else {
        state = AuthState.error(_messageFrom(error));
      }
      rethrow;
    }
  }

  /// Logs out the current user.
  Future<void> logout() async {
    state = const AuthState.loading();

    try {
      await _repository.logout();
    } catch (_) {
      // Local session cleared in repository on non-network errors.
    }

    state = const AuthState.unauthenticated();
  }

  /// Called when a 401 is received from the API interceptor.
  void sessionExpired() {
    state = const AuthState.unauthenticated();
  }

  /// Clears transient error state.
  void clearError() {
    if (state is AuthError) {
      state = const AuthState.unauthenticated();
    }
  }

  String _messageFrom(Object error) {
    if (error is ApiException) return error.message;
    return 'Something went wrong. Please try again.';
  }

  @override
  void dispose() {
    _sessionSubscription?.cancel();
    super.dispose();
  }
}
