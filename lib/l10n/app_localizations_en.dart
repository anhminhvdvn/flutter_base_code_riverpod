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
}
