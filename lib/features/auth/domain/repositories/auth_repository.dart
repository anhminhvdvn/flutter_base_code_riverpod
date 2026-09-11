import '../entities/user_entity.dart';

abstract interface class AuthRepository {
  Future<void> login({required String username, required String password});

  Future<UserEntity?> getCurrentUser();
  Future<String?> refreshToken();
  Future<void> logout();
}
