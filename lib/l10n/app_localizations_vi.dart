// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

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
  String get usernameOrEmailLabel => 'Email hoặc Tên đăng nhập';

  @override
  String get usernameOrEmailHint => 'Nhập email hoặc tên đăng nhập';

  @override
  String get errorUsernameOrEmailRequired =>
      'Vui lòng nhập email hoặc tên đăng nhập';

  @override
  String get errorUsernameTooShort => 'Tên đăng nhập phải có ít nhất 3 ký tự';

  @override
  String get errorEmailRequired => 'Vui lòng nhập email';

  @override
  String get errorEmailInvalid => 'Email không đúng định dạng';

  @override
  String get errorPasswordRequired => 'Vui lòng nhập mật khẩu';

  @override
  String get errorPasswordTooShort => 'Mật khẩu phải có ít nhất 6 ký tự';

  @override
  String get errorHostNotFound =>
      'Không thể kết nối đến máy chủ. Vui lòng kiểm tra lại mạng hoặc địa chỉ API.';

  @override
  String get errorTimeout => 'Hết thời gian chờ kết nối. Vui lòng thử lại.';

  @override
  String get errorConnectionError =>
      'Không thể kết nối tới máy chủ. Vui lòng kiểm tra mạng.';

  @override
  String get errorUnauthorized => 'Email hoặc mật khẩu không chính xác.';

  @override
  String get errorInternalServer => 'Hệ thống gặp sự cố. Vui lòng thử lại sau.';

  @override
  String get errorNoInternet =>
      'Không có kết nối mạng. Vui lòng bật Wi-Fi hoặc dữ liệu di động.';

  @override
  String get errorBadResponse => 'Đã có lỗi từ máy chủ.';

  @override
  String get errorGeneric => 'Đã có lỗi xảy ra. Vui lòng thử lại.';

  @override
  String get errorUnknown => 'Đã có lỗi không xác định xảy ra.';

  @override
  String get tabHome => 'Trang chủ';

  @override
  String get tabCart => 'Giỏ hàng';

  @override
  String get tabAbout => 'Giới thiệu';

  @override
  String get tabNotifications => 'Thông báo';

  @override
  String get tabSettings => 'Cài đặt';

  @override
  String get cartTitle => 'Giỏ hàng của bạn';

  @override
  String get checkout => 'Thanh toán';

  @override
  String get total => 'Tổng cộng';

  @override
  String get emptyCart => 'Giỏ hàng đang trống';

  @override
  String get aboutTitle => 'Giới thiệu ứng dụng';

  @override
  String get appVersion => 'Phiên bản';

  @override
  String get techStack => 'Công nghệ sử dụng';

  @override
  String get notificationsTitle => 'Thông báo';

  @override
  String get markAllAsRead => 'Đánh dấu tất cả đã đọc';

  @override
  String get settingsTitle => 'Cài đặt & Hồ sơ';

  @override
  String get themeSettings => 'Giao diện';

  @override
  String get languageSettings => 'Ngôn ngữ';

  @override
  String get logout => 'Đăng xuất';

  @override
  String get logoutConfirm => 'Bạn có chắc chắn muốn đăng xuất không?';

  @override
  String get featuredProducts => 'Sản phẩm nổi bật';

  @override
  String get viewAll => 'Xem tất cả';

  @override
  String get productAddedToCart => 'Đã thêm vào giỏ hàng';
}
