# Flutter Base Code Riverpod

Template dự án Flutter tiêu chuẩn production áp dụng:

- **Clean Architecture** (Domain - Data - Presentation)
- **State Management**: Riverpod 3 (với `riverpod_generator`)
- **Navigation**: AutoRoute 9 (Declarative Routing, Nested Tabs, Route Guards)
- **Networking**: Dio Client + PrettyLogInterceptor + TokenStorage (Secure Storage)
- **Serialization**: Freezed 4 + JsonSerializable
- **Localization**: l10n với Flutter Intl (.arb)
- **Theming**: Light & Dark Theme động (Material 3)

---

## 📖 Hướng dẫn Phát triển Toàn diện

Tất cả các quy định về giao diện, l10n, API, Env và quy trình Onboarding từng bước dành cho thành viên mới đều được mô tả chi tiết tại:

👉 **[Xem tài liệu DEVELOPMENT_GUIDELINES.md](./DEVELOPMENT_GUIDELINES.md)**

---

## 🚀 Các lệnh cơ bản

```bash
# Cài đặt thư viện
flutter pub get

# Sinh mã l10n đa ngôn ngữ
flutter gen-l10n

# Sinh mã tự động (Freezed, Riverpod, AutoRoute)
dart run build_runner build

# Kiểm tra lint & phân tích tĩnh
dart analyze

# Chạy kiểm thử
flutter test
```
