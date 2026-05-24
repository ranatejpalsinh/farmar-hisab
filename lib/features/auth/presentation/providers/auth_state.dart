import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user.dart';

part 'auth_state.freezed.dart';

/// Authentication state for the app session.
@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;

  const factory AuthState.loading() = AuthLoading;

  const factory AuthState.authenticated(User user) = AuthAuthenticated;

  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  const factory AuthState.signupPending({required String mobile}) =
      AuthSignupPending;

  const factory AuthState.error(String message) = AuthError;
}

/// Extension helpers for reading auth state.
extension AuthStateX on AuthState {
  bool get isAuthenticated => this is AuthAuthenticated;

  bool get isSignupPending => this is AuthSignupPending;

  bool get isLoading => this is AuthLoading;

  User? get user => maybeWhen(
        authenticated: (user) => user,
        orElse: () => null,
      );

  String? get signupMobile => maybeWhen(
        signupPending: (mobile) => mobile,
        orElse: () => null,
      );
}
