import 'package:dio/dio.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._remoteDataSource, this._tokenStorage);

  @override
  Future<void> login({required String username, required String password}) async {
    try {
      final model = await _remoteDataSource.login(username: username, password: password);
      if (model.accessToken != null && model.refreshToken != null) {
        await _tokenStorage.saveTokens(
          accessToken: model.accessToken!,
          refreshToken: model.refreshToken!,
        );
      } else {
        if (model.accessToken != null) {
          await _tokenStorage.saveAccessToken(model.accessToken!);
        }
        if (model.refreshToken != null) {
          await _tokenStorage.saveRefreshToken(model.refreshToken!);
        }
      }
    } on DioException catch (e) {
      if (e.error is AppException) {
        throw e.error as AppException;
      }
      throw ErrorInterceptor().mapDioError(e);
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      if (token == null) return null;
      final model = await _remoteDataSource.getCurrentUser();
      return model.toEntity();
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      if (statusCode == 401) {
        await _tokenStorage.clearTokens();
        return null;
      }
      if (e.error is AppException) {
        final appError = e.error as AppException;
        if (appError.type == ErrorType.unauthorized) {
          await _tokenStorage.clearTokens();
          return null;
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String?> refreshToken() async {
    try {
      final currentRefreshToken = await _tokenStorage.getRefreshToken();
      if (currentRefreshToken == null) return null;

      final data = await _remoteDataSource.refreshToken(refreshToken: currentRefreshToken);
      final newAccessToken = data['accessToken'] as String?;
      final newRefreshToken = data['refreshToken'] as String?;

      if (newAccessToken != null && newRefreshToken != null) {
        await _tokenStorage.saveTokens(accessToken: newAccessToken, refreshToken: newRefreshToken);
      } else {
        if (newAccessToken != null) {
          await _tokenStorage.saveAccessToken(newAccessToken);
        }
        if (newRefreshToken != null) {
          await _tokenStorage.saveRefreshToken(newRefreshToken);
        }
      }
      return newAccessToken;
    } on DioException catch (e) {
      if (e.error is AppException) {
        throw e.error as AppException;
      }
      throw ErrorInterceptor().mapDioError(e);
    }
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clearTokens();
  }
}
