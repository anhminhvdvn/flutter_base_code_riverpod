import 'package:flutter_base_code_riverpod/core/storage/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Tạo Mock class giả lập SharedPreferences của hệ thống
class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late MockSharedPreferences mockPrefs;
  late StorageService storageService;

  // Chạy trước mỗi ca test: tạo mới instance sạch
  setUp(() {
    mockPrefs = MockSharedPreferences();
    storageService = StorageService(mockPrefs);
  });

  group('StorageService Test', () {
    const testKey = 'test_key';
    const testValue = 'hello_world';

    test('getString trả về đúng giá trị khi SharedPreferences có dữ liệu', () {
      // Arrange (Giả lập hành vi)
      when(() => mockPrefs.getString(testKey)).thenReturn(testValue);

      // Act (Thực thi)
      final result = storageService.getString(testKey);

      // Assert (Kiểm tra kết quả)
      expect(result, testValue);
      verify(() => mockPrefs.getString(testKey)).called(1);
    });

    test('setString gọi SharedPreferences.setString và trả về true', () async {
      // Arrange
      when(() => mockPrefs.setString(testKey, testValue)).thenAnswer((_) async => true);

      // Act
      final result = await storageService.setString(testKey, testValue);

      // Assert
      expect(result, isTrue);
      verify(() => mockPrefs.setString(testKey, testValue)).called(1);
    });

    test('remove gọi SharedPreferences.remove thành công', () async {
      // Arrange
      when(() => mockPrefs.remove(testKey)).thenAnswer((_) async => true);

      // Act
      final result = await storageService.remove(testKey);

      // Assert
      expect(result, isTrue);
      verify(() => mockPrefs.remove(testKey)).called(1);
    });
  });
}
