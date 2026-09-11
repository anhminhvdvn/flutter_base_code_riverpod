# Project AI Agent Rules - Flutter Base Code Riverpod

You are an expert Flutter & Dart engineer working on this repository. You MUST strictly follow the architecture and development guidelines outlined below and in `DEVELOPMENT_GUIDELINES.md`.

---

## 1. CRITICAL RULES (BẮT BUỘC TUÂN THỦ 100%)

1. **NO HARDCODED UI TEXT (Tuyệt đối không hardcode text giao diện)**:
   - All user-facing strings MUST be defined in both `lib/l10n/app_vi.arb` and `lib/l10n/app_en.arb`.
   - Never write raw text like `'Đăng nhập'`, `'Thành công'`, `'Error'` in widgets.
   - Always run `flutter gen-l10n` after modifying `.arb` files.

2. **CLEAN ARCHITECTURE CONSTRAINTS (Tuân thủ 3 tầng Clean Architecture)**:
   - **Domain layer** (`entities/`, `repositories/`, `usecases/`): Pure Dart only. NEVER import Flutter UI, Dio, or third-party storage packages into Domain.
   - **Data layer** (`models/`, `datasources/`, `repositories/`):
     - In **Freezed 4**, models MUST be declared as `abstract class ModelName with _$ModelName` (never omit `abstract`).
     - Raw network exceptions (`DioException`, socket errors) MUST be caught and wrapped into `AppException` using `ErrorInterceptor().mapDioError(e)`.
     - API Endpoints MUST NOT be hardcoded strings inside DataSources -> Always define and use constants from `ApiEndpoints` (`lib/core/constants/api_endpoints.dart`).
   - **Presentation layer** (`controllers/`, `providers/`, `pages/`):
     - Use `riverpod_generator` with `@riverpod`.
     - Always use `ref.watch` inside `build()` of notifiers, never `ref.read`.
     - Screens must be annotated with `@RoutePage()`.

3. **UI / DESIGN TOKENS**:
   - Do NOT hardcode colors (e.g. `Colors.blue` or `Color(0xFF...)`) -> Use `context.colorScheme.*`.
   - Do NOT hardcode spacing or padding numbers -> Use `AppSpacing.*` and `AppRadius.*`.
   - Support both Light and Dark mode seamlessly.

4. **AFTER EDITING DART / L10N FILES**:
   - If `.arb` files changed: run `flutter gen-l10n` (or `fvm flutter gen-l10n`).
   - If annotated classes changed (`@riverpod`, `@freezed`, `@RoutePage`): run `dart run build_runner build` (or `fvm dart run build_runner build`).
   - Run `dart analyze` (or `fvm dart analyze`) to ensure 0 errors and 0 warnings.

5. **CLI & TERMINAL COMMANDS (Sử dụng FVM khi cần)**:
   - When running system/terminal commands (`flutter`, `dart`), prepend `fvm` if needed or configured (e.g., `fvm flutter pub get`, `fvm flutter gen-l10n`, `fvm dart run build_runner build`, `fvm flutter test`, `fvm flutter run`).
   - If `fvm` is not installed or the user runs globally, fallback cleanly to standard `flutter`/`dart`.

---

## 2. REFERENCE DOCUMENTATION

- Detailed step-by-step onboarding guide, business flows, and file responsibility cheat sheet: Read `DEVELOPMENT_GUIDELINES.md`.
