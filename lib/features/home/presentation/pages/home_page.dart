import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/localization/locale_provider.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/utils/theme_extension.dart';

@RoutePage()
class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          children: [
            Container(
              color: context.colorScheme.secondary, // Tự ra màu trắng (light) hoặc xám đen (dark)
              child: Text(
                'Xin chào',
                style: context.textTheme.headlineMedium?.copyWith(
                  color: context.colorScheme.primary,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                // final dio = DioClient.create();
                // final dataSource = AuthRemoteDataSource(dio);
                // final repository = AuthRepositoryImpl(dataSource);
                // try {
                //   await repository.login('test@test.com', '123456');
                // } catch (e) {
                //   debugPrint('Lỗi bắt được: $e');
                // }
              },
              child: Text(context.l10n.login),
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(appLocaleProvider.notifier).setVietnamese();
                  },
                  child: Text(context.l10n.vietnamese),
                ),

                // Nút bấm đổi sang tiếng Anh
                ElevatedButton(
                  onPressed: () {
                    ref.read(appLocaleProvider.notifier).setEnglish();
                  },
                  child: Text(context.l10n.english),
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
                backgroundColor: context.colorScheme.error,
                foregroundColor: context.colorScheme.onError,
              ),
              onPressed: () {},
              child: const Text('Xóa tài khoản'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: context.customColors.vipGold),
              onPressed: () {},
              child: const Text('Nâng cấp VIP'),
            ),
          ],
        ),
      ),
    );
  }
}
