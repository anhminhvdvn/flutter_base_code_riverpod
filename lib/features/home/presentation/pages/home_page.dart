import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../product/presentation/providers/product_providers.dart';
import '../../../product/presentation/widgets/product_card.dart';

@RoutePage()
class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserProvider);
    final productsAsync = ref.watch(productListProvider);

    final categories = [
      {'name': 'Laptop', 'icon': Icons.laptop_mac_rounded, 'color': Colors.blue},
      {'name': 'Điện thoại', 'icon': Icons.smartphone_rounded, 'color': Colors.purple},
      {'name': 'Tai nghe', 'icon': Icons.headphones_rounded, 'color': Colors.orange},
      {'name': 'Đồng hồ', 'icon': Icons.watch_rounded, 'color': Colors.teal},
      {'name': 'Camera', 'icon': Icons.camera_alt_rounded, 'color': Colors.red},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.tabHome),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: context.l10n.tabNotifications,
            onPressed: () {
              // Chuyển sang tab Thông báo (tab index 3)
              AutoTabsRouter.of(context).setActiveIndex(3);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Chào đón người dùng
            currentUserAsync.when(
              data: (user) {
                final name = user?.fullName ?? 'Người dùng';
                return Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: context.colorScheme.primaryContainer,
                      backgroundImage: (user?.image.isNotEmpty ?? false)
                          ? NetworkImage(user!.image)
                          : null,
                      child: (user?.image.isEmpty ?? true)
                          ? Icon(Icons.person, color: context.colorScheme.primary)
                          : null,
                    ),
                    AppSpacing.horizontalMd,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Xin chào, $name 👋',
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            user?.email ?? 'Chúc bạn một ngày làm việc hiệu quả!',
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (_, _) => const SizedBox.shrink(),
            ),

            AppSpacing.verticalLg,

            // 2. Banner chào mừng / Giới thiệu tính năng
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [context.colorScheme.primary, context.colorScheme.tertiary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: AppRadius.borderLg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.stars_rounded, color: Colors.amber, size: 28),
                      AppSpacing.horizontalSm,
                      Text(
                        'Riverpod Dashboard Pro',
                        style: context.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.verticalSm,
                  Text(
                    'Kiến trúc Clean Architecture + AutoTabsScaffold quản lý 5 màn hình mượt mà.',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withAlpha(220),
                    ),
                  ),
                  AppSpacing.verticalMd,
                  FilledButton.tonal(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: context.colorScheme.primary,
                    ),
                    onPressed: () {
                      AutoTabsRouter.of(context).setActiveIndex(2); // Về tab Giới thiệu
                    },
                    child: const Text('Xem giới thiệu chi tiết'),
                  ),
                ],
              ),
            ),

            AppSpacing.verticalLg,

            // 3. Danh mục nổi bật
            Text(
              'Danh mục nổi bật',
              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            AppSpacing.verticalSm,
            SizedBox(
              height: 90,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, _) => AppSpacing.horizontalSm,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final color = cat['color'] as Color;
                  return InkWell(
                    borderRadius: AppRadius.borderMd,
                    onTap: () {
                      AutoTabsRouter.of(context).setActiveIndex(1); // Chuyển sang Cart
                    },
                    child: Container(
                      width: 80,
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: color.withAlpha(20),
                        borderRadius: AppRadius.borderMd,
                        border: Border.all(color: color.withAlpha(50)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(cat['icon'] as IconData, color: color, size: 28),
                          AppSpacing.verticalXs,
                          Text(
                            cat['name'] as String,
                            style: context.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            AppSpacing.verticalLg,

            // 4. Quick Actions Card
            Text(
              'Phím tắt nhanh',
              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            AppSpacing.verticalSm,
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.borderMd,
                      side: BorderSide(color: context.colorScheme.outlineVariant),
                    ),
                    child: InkWell(
                      borderRadius: AppRadius.borderMd,
                      onTap: () => AutoTabsRouter.of(context).setActiveIndex(1),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.shopping_bag_outlined,
                              color: context.colorScheme.primary,
                              size: 30,
                            ),
                            AppSpacing.verticalSm,
                            Text(
                              context.l10n.tabCart,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Xem giỏ hàng', style: context.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                AppSpacing.horizontalSm,
                Expanded(
                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.borderMd,
                      side: BorderSide(color: context.colorScheme.outlineVariant),
                    ),
                    child: InkWell(
                      borderRadius: AppRadius.borderMd,
                      onTap: () => AutoTabsRouter.of(context).setActiveIndex(4),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.tune_rounded,
                              color: context.colorScheme.secondary,
                              size: 30,
                            ),
                            AppSpacing.verticalSm,
                            Text(
                              context.l10n.tabSettings,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Đổi theme & hồ sơ', style: context.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            AppSpacing.verticalLg,

            // 5. Danh sách Sản phẩm nổi bật từ API
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.featuredProducts,
                  style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: () => ref.refresh(productListProvider),
                  icon: const Icon(Icons.refresh, size: 16),
                  label: Text(context.l10n.viewAll),
                ),
              ],
            ),
            AppSpacing.verticalSm,
            // Hiển thị trạng thái Loading, Error, Data tự động bằng AsyncValue
            productsAsync.when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (err, _) => Card(
                color: context.colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: context.colorScheme.error),
                      AppSpacing.horizontalMd,
                      Expanded(
                        child: Text(
                          err.toString(),
                          style: TextStyle(color: context.colorScheme.onErrorContainer),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.refresh),
                        tooltip: 'Thử lại',
                        onPressed: () => ref.refresh(productListProvider),
                      ),
                    ],
                  ),
                ),
              ),
              data: (products) => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.68,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    onAddToCart: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${context.l10n.productAddedToCart}: ${product.title}'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            AppSpacing.verticalLg,
          ],
        ),
      ),
    );
  }
}
