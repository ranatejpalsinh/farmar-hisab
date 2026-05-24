import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../config/app_config.dart';

/// Logs HTTP requests and responses when debug logging is enabled.
class LoggingInterceptor extends Interceptor {
  LoggingInterceptor(this._config);

  final AppConfig _config;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_config.enableNetworkLogs) {
      developer.log(
        'REQUEST [${options.method}] ${options.uri}',
        name: 'Dio',
      );
      if (options.data != null) {
        developer.log('Body: ${options.data}', name: 'Dio');
      }
    }
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    if (_config.enableNetworkLogs) {
      developer.log(
        'RESPONSE [${response.statusCode}] ${response.requestOptions.uri}',
        name: 'Dio',
      );
      debugPrint('Response data: ${response.data}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_config.enableNetworkLogs) {
      developer.log(
        'ERROR [${err.response?.statusCode}] ${err.requestOptions.uri}: ${err.message}',
        name: 'Dio',
      );
    }
    handler.next(err);
  }
}
