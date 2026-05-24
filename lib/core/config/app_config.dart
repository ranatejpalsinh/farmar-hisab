import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'environment.dart';

/// Runtime configuration loaded from dart-defines.
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.baseUrl,
    required this.connectTimeout,
    required this.receiveTimeout,
    required this.enableNetworkLogs,
  });

  final Environment environment;
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final bool enableNetworkLogs;

  bool get isDev => environment == Environment.dev;
  bool get isProd => environment == Environment.prod;

  /// Reads config from compile-time environment variables.
  factory AppConfig.fromEnvironment() {
    const envString = String.fromEnvironment('ENV', defaultValue: 'dev');
    const baseUrl = String.fromEnvironment(
      'BASE_URL',
      defaultValue: 'http://localhost:8080/api/v1',
    );
    const connectTimeoutMs = int.fromEnvironment(
      'CONNECT_TIMEOUT_MS',
      defaultValue: 30000,
    );
    const receiveTimeoutMs = int.fromEnvironment(
      'RECEIVE_TIMEOUT_MS',
      defaultValue: 30000,
    );
    const enableNetworkLogs = bool.fromEnvironment(
      'ENABLE_NETWORK_LOGS',
      defaultValue: true,
    );

    return AppConfig(
      environment: Environment.fromString(envString),
      baseUrl: baseUrl,
      connectTimeout: Duration(milliseconds: connectTimeoutMs),
      receiveTimeout: Duration(milliseconds: receiveTimeoutMs),
      enableNetworkLogs: enableNetworkLogs,
    );
  }
}

/// Global app configuration provider.
final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);
