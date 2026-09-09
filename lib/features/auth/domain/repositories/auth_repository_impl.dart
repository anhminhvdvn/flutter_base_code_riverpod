import 'package:dio/dio.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/failure.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> login(String email, String password) async {
    try {
      final model = await remoteDataSource.login(email, password);
      return UserEntity(id: model.id, email: model.email);
    } on DioException catch (e) {
      final appException = e.error is AppException
          ? e.error as AppException
          : const AppException(ErrorType.unknown);
      throw ServerFailure(appException.type, statusCode: appException.statusCode);
    }
  }
}
