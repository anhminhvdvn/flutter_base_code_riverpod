// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get vietnamese => 'Vietnamese';

  @override
  String get english => 'English';

  @override
  String get loginTitle => 'Welcome Back';

  @override
  String get loginSubtitle => 'Please sign in to continue';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'Enter your email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get loginButton => 'Log In';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign up';

  @override
  String get usernameOrEmailLabel => 'Email or Username';

  @override
  String get usernameOrEmailHint => 'Enter your email or username';

  @override
  String get errorUsernameOrEmailRequired =>
      'Please enter your email or username';

  @override
  String get errorUsernameTooShort => 'Username must be at least 3 characters';

  @override
  String get errorEmailRequired => 'Please enter your email';

  @override
  String get errorEmailInvalid => 'Invalid email format';

  @override
  String get errorPasswordRequired => 'Please enter your password';

  @override
  String get errorPasswordTooShort => 'Password must be at least 6 characters';

  @override
  String get errorHostNotFound =>
      'Cannot connect to server. Please check network or API address.';

  @override
  String get errorTimeout => 'Connection timed out. Please try again.';

  @override
  String get errorConnectionError =>
      'Cannot connect to server. Please check your network.';

  @override
  String get errorUnauthorized => 'Incorrect email or password.';

  @override
  String get errorInternalServer => 'Server error. Please try again later.';

  @override
  String get errorNoInternet =>
      'No internet connection. Please enable Wi-Fi or cellular data.';

  @override
  String get errorBadResponse => 'Server returned an error.';

  @override
  String get errorGeneric => 'An error occurred. Please try again.';

  @override
  String get errorUnknown => 'An unknown error occurred.';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCart => 'Cart';

  @override
  String get tabAbout => 'About';

  @override
  String get tabNotifications => 'Notifications';

  @override
  String get tabSettings => 'Settings';

  @override
  String get cartTitle => 'Your Cart';

  @override
  String get checkout => 'Checkout';

  @override
  String get total => 'Total';

  @override
  String get emptyCart => 'Your cart is empty';

  @override
  String get aboutTitle => 'About Application';

  @override
  String get appVersion => 'Version';

  @override
  String get techStack => 'Tech Stack';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get settingsTitle => 'Settings & Profile';

  @override
  String get themeSettings => 'Theme';

  @override
  String get languageSettings => 'Language';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirm => 'Are you sure you want to log out?';

  @override
  String get featuredProducts => 'Featured Products';

  @override
  String get viewAll => 'View all';

  @override
  String get productAddedToCart => 'Added to cart';
}
