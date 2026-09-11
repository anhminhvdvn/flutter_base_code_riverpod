import 'package:flutter_base_code_riverpod/core/storage/storage_service.dart';
import 'package:flutter_base_code_riverpod/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  testWidgets('App khoi dong khong loi', (WidgetTester tester) async {
    final mockPrefs = MockSharedPreferences();

    // Giả lập đọc key ban đầu trả về null (dùng theme/locale mặc định)
    when(() => mockPrefs.getString(any())).thenReturn(null);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(mockPrefs)],
        child: const MyApp(),
      ),
    );

    // Chờ router và các widget render ổn định frame đầu
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(MyApp), findsOneWidget);
  });
}
