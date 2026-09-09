// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get errorTimeout => 'Connection timed out. Please try again.';

  @override
  String get errorConnectionError =>
      'Unable to connect to the server. Please check your network.';

  @override
  String get errorHostNotFound => 'Server not found. Please check the address.';

  @override
  String get errorBadResponse => 'Server error occurred.';

  @override
  String get errorUnknown => 'An unknown error occurred.';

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
  String get loginButton => 'Sign In';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign Up';

  @override
  String get errorEmailRequired => 'Email cannot be empty';

  @override
  String get errorEmailInvalid => 'Please enter a valid email address';

  @override
  String get errorPasswordRequired => 'Password cannot be empty';

  @override
  String get errorPasswordTooShort => 'Password must be at least 6 characters';
}
