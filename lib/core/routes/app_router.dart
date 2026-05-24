import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/auth/presentation/providers/auth_state.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/seasons/presentation/screens/create_season_screen.dart';
import '../../features/seasons/presentation/screens/seasons_list_screen.dart';
import 'route_paths.dart';

/// Global GoRouter provider with auth route guards.
final routerProvider = Provider<GoRouter>((ref) {
  final refreshListenable = ref.watch(routerRefreshProvider);

  return GoRouter(
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    refreshListenable: refreshListenable,
    redirect: (context, state) {
      final authState = ref.read(authNotifierProvider);
      final location = state.matchedLocation;

      if (location == RoutePaths.splash) {
        return null;
      }

      final isAuthenticated = authState.isAuthenticated;
      final isSignupPending = authState.isSignupPending;
      final isLoading = authState.isLoading;
      final isInitial = authState is AuthInitial;

      if (location == RoutePaths.dashboard && !isAuthenticated) {
        if (isSignupPending) return RoutePaths.register;
        return RoutePaths.login;
      }

      if ((location == RoutePaths.seasons ||
              location == RoutePaths.seasonsCreate) &&
          !isAuthenticated) {
        return RoutePaths.login;
      }

      if (location == RoutePaths.register) {
        if (isAuthenticated) return RoutePaths.dashboard;
        if (!isSignupPending && !isLoading && !isInitial) {
          return RoutePaths.login;
        }
      }

      if ((location == RoutePaths.login || location == RoutePaths.otp) &&
          isAuthenticated) {
        return RoutePaths.dashboard;
      }

      if ((location == RoutePaths.login || location == RoutePaths.otp) &&
          isSignupPending) {
        return RoutePaths.register;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.otp,
        name: 'otp',
        builder: (context, state) {
          final extra = state.extra;
          var mobile = '';
          var expiresInSeconds = 60;

          if (extra is Map<String, dynamic>) {
            mobile = extra['mobile'] as String? ?? '';
            expiresInSeconds = extra['expiresInSeconds'] as int? ?? 60;
          } else if (extra is String) {
            mobile = extra;
          }

          return OtpScreen(
            mobile: mobile,
            expiresInSeconds: expiresInSeconds,
          );
        },
      ),
      GoRoute(
        path: RoutePaths.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.seasons,
        name: 'seasons',
        builder: (context, state) => const SeasonsListScreen(),
      ),
      GoRoute(
        path: RoutePaths.seasonsCreate,
        name: 'seasonsCreate',
        builder: (context, state) => const CreateSeasonScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Text('No route found for: ${state.uri}'),
      ),
    ),
  );
});
