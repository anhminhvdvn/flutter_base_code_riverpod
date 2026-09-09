import 'package:flutter/material.dart';

abstract final class AppFontSize {
  static const double labelSmall = 10.0;
  static const double bodySmall = 12.0;
  static const double bodyMedium = 14.0;
  static const double bodyLarge = 16.0;
  static const double titleMedium = 16.0;
  static const double titleLarge = 18.0;
  static const double headlineMedium = 20.0;
  static const double headlineLarge = 24.0;
}

abstract final class AppTypography {
  // Định nghĩa kích thước và độ đậm nhạt chuẩn (Design System)
  static const TextTheme textTheme = TextTheme(
    // 1. Tiêu đề lớn (Headers / Titles)
    headlineLarge: TextStyle(
      fontSize: AppFontSize.headlineLarge,
      fontWeight: FontWeight.bold,
      letterSpacing: -0.5,
    ),
    headlineMedium: TextStyle(
      fontSize: AppFontSize.headlineMedium,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.3,
    ),
    titleLarge: TextStyle(fontSize: AppFontSize.titleLarge, fontWeight: FontWeight.w600),
    titleMedium: TextStyle(fontSize: AppFontSize.titleMedium, fontWeight: FontWeight.w500),

    // 2. Nội dung đọc thông thường (Body text)
    bodyLarge: TextStyle(
      fontSize: AppFontSize.bodyLarge,
      fontWeight: FontWeight.normal,
      height: 1.5, // Line-height giúp dễ đọc
    ),
    bodyMedium: TextStyle(
      fontSize: AppFontSize.bodyMedium,
      fontWeight: FontWeight.normal,
      height: 1.4,
    ),
    bodySmall: TextStyle(
      fontSize: AppFontSize.bodySmall,
      fontWeight: FontWeight.normal,
      height: 1.3,
    ),

    // 3. Nhãn, Nút bấm (Button labels / Badges / Captions)
    labelLarge: TextStyle(fontSize: AppFontSize.bodyMedium, fontWeight: FontWeight.w600),
    labelMedium: TextStyle(fontSize: AppFontSize.bodySmall, fontWeight: FontWeight.w500),
    labelSmall: TextStyle(
      fontSize: AppFontSize.labelSmall,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    ),
  );
}
