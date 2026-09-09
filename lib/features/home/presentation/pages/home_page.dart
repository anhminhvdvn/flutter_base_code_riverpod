import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/localization/locale_provider.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/theme/custom_colors_extension.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/data/datasources/auth_remote_datasource.dart';
import '../../../auth/domain/repositories/auth_repository_impl.dart';

@RoutePage()
class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          children: [
            Container(
              color: colors.secondary, // Tự ra màu trắng (light) hoặc xám đen (dark)
              child: Text(
                'Xin chào',
                style: TextStyle(
                  color: colors.onSurface, // Tự ra màu đen (light) hoặc trắng (dark)
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                final dio = DioClient.create();
                final dataSource = AuthRemoteDataSource(dio);
                final repository = AuthRepositoryImpl(dataSource);
                try {
                  await repository.login('test@test.com', '123456');
                } catch (e) {
                  debugPrint('Lỗi bắt được: $e');
                }
              },
              child: Text(l10n.login),
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(appLocaleProvider.notifier).setVietnamese();
                  },
                  child: Text(l10n.vietnamese),
                ),

                // Nút bấm đổi sang tiếng Anh
                ElevatedButton(
                  onPressed: () {
                    ref.read(appLocaleProvider.notifier).setEnglish();
                  },
                  child: Text(l10n.english),
                ),
              ],
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => ref.read(appThemeProvider.notifier).setLight(),
                  child: const Text('Light Theme'),
                ),
                ElevatedButton(
                  onPressed: () => ref.read(appThemeProvider.notifier).setDark(),
                  child: const Text('Dark Theme'),
                ),
              ],
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                // Lấy màu error từ theme, tự đổi sắc thái theo light/dark mode
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: () {},
              child: const Text('Xóa tài khoản'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: customColors.vipGold),
              onPressed: () {},
              child: const Text('Nâng cấp VIP'),
            ),
          ],
        ),
      ),
    );
  }
}
