import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import 'app_exception.dart';

extension ErrorTypeLocalization on ErrorType {
  String localizedMessage(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    switch (this) {
      case ErrorType.timeout:
        return l10n.errorTimeout;
      case ErrorType.connectionError:
        return l10n.errorConnectionError;
      case ErrorType.hostNotFound:
        return l10n.errorHostNotFound;
      case ErrorType.badResponse:
        return l10n.errorBadResponse;
      case ErrorType.unknown:
        return l10n.errorUnknown;
    }
  }
}
