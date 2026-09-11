import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../routes/app_router.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AutoTabsScaffold(
      routes: const [HomeRoute(), CartRoute(), AboutRoute(), NotificationRoute(), SettingRoute()],
      bottomNavigationBuilder: (_, tabsRouter) {
        return NavigationBar(
          selectedIndex: tabsRouter.activeIndex,
          onDestinationSelected: tabsRouter.setActiveIndex,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: l10n.tabHome,
            ),
            NavigationDestination(
              icon: const Badge(label: Text('3'), child: Icon(Icons.shopping_cart_outlined)),
              selectedIcon: const Badge(label: Text('3'), child: Icon(Icons.shopping_cart_rounded)),
              label: l10n.tabCart,
            ),
            NavigationDestination(
              icon: const Icon(Icons.info_outline_rounded),
              selectedIcon: const Icon(Icons.info_rounded),
              label: l10n.tabAbout,
            ),
            NavigationDestination(
              icon: const Badge(child: Icon(Icons.notifications_outlined)),
              selectedIcon: const Badge(child: Icon(Icons.notifications_rounded)),
              label: l10n.tabNotifications,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings_rounded),
              label: l10n.tabSettings,
            ),
          ],
        );
      },
    );
  }
}
