// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get errorTimeout => 'Kết nối quá thời gian chờ, vui lòng thử lại.';

  @override
  String get errorConnectionError =>
      'Không thể kết nối tới máy chủ. Vui lòng kiểm tra mạng.';

  @override
  String get errorHostNotFound =>
      'Không tìm thấy máy chủ, vui lòng kiểm tra lại địa chỉ.';

  @override
  String get errorBadResponse => 'Đã có lỗi từ máy chủ.';

  @override
  String get errorUnknown => 'Đã có lỗi không xác định xảy ra.';

  @override
  String get login => 'Đăng nhập';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get english => 'Tiếng Anh';

  @override
  String get loginTitle => 'Chào mừng trở lại';

  @override
  String get loginSubtitle => 'Vui lòng đăng nhập để tiếp tục';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'Nhập địa chỉ email';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get passwordHint => 'Nhập mật khẩu';

  @override
  String get loginButton => 'Đăng nhập';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get dontHaveAccount => 'Chưa có tài khoản?';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get errorEmailRequired => 'Vui lòng nhập email';

  @override
  String get errorEmailInvalid => 'Email không đúng định dạng';

  @override
  String get errorPasswordRequired => 'Vui lòng nhập mật khẩu';

  @override
  String get errorPasswordTooShort => 'Mật khẩu phải có ít nhất 6 ký tự';
}
