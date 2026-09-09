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
}
