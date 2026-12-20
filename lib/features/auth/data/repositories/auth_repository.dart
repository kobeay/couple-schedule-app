import 'package:couple_schedule_app/core/network/auth_interceptor.dart';
import 'package:couple_schedule_app/core/storage/token_storage.dart';
import 'package:couple_schedule_app/features/auth/data/datasources/auth_api.dart';
import 'package:couple_schedule_app/features/auth/data/models/login_request.dart';
import 'package:couple_schedule_app/features/auth/data/models/login_response.dart';
import 'package:couple_schedule_app/features/auth/data/models/refresh_request.dart';
import 'package:couple_schedule_app/features/auth/data/models/sign_up_request.dart';
import 'package:couple_schedule_app/features/auth/data/models/user_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class AuthRepository {
  final AuthApi _authApi;
  final TokenStorage _tokenStorage;

  AuthRepository({AuthApi? authApi, TokenStorage? tokenStorage})
    : _authApi = authApi ?? AuthApi(),
      _tokenStorage = tokenStorage ?? TokenStorage();

  Future<void> signUp(SignUpRequest request) async {
    await _authApi.signUp(request);
  }

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _authApi.login(request);

    await _tokenStorage.saveAccessToken(response.accessToken);
    await _tokenStorage.saveRefreshToken(response.refreshToken);

    return response;
  }

  Future<bool> checkAuthLogin() async {
    final token = await _tokenStorage.getAccessToken();

    if (token == null) {
      return false;
    }

    try {
      await _authApi.getMyInfo();

      return true;
    } on DioException catch (e) {
      final refreshTokenMissing = e.error == RefreshFailure.missingRefreshToken;
      final refreshRejected =
          e.requestOptions.path.endsWith('/api/users/refresh') &&
          e.response?.statusCode == 401;

      if (refreshTokenMissing || refreshRejected) {
        return false;
      }

      rethrow;
    }
  }

  Future<UserResponse> getMyInfo() async {
    return await _authApi.getMyInfo();
  }

  Future<void> logout() async {
    try {
      final refreshToken = await _tokenStorage.getRefreshToken();

      if (refreshToken != null) {
        final request = RefreshRequest(refreshToken: refreshToken);

        await _authApi.logout(request);
      }
    } on DioException catch (e) {
      debugPrint('서버 로그아웃 실패: ${e.response?.statusCode}');
    } finally {
      await _tokenStorage.deleteToken();
    }
  }
}
