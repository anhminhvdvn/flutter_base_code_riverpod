import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/custom_colors_extension.dart';

extension ContextTheme on BuildContext {
  // 'this' đại diện cho chính BuildContext đang gọi extension
  TextTheme get textTheme => Theme.of(this).textTheme;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  AppCustomColors get customColors => Theme.of(this).extension<AppCustomColors>()!;

  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
