import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> login({
    required String username,
    required String password,
    int expiresInMins = 30,
  });
  Future<UserModel> getCurrentUser();
  Future<Map<String, dynamic>> refreshToken({required String refreshToken, int expiresInMins = 30});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<UserModel> login({
    required String username,
    required String password,
    int expiresInMins = 30,
  }) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: {'username': username, 'password': password, 'expiresInMins': expiresInMins},
      options: Options(extra: {'requiresAuth': false}),
    );
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final response = await _dio.get(ApiEndpoints.me);
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<Map<String, dynamic>> refreshToken({
    required String refreshToken,
    int expiresInMins = 30,
  }) async {
    final response = await _dio.post(
      ApiEndpoints.refresh,
      data: {'refreshToken': refreshToken, 'expiresInMins': expiresInMins},
    );
    return response.data as Map<String, dynamic>;
  }
}
