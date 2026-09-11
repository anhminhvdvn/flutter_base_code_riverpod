import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/locale_provider.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../routes/app_router.dart';
import '../../../auth/presentation/providers/auth_providers.dart';

@RoutePage()
class SettingPage extends HookConsumerWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentUserAsync = ref.watch(currentUserProvider);
    final currentTheme = ref.watch(appThemeProvider);
    final currentLocale = ref.watch(appLocaleProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // 1. Hồ sơ người dùng
          currentUserAsync.when(
            data: (user) {
              if (user == null) {
                return const SizedBox.shrink();
              }
              return Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.borderLg,
                  side: BorderSide(color: context.colorScheme.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: context.colorScheme.primaryContainer,
                        backgroundImage: user.image.isNotEmpty ? NetworkImage(user.image) : null,
                        child: user.image.isEmpty
                            ? Icon(Icons.person, size: 32, color: context.colorScheme.primary)
                            : null,
                      ),
                      AppSpacing.horizontalMd,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.fullName,
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            AppSpacing.verticalXs,
                            Text(
                              user.email,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (user.role != null) ...[
                              AppSpacing.verticalXs,
                              Chip(
                                label: Text(user.role!.toUpperCase()),
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => const SizedBox.shrink(),
          ),

          AppSpacing.verticalLg,

          // 2. Giao diện (Theme)
          Text(
            l10n.themeSettings,
            style: context.textTheme.titleSmall?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          AppSpacing.verticalSm,
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.borderMd,
              side: BorderSide(color: context.colorScheme.outlineVariant),
            ),
            child: RadioGroup<ThemeMode>(
              groupValue: currentTheme,
              onChanged: (mode) {
                if (mode == ThemeMode.light) {
                  ref.read(appThemeProvider.notifier).setLight();
                } else if (mode == ThemeMode.dark) {
                  ref.read(appThemeProvider.notifier).setDark();
                } else if (mode != null) {
                  ref.read(appThemeProvider.notifier).setSystem();
                }
              },
              child: const Column(
                children: [
                  RadioListTile<ThemeMode>(
                    title: Text('Theo hệ thống (System)'),
                    value: ThemeMode.system,
                  ),
                  Divider(height: 1),
                  RadioListTile<ThemeMode>(
                    title: Text('Chế độ sáng (Light)'),
                    value: ThemeMode.light,
                  ),
                  Divider(height: 1),
                  RadioListTile<ThemeMode>(title: Text('Chế độ tối (Dark)'), value: ThemeMode.dark),
                ],
              ),
            ),
          ),

          AppSpacing.verticalLg,

          // 3. Ngôn ngữ (Language)
          Text(
            l10n.languageSettings,
            style: context.textTheme.titleSmall?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          AppSpacing.verticalSm,
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.borderMd,
              side: BorderSide(color: context.colorScheme.outlineVariant),
            ),
            child: RadioGroup<String>(
              groupValue: currentLocale?.languageCode ?? 'vi',
              onChanged: (lang) {
                if (lang == 'vi') {
                  ref.read(appLocaleProvider.notifier).setVietnamese();
                } else if (lang == 'en') {
                  ref.read(appLocaleProvider.notifier).setEnglish();
                }
              },
              child: Column(
                children: [
                  RadioListTile<String>(
                    title: Text(l10n.vietnamese),
                    subtitle: const Text('Tiếng Việt (vi)'),
                    value: 'vi',
                  ),
                  const Divider(height: 1),
                  RadioListTile<String>(
                    title: Text(l10n.english),
                    subtitle: const Text('English (en)'),
                    value: 'en',
                  ),
                ],
              ),
            ),
          ),

          AppSpacing.verticalXl,

          // 4. Nút Đăng xuất
          FilledButton.tonalIcon(
            icon: const Icon(Icons.logout_rounded),
            label: Text(l10n.logout),
            style: FilledButton.styleFrom(
              foregroundColor: context.colorScheme.error,
              backgroundColor: context.colorScheme.errorContainer.withAlpha(120),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.borderMd),
            ),
            onPressed: () {
              showDialog<void>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: Text(l10n.logout),
                  content: Text(l10n.logoutConfirm),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      child: const Text('Hủy'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: context.colorScheme.error),
                      onPressed: () async {
                        Navigator.of(dialogContext).pop();
                        await ref.read(logoutUseCaseProvider).call();
                        ref.invalidate(currentUserProvider);
                        if (context.mounted) {
                          await context.router.replaceAll([const LoginRoute()]);
                        }
                      },
                      child: Text(l10n.logout),
                    ),
                  ],
                ),
              );
            },
          ),
          AppSpacing.verticalXl,
        ],
      ),
    );
  }
}
