import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../routes/app_router.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/presentation/providers/auth_providers.dart';

@RoutePage()
class SplashPage extends HookConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      Future.microtask(() async {
        UserEntity? user;
        try {
          user = await ref.read(currentUserProvider.future);
        } catch (_) {
          user = null;
        }

        // Tối thiểu 1.2s để hiển thị logo mượt mà
        await Future.delayed(const Duration(milliseconds: 1200));

        if (context.mounted) {
          if (user != null) {
            // Token hợp lệ & tải được thông tin user -> Vào Dashboard
            await context.router.replaceAll([const DashboardRoute()]);
          } else {
            // Chưa đăng nhập hoặc token hết hạn -> Sang màn Login
            await context.router.replaceAll([const LoginRoute()]);
          }
        }
      });
      return null;
    }, const []);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.flutter_dash_rounded, size: 72, color: context.colorScheme.primary),
            ),
            AppSpacing.verticalLg,
            Text(
              'Base Flutter Riverpod',
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.colorScheme.primary,
              ),
            ),
            AppSpacing.verticalSm,
            Text(
              'Clean Architecture Template',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            AppSpacing.verticalXl,
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: context.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
