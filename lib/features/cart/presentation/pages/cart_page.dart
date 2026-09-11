import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../l10n/app_localizations.dart';

class CartItem {
  final String id;
  final String title;
  final double price;
  final int quantity;
  final IconData icon;

  const CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.icon,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      title: title,
      price: price,
      quantity: quantity ?? this.quantity,
      icon: icon,
    );
  }
}

@RoutePage()
class CartPage extends HookConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final items = useState<List<CartItem>>([
      const CartItem(
        id: '1',
        title: 'MacBook Pro 16" M3 Max',
        price: 3499.0,
        quantity: 1,
        icon: Icons.laptop_mac_rounded,
      ),
      const CartItem(
        id: '2',
        title: 'Sony WH-1000XM5 Wireless',
        price: 399.0,
        quantity: 2,
        icon: Icons.headphones_rounded,
      ),
      const CartItem(
        id: '3',
        title: 'Logitech MX Master 3S',
        price: 99.0,
        quantity: 1,
        icon: Icons.mouse_rounded,
      ),
    ]);

    final subtotal = items.value.fold<double>(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
    const shipping = 15.0;
    final total = items.value.isEmpty ? 0.0 : subtotal + shipping;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cartTitle),
        actions: [
          if (items.value.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Xóa tất cả',
              onPressed: () {
                items.value = [];
              },
            ),
        ],
      ),
      body: items.value.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: context.colorScheme.outline),
                  AppSpacing.verticalMd,
                  Text(
                    l10n.emptyCart,
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: AppSpacing.screenPadding,
                    itemCount: items.value.length,
                    separatorBuilder: (_, _) => AppSpacing.verticalSm,
                    itemBuilder: (context, index) {
                      final item = items.value[index];
                      return Card(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.borderMd,
                          side: BorderSide(color: context.colorScheme.outlineVariant),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Row(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: context.colorScheme.primaryContainer.withAlpha(80),
                                  borderRadius: AppRadius.borderSm,
                                ),
                                child: Icon(
                                  item.icon,
                                  color: context.colorScheme.primary,
                                  size: 30,
                                ),
                              ),
                              AppSpacing.horizontalMd,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      style: context.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    AppSpacing.verticalXs,
                                    Text(
                                      '\$${item.price.toStringAsFixed(2)}',
                                      style: context.textTheme.bodyMedium?.copyWith(
                                        color: context.colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline, size: 20),
                                    onPressed: () {
                                      if (item.quantity > 1) {
                                        items.value = [
                                          for (final i in items.value)
                                            if (i.id == item.id)
                                              i.copyWith(quantity: i.quantity - 1)
                                            else
                                              i,
                                        ];
                                      } else {
                                        items.value = items.value
                                            .where((i) => i.id != item.id)
                                            .toList();
                                      }
                                    },
                                  ),
                                  Text(
                                    '${item.quantity}',
                                    style: context.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline, size: 20),
                                    onPressed: () {
                                      items.value = [
                                        for (final i in items.value)
                                          if (i.id == item.id)
                                            i.copyWith(quantity: i.quantity + 1)
                                          else
                                            i,
                                      ];
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(15),
                        blurRadius: 10,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(l10n.total, style: context.textTheme.titleMedium),
                            Text(
                              '\$${total.toStringAsFixed(2)}',
                              style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: context.colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.verticalMd,
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            icon: const Icon(Icons.payment_rounded),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Chức năng thanh toán đang phát triển!'),
                                ),
                              );
                            },
                            label: Text(l10n.checkout),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                              shape: RoundedRectangleBorder(borderRadius: AppRadius.borderMd),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
