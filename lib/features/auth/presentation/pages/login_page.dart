import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base_code_riverpod/routes/app_router.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_message_mapper.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../core/utils/validators.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/login_controller.dart';

@RoutePage()
class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController(text: AppConfig.isDev ? 'emilys' : '');
    final passwordController = useTextEditingController(text: AppConfig.isDev ? 'emilyspass' : '');
    final isPasswordVisible = useState(false);
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final l10n = AppLocalizations.of(context)!;

    // 1. Lắng nghe Side-effects (SnackBar báo lỗi & Navigation khi thành công)
    ref.listen<AsyncValue<void>>(loginControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (error, _) {
          final String message;
          if (error is AppException) {
            if (error.type == ErrorType.badResponse &&
                error.rawMessage != null &&
                error.rawMessage!.isNotEmpty) {
              message = error.rawMessage!;
            } else {
              message = error.type.localizedMessage(context);
            }
          } else {
            message = error.toString().replaceAll('Exception: ', '');
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: context.colorScheme.error),
          );
        },
        data: (_) {
          if (previous is AsyncLoading) {
            // Xoá toàn bộ stack Auth và chuyển thẳng sang Dashboard
            context.router.replaceAll([const DashboardRoute()]);
          }
        },
      );
    });

    // 2. Lấy trạng thái loading từ Controller
    final loginState = ref.watch(loginControllerProvider);
    final isLoading = loginState.isLoading;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppSpacing.screenPadding,
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Tiêu đề
                  Text(
                    l10n.loginTitle,
                    style: context.textTheme.headlineLarge?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.verticalXs,
                  Text(
                    l10n.loginSubtitle,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.verticalXl,

                  // 2. Form Email / Username
                  Text(l10n.usernameOrEmailLabel, style: context.textTheme.labelLarge),
                  AppSpacing.verticalXs,
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.text,
                    enabled: !isLoading,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) => AppValidators.validateUsernameOrEmail(value, l10n),
                    decoration: InputDecoration(
                      hintText: '${l10n.usernameOrEmailHint} (vd: emilys)',
                      prefixIcon: const Icon(Icons.person_outline),
                      border: OutlineInputBorder(borderRadius: AppRadius.borderMd),
                    ),
                  ),
                  AppSpacing.verticalMd,

                  // 3. Form Mật khẩu
                  Text(l10n.passwordLabel, style: context.textTheme.labelLarge),
                  AppSpacing.verticalXs,
                  TextFormField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible.value,
                    enabled: !isLoading,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) => AppValidators.validatePassword(value, l10n),
                    decoration: InputDecoration(
                      hintText: l10n.passwordHint,
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordVisible.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          isPasswordVisible.value = !isPasswordVisible.value;
                        },
                      ),
                      border: OutlineInputBorder(borderRadius: AppRadius.borderMd),
                    ),
                  ),
                  AppSpacing.verticalSm,

                  // 4. Quên mật khẩu
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: isLoading ? null : () {},
                      child: Text(
                        l10n.forgotPassword,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  AppSpacing.verticalMd,

                  // 5. Nút Đăng nhập (Hiện spinner khi đang xử lý API)
                  FilledButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            if (formKey.currentState?.validate() ?? false) {
                              ref
                                  .read(loginControllerProvider.notifier)
                                  .login(
                                    email: emailController.text.trim(),
                                    password: passwordController.text,
                                  );
                            }
                          },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      shape: RoundedRectangleBorder(borderRadius: AppRadius.borderMd),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: context.colorScheme.onPrimary,
                            ),
                          )
                        : Text(
                            l10n.loginButton,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.onPrimary,
                            ),
                          ),
                  ),
                  AppSpacing.verticalLg,

                  // 6. Chuyển sang Đăng ký
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l10n.dontHaveAccount, style: context.textTheme.bodyMedium),
                      TextButton(
                        onPressed: isLoading ? null : () {},
                        child: Text(
                          l10n.signUp,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
