import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../providers/auth_providers.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  FutureOr<void> build() {
    // Trạng thái ban đầu của màn hình đăng nhập là rảnh rỗi (idle)
    return null;
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final loginUseCase = ref.read(loginUseCaseProvider);
      await loginUseCase(email: email, password: password);
      // Invalidate currentUserProvider để toàn bộ app cập nhật session mới
      ref.invalidate(currentUserProvider);
    });
  }

  void reset() {
    state = const AsyncData(null);
  }
}
