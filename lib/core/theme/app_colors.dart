import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF0D6EFD);
  static const Color primaryDark = Color(0xFF6EA8FE);

  // Neutral Colors (Light)
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF212529);
  static const Color textSecondaryLight = Color(0xFF6C757D);
  static const Color borderLight = Color(0xFFDEE2E6);

  // Neutral Colors (Dark)
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color textPrimaryDark = Color(0xFFE9ECEF);
  static const Color textSecondaryDark = Color(0xFFADB5BD);
  static const Color borderDark = Color(0xFF2C2C2C);

  // Semantic Colors
  static const Color success = Color(0xFF198754);
  static const Color error = Color(0xFFDC3545);

  // Custom Feature Colors (Thêm vào đây)
  static const Color vipGoldLight = Color(0xFFFFD700);
  static const Color vipGoldDark = Color(0xFFCCA700);
  static const Color badgeSaleLight = Color(0xFFFF5722);
  static const Color badgeSaleDark = Color(0xFFE64A19);
}
