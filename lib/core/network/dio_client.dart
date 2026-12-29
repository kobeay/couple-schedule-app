import 'package:couple_schedule_app/core/network/auth_interceptor.dart';
import 'package:couple_schedule_app/core/storage/token_storage.dart';
import 'package:couple_schedule_app/features/auth/data/datasources/auth_api.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class DioClient {
  static final String _baseUrl = _resolveBaseUrl();

  static String _resolveBaseUrl() {
    switch (appFlavor) {
      case 'dev':
        return const String.fromEnvironment(
          'BASE_URL',
          defaultValue: 'http://127.0.0.1:8080',
        );

      case 'prod':
        return 'https://dayring-server.onrender.com';

      default:
        throw StateError('지원하지 않는 실행 환경입니다.');
    }
  }

  static final BaseOptions _options = BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    contentType: Headers.jsonContentType,
  );

  static final Dio dio = Dio(_options);

  static final Dio refreshDio = Dio(_options);

  static void initialize() {
    dio.interceptors.add(
      AuthInterceptor(TokenStorage(), AuthApi(dio: refreshDio), dio),
    );
  }
}
