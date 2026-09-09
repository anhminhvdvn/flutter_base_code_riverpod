import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base_code_riverpod/routes/app_router.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/theme_extension.dart';
import '../../../../core/utils/validators.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/user_entity.dart';
import '../controllers/login_controller.dart';

@RoutePage()
class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState(false);
    final formKey = useMemoized(() => GlobalKey<FormState>());

    final l10n = AppLocalizations.of(context)!;

    // 1. Lắng nghe Side-effects (SnackBar báo lỗi & Navigation khi thành công)
    ref.listen<AsyncValue<UserEntity?>>(loginControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (error, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString().replaceAll('Exception: ', '')),
              backgroundColor: context.colorScheme.error,
            ),
          );
        },
        data: (user) {
          if (previous is AsyncLoading && user != null) {
            // Xoá toàn bộ stack Auth và chuyển thẳng sang Home
            context.router.replaceAll([const HomeRoute()]);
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

                  // 2. Form Email
                  Text(l10n.emailLabel, style: context.textTheme.labelLarge),
                  AppSpacing.verticalXs,
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    enabled: !isLoading,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) => AppValidators.validateEmail(value, l10n),
                    decoration: InputDecoration(
                      hintText: l10n.emailHint,
                      prefixIcon: const Icon(Icons.email_outlined),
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
