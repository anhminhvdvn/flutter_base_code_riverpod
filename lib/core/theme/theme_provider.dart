import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../storage/storage_service.dart';

class ThemeNotifier extends Notifier<ThemeMode> {
  static const _themeKey = 'app_theme_mode';

  StorageService get _storage => ref.read(storageServiceProvider);

  @override
  ThemeMode build() {
    // 1. Đọc theme đã lưu từ storage khi khởi động
    final savedTheme = _storage.getString(_themeKey);

    switch (savedTheme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system; // Mặc định theo hệ thống
    }
  }

  // Đổi sang chế độ Sáng
  Future<void> setLight() async {
    state = ThemeMode.light;
    await _storage.setString(_themeKey, 'light');
  }

  // Đổi sang chế độ Tối
  Future<void> setDark() async {
    state = ThemeMode.dark;
    await _storage.setString(_themeKey, 'dark');
  }

  // Đổi sang chế độ Theo hệ thống
  Future<void> setSystem() async {
    state = ThemeMode.system;
    await _storage.setString(_themeKey, 'system');
  }
}

final appThemeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(ThemeNotifier.new);
