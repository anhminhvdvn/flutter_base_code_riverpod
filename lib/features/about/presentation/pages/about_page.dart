import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../l10n/app_localizations.dart';

@RoutePage()
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final techStack = [
      {
        'name': 'Flutter & Dart',
        'desc': 'Cross-platform framework',
        'icon': Icons.flutter_dash_rounded,
      },
      {
        'name': 'Riverpod 3',
        'desc': 'Reactive state management with Code Generator',
        'icon': Icons.bolt_rounded,
      },
      {
        'name': 'Clean Architecture',
        'desc': 'Decoupled Domain, Data, Presentation layers',
        'icon': Icons.account_tree_outlined,
      },
      {
        'name': 'AutoRoute 9',
        'desc': 'Declarative navigation & Route guards',
        'icon': Icons.alt_route_rounded,
      },
      {
        'name': 'Dio & Interceptors',
        'desc': 'Network client with custom pretty logging',
        'icon': Icons.cloud_sync_outlined,
      },
      {
        'name': 'Freezed & JSON Serializer',
        'desc': 'Immutable data models & type safety',
        'icon': Icons.data_object_rounded,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          children: [
            // App Banner & Version
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: context.colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.flutter_dash_rounded,
                      size: 64,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  AppSpacing.verticalMd,
                  Text(
                    'Flutter Riverpod Base',
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  AppSpacing.verticalXs,
                  Chip(
                    label: Text('${l10n.appVersion} 1.0.0'),
                    avatar: const Icon(Icons.verified_outlined, size: 16),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
            AppSpacing.verticalLg,

            // Tech Stack Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.techStack,
                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            AppSpacing.verticalSm,
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.borderLg,
                side: BorderSide(color: context.colorScheme.outlineVariant),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: techStack.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final tech = techStack[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: context.colorScheme.secondaryContainer,
                      child: Icon(
                        tech['icon'] as IconData,
                        color: context.colorScheme.onSecondaryContainer,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      tech['name'] as String,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(tech['desc'] as String),
                  );
                },
              ),
            ),
            AppSpacing.verticalLg,

            // License & Info
            Card(
              elevation: 0,
              color: context.colorScheme.surfaceContainerHighest,
              shape: RoundedRectangleBorder(borderRadius: AppRadius.borderMd),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: context.colorScheme.primary),
                    AppSpacing.horizontalMd,
                    Expanded(
                      child: Text(
                        'Dự án được xây dựng tuân thủ quy chuẩn Clean Architecture, sẵn sàng mở rộng cho các hệ thống quy mô lớn.',
                        style: context.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
