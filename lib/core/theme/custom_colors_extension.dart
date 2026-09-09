import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppCustomColors extends ThemeExtension<AppCustomColors> {
  final Color vipGold;
  final Color badgeSale;

  const AppCustomColors({required this.vipGold, required this.badgeSale});

  // Cấu hình riêng cho Light Theme
  static const light = AppCustomColors(
    vipGold: AppColors.vipGoldLight,
    badgeSale: AppColors.badgeSaleLight,
  );

  // Cấu hình riêng cho Dark Theme
  static const dark = AppCustomColors(
    vipGold: AppColors.vipGoldDark,
    badgeSale: AppColors.badgeSaleDark,
  );

  @override
  ThemeExtension<AppCustomColors> copyWith({Color? vipGold, Color? badgeSale}) {
    return AppCustomColors(
      vipGold: vipGold ?? this.vipGold,
      badgeSale: badgeSale ?? this.badgeSale,
    );
  }

  @override
  ThemeExtension<AppCustomColors> lerp(covariant ThemeExtension<AppCustomColors>? other, double t) {
    if (other is! AppCustomColors) return this;
    return AppCustomColors(
      vipGold: Color.lerp(vipGold, other.vipGold, t)!,
      badgeSale: Color.lerp(badgeSale, other.badgeSale, t)!,
    );
  }
}
