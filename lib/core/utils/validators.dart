import '../../l10n/app_localizations.dart';

abstract final class AppValidators {
  // Regex chuẩn quốc tế kiểm tra định dạng email
  static final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$',
  );

  /// Validate Email
  static String? validateEmail(String? value, AppLocalizations l10n) {
    final trimmedValue = value?.trim() ?? '';

    if (trimmedValue.isEmpty) {
      return l10n.errorEmailRequired;
    }

    if (!_emailRegExp.hasMatch(trimmedValue)) {
      return l10n.errorEmailInvalid;
    }

    return null; // Không có lỗi
  }

  /// Validate Tên đăng nhập hoặc Email
  static String? validateUsernameOrEmail(String? value, AppLocalizations l10n) {
    final trimmedValue = value?.trim() ?? '';

    if (trimmedValue.isEmpty) {
      return l10n.errorUsernameOrEmailRequired;
    }

    if (trimmedValue.length < 3) {
      return l10n.errorUsernameTooShort;
    }

    return null;
  }

  /// Validate Mật khẩu
  static String? validatePassword(String? value, AppLocalizations l10n) {
    final text = value ?? '';

    if (text.isEmpty) {
      return l10n.errorPasswordRequired;
    }

    if (text.length < 6) {
      return l10n.errorPasswordTooShort;
    }

    return null; // Không có lỗi
  }
}
