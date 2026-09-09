import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/network/token_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

part 'auth_repository_impl.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  );
}

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({required this.remoteDataSource, required this.tokenStorage});

  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  @override
  Future<UserEntity> login(String email, String password) async {
    try {
      final response = await remoteDataSource.login(email: email, password: password);

      final payload = response['data'] as Map<String, dynamic>?;
      if (payload == null) {
        throw const AppException(ErrorType.unknown);
      }

      final token = payload['token'] as String?;
      if (token != null && token.isNotEmpty) {
        await tokenStorage.saveTokens(accessToken: token, refreshToken: '');
      }

      final userJson = payload['user'] as Map<String, dynamic>;
      return UserEntity(
        id: userJson['id'] as String? ?? '',
        email: userJson['email'] as String? ?? '',
        name: userJson['name'] as String? ?? '',
        avatar: userJson['avatar'] as String? ?? '',
      );
    } on DioException catch (e) {
      final appException = e.error is AppException
          ? e.error as AppException
          : const AppException(ErrorType.unknown);
      throw ServerFailure(appException.type, statusCode: appException.statusCode);
    }
  }
}
