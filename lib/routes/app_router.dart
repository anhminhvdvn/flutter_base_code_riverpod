import 'package:auto_route/auto_route.dart';

import '../../features/about/presentation/pages/about_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/notification/presentation/pages/notification_page.dart';
import '../../features/settings/presentation/pages/setting_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'guards/auth_guard.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthGuard authGuard;

  AppRouter({required this.authGuard});

  @override
  List<AutoRoute> get routes => [
    // 1. Splash Screen: Màn hình khởi động đầu tiên (kiểm tra token và auto-login)
    AutoRoute(page: SplashRoute.page, initial: true),

    // 2. Màn hình Đăng nhập
    AutoRoute(page: LoginRoute.page),

    // 3. Dashboard quản lý 5 tab (được bảo vệ bởi AuthGuard)
    AutoRoute(
      page: DashboardRoute.page,
      guards: [authGuard],
      children: [
        AutoRoute(page: HomeRoute.page, initial: true),
        AutoRoute(page: CartRoute.page),
        AutoRoute(page: AboutRoute.page),
        AutoRoute(page: NotificationRoute.page),
        AutoRoute(page: SettingRoute.page),
      ],
    ),
  ];
}
