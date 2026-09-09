import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../storage/storage_service.dart';

class LocaleNotifier extends Notifier<Locale?> {
  static const _languageKey = 'app_language_code';

  StorageService get _storage => ref.read(storageServiceProvider);

  @override
  Locale? build() {
    // 1. Khi app khởi động, đọc ngôn ngữ đã lưu từ storage (đồng bộ)
    final savedLanguageCode = _storage.getString(_languageKey);

    if (savedLanguageCode != null && savedLanguageCode.isNotEmpty) {
      return Locale(savedLanguageCode);
    }

    // Nếu chưa từng lưu gì -> mặc định theo máy
    return null;
  }

  // Đổi sang tiếng Việt và lưu lại
  Future<void> setVietnamese() async {
    state = const Locale('vi');
    await _storage.setString(_languageKey, 'vi');
  }

  // Đổi sang tiếng Anh và lưu lại
  Future<void> setEnglish() async {
    state = const Locale('en');
    await _storage.setString(_languageKey, 'en');
  }

  // Quay lại dùng theo ngôn ngữ máy và xóa key đã lưu
  Future<void> setSystemLocale() async {
    state = null;
    await _storage.remove(_languageKey);
  }
}

final appLocaleProvider = NotifierProvider<LocaleNotifier, Locale?>(LocaleNotifier.new);
