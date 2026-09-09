import 'package:flutter/material.dart';
import 'package:flutter_base_code_riverpod/core/errors/app_exception.dart';
import 'package:flutter_base_code_riverpod/core/errors/error_message_mapper.dart';
import 'package:flutter_base_code_riverpod/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErrorTypeLocalization Extension Test', () {
    Widget buildTestableWidget(WidgetBuilder builder, {Locale locale = const Locale('en')}) {
      return MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: builder),
      );
    }

    testWidgets('localizedMessage trả về đúng bản dịch tiếng Anh cho ErrorType', (tester) async {
      late BuildContext testContext;

      await tester.pumpWidget(
        buildTestableWidget((context) {
          testContext = context;
          return const Placeholder();
        }, locale: const Locale('en')),
      );

      final l10n = AppLocalizations.of(testContext)!;

      expect(ErrorType.timeout.localizedMessage(testContext), l10n.errorTimeout);
      expect(ErrorType.connectionError.localizedMessage(testContext), l10n.errorConnectionError);
      expect(ErrorType.hostNotFound.localizedMessage(testContext), l10n.errorHostNotFound);
      expect(ErrorType.badResponse.localizedMessage(testContext), l10n.errorBadResponse);
      expect(ErrorType.unknown.localizedMessage(testContext), l10n.errorUnknown);
    });

    testWidgets('localizedMessage trả về đúng bản dịch tiếng Việt cho ErrorType', (tester) async {
      late BuildContext testContext;

      await tester.pumpWidget(
        buildTestableWidget((context) {
          testContext = context;
          return const Placeholder();
        }, locale: const Locale('vi')),
      );

      final l10n = AppLocalizations.of(testContext)!;

      expect(ErrorType.timeout.localizedMessage(testContext), l10n.errorTimeout);
      expect(ErrorType.connectionError.localizedMessage(testContext), l10n.errorConnectionError);
      expect(ErrorType.hostNotFound.localizedMessage(testContext), l10n.errorHostNotFound);
      expect(ErrorType.badResponse.localizedMessage(testContext), l10n.errorBadResponse);
      expect(ErrorType.unknown.localizedMessage(testContext), l10n.errorUnknown);
    });
  });
}
