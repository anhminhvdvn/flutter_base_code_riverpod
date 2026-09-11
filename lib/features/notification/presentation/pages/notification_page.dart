import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../l10n/app_localizations.dart';

class AppNotificationItem {
  final String id;
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color iconColor;
  final bool isRead;
  final String category;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.iconColor,
    required this.isRead,
    required this.category,
  });

  AppNotificationItem copyWith({bool? isRead}) {
    return AppNotificationItem(
      id: id,
      title: title,
      message: message,
      time: time,
      icon: icon,
      iconColor: iconColor,
      isRead: isRead ?? this.isRead,
      category: category,
    );
  }
}

@RoutePage()
class NotificationPage extends HookWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selectedCategory = useState<String>('all');

    final notifications = useState<List<AppNotificationItem>>([
      const AppNotificationItem(
        id: '1',
        title: 'Đăng nhập thành công',
        message: 'Bạn vừa đăng nhập vào hệ thống từ thiết bị di động.',
        time: '5 phút trước',
        icon: Icons.security_rounded,
        iconColor: Colors.green,
        isRead: false,
        category: 'system',
      ),
      const AppNotificationItem(
        id: '2',
        title: 'Ưu đãi đặc biệt giảm 30%',
        message: 'Áp dụng mã RIVERPOD30 cho toàn bộ đơn hàng công nghệ trong tuần này!',
        time: '2 giờ trước',
        icon: Icons.local_offer_rounded,
        iconColor: Colors.orange,
        isRead: false,
        category: 'promo',
      ),
      const AppNotificationItem(
        id: '3',
        title: 'Cập nhật phiên bản v1.0.0',
        message: 'Hệ thống đã nâng cấp toàn diện lên Clean Architecture và Riverpod 3.',
        time: '1 ngày trước',
        icon: Icons.system_update_rounded,
        iconColor: Colors.blue,
        isRead: true,
        category: 'system',
      ),
      const AppNotificationItem(
        id: '4',
        title: 'Đơn hàng #89201 đã giao thành công',
        message: 'Kiện hàng MacBook Pro 16" đã được giao tới địa chỉ của bạn.',
        time: '2 ngày trước',
        icon: Icons.local_shipping_rounded,
        iconColor: Colors.purple,
        isRead: true,
        category: 'order',
      ),
    ]);

    final filteredList = notifications.value.where((n) {
      if (selectedCategory.value == 'all') return true;
      return n.category == selectedCategory.value;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all_rounded),
            tooltip: l10n.markAllAsRead,
            onPressed: () {
              notifications.value = notifications.value
                  .map((n) => n.copyWith(isRead: true))
                  .toList();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l10n.markAllAsRead)));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Tất cả'),
                  selected: selectedCategory.value == 'all',
                  onSelected: (_) => selectedCategory.value = 'all',
                ),
                AppSpacing.horizontalXs,
                FilterChip(
                  label: const Text('Hệ thống'),
                  selected: selectedCategory.value == 'system',
                  onSelected: (_) => selectedCategory.value = 'system',
                ),
                AppSpacing.horizontalXs,
                FilterChip(
                  label: const Text('Khuyến mãi'),
                  selected: selectedCategory.value == 'promo',
                  onSelected: (_) => selectedCategory.value = 'promo',
                ),
                AppSpacing.horizontalXs,
                FilterChip(
                  label: const Text('Đơn hàng'),
                  selected: selectedCategory.value == 'order',
                  onSelected: (_) => selectedCategory.value = 'order',
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Notifications List
          Expanded(
            child: filteredList.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_none_rounded,
                          size: 72,
                          color: context.colorScheme.outline,
                        ),
                        AppSpacing.verticalMd,
                        Text(
                          'Không có thông báo nào',
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemCount: filteredList.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = filteredList[index];
                      return ListTile(
                        tileColor: item.isRead
                            ? null
                            : context.colorScheme.primaryContainer.withAlpha(30),
                        leading: CircleAvatar(
                          backgroundColor: item.iconColor.withAlpha(30),
                          child: Icon(item.icon, color: item.iconColor, size: 22),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: TextStyle(
                                  fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold,
                                ),
                              ),
                            ),
                            if (!item.isRead)
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: context.colorScheme.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppSpacing.verticalXs,
                            Text(item.message),
                            AppSpacing.verticalXs,
                            Text(
                              item.time,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.outline,
                              ),
                            ),
                          ],
                        ),
                        onTap: () {
                          notifications.value = [
                            for (final n in notifications.value)
                              if (n.id == item.id) n.copyWith(isRead: true) else n,
                          ];
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
