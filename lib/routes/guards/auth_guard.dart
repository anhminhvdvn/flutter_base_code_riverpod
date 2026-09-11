import 'package:auto_route/auto_route.dart';

import '../../core/storage/token_storage.dart';
import '../app_router.dart';

class AuthGuard extends AutoRouteGuard {
  final TokenStorage _tokenStorage;

  AuthGuard(this._tokenStorage);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final token = await _tokenStorage.getAccessToken();
    final isAuthenticated = token != null && token.isNotEmpty;

    if (isAuthenticated) {
      // Cho phép tiếp tục tới route được yêu cầu
      resolver.next(true);
    } else {
      // Hủy bỏ route hiện tại và chuyển hướng về màn hình đăng nhập
      resolver.next(false);
      await router.replaceAll([const LoginRoute()]);
    }
  }
}
