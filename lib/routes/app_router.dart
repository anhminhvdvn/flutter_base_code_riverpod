import 'package:auto_route/auto_route.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/home_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    // Màn hình khởi động đầu tiên khi mở app
    AutoRoute(page: LoginRoute.page, initial: true),
    // Màn Home (được push tới sau khi đăng nhập thành công)
    AutoRoute(page: HomeRoute.page),

    // Shell chứa Bottom Bar
    // AutoRoute(
    //   page: DashboardRoute.page,
    //   children: [
    //     // Tab 1: Home Flow
    //     AutoRoute(
    //       page: HomeTabRoute.page,
    //       children: [
    //         AutoRoute(page: HomeRoute.page, initial: true),
    //         AutoRoute(page: ArticleDetailRoute.page), // Nằm trong stack của Tab Home
    //       ],
    //     ),
    //     // Tab 2: Cart Flow
    //     AutoRoute(page: CartRoute.page),
    //     // Tab 3: About Flow
    //     AutoRoute(page: AboutRoute.page),
    //     // Tab 4: Notification Flow
    //     AutoRoute(page: NotificationRoute.page),
    //     // Tab 5: Setting Flow
    //     AutoRoute(page: SettingRoute.page),
    //   ],
    // ),
  ];
}
