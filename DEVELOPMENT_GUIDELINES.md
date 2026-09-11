# HƯỚNG DẪN PHÁT TRIỂN DỰ ÁN (DEVELOPMENT GUIDELINES)

> **Dự án**: Flutter Base Code Riverpod  
> **Kiến trúc**: Clean Architecture (Domain - Data - Presentation)  
> **Quản lý trạng thái**: Riverpod 3 (với `riverpod_generator`)  
> **Điều hướng**: AutoRoute 9  
> **Mạng**: Dio Client + PrettyLogInterceptor + TokenStorage

---

## MỤC LỤC

1. [Tổng quan cấu trúc thư mục](#1-tổng-quan-cấu-trúc-thư-mục)
2. [Quy định về Giao diện (UI/UX Guidelines)](#2-quy-định-về-giao-diện-uiux-guidelines)
3. [Quy định về Đa ngôn ngữ (Localization - l10n)](#3-quy-định-về-đa-ngôn-ngữ-localization---l10n)
4. [Phương thức lấy dữ liệu & Thao tác API (Networking)](#4-phương-thức-lấy-dữ-liệu--thao-tác-api-networking)
5. [Cấu hình môi trường (Flavors & Environment)](#5-cấu-hình-môi-trường-flavors--environment)
6. [Quy trình phát triển Tính năng mới (Step-by-step Onboarding)](#6-quy-trình-phát-triển-tính-năng-mới-step-by-step-onboarding)
7. [Bảng tra cứu nhiệm vụ từng loại file](#7-bảng-tra-cứu-nhiệm-vụ-từng-loại-file)
8. [Các lệnh phát triển thường dùng (Cheat Sheet)](#8-các-lệnh-phát-triển-thường-dùng-cheat-sheet)

---

## 1. TỔNG QUAN CẤU TRÚC THƯ MỤC

Toàn bộ mã nguồn nằm trong thư mục `lib/` và được chia theo quy chuẩn **Feature-first** kết hợp **Clean Architecture**:

```
lib/
├── core/                       # Thành phần dùng chung toàn ứng dụng (Shared Kernel)
│   ├── config/                 # Cấu hình môi trường (AppConfig, Flavors)
│   ├── constants/              # Token thiết kế (AppColors, AppSpacing, AppRadius)
│   ├── errors/                 # AppException, ErrorType, ErrorMessageMapper
│   ├── localization/           # LocaleNotifier (Quản lý đổi ngôn ngữ)
│   ├── network/                # DioClient, PrettyLogInterceptor, ErrorInterceptor
│   ├── storage/                # StorageService (Prefs), TokenStorage (SecureStorage)
│   ├── theme/                  # AppTheme, ThemeNotifier (Light/Dark/System)
│   ├── utils/                  # Validators, ThemeExtension, Helpers
│   └── widgets/                # Các widget tái sử dụng toàn app
├── features/                   # Các tính năng nghiệp vụ (Modules)
│   ├── auth/                   # Quản lý xác thực (Login, User)
│   ├── dashboard/              # Màn hình Dashboard chứa thanh điều hướng tab
│   ├── home/                   # Màn hình Trang chủ
│   ├── cart/                   # Màn hình Giỏ hàng
│   ├── about/                  # Màn hình Giới thiệu
│   ├── notification/           # Màn hình Thông báo
│   └── settings/               # Màn hình Cài đặt & Hồ sơ
├── l10n/                       # Tệp nguồn đa ngôn ngữ (.arb)
│   ├── app_vi.arb              # Tiếng Việt
│   └── app_en.arb              # Tiếng Anh
├── routes/                     # Cấu hình điều hướng AutoRoute
│   ├── app_router.dart         # Danh sách Route & Sub-routes
│   ├── app_router.gr.dart      # File sinh mã tự động từ AutoRoute
│   └── guards/                 # Route Guards (vd: AuthGuard bảo vệ trang private)
└── main.dart                   # Điểm khởi chạy ứng dụng
```

---

## 2. QUY ĐỊNH VỀ GIAO DIỆN (UI/UX GUIDELINES)

### 2.1. Không Hardcode màu sắc và kích thước thô

- **Màu sắc**: Luôn sử dụng từ `context.colorScheme` (Material 3 Theme).
  - **SAI**: `color: Colors.blue`, `color: Color(0xFF1E88E5)`
  - **ĐÚNG**: `color: context.colorScheme.primary`, `color: context.colorScheme.surfaceContainer`
- **Khoảng cách (Spacing)**: Sử dụng các hằng số định sẵn trong `AppSpacing`.
  - **SAI**: `SizedBox(height: 16)`, `Padding(padding: EdgeInsets.all(12))`
  - **ĐÚNG**: `AppSpacing.verticalMd`, `AppSpacing.screenPadding`, `EdgeInsets.all(AppSpacing.sm)`
- **Bo góc (Radius)**: Sử dụng `AppRadius`.
  - **SAI**: `BorderRadius.circular(8)`
  - **ĐÚNG**: `borderRadius: AppRadius.borderSm`, `AppRadius.borderMd`, `AppRadius.borderLg`
- **Kiểu chữ (Typography)**: Luôn dùng `context.textTheme`.
  - **ĐÚNG**: `context.textTheme.titleLarge`, `context.textTheme.bodyMedium`

### 2.2. Hỗ trợ đa chủ đề (Light & Dark Theme)

- Mọi thành phần giao diện phải hiển thị rõ ràng trên cả **Light Mode** và **Dark Mode**.
- Không đặt màu chữ cố định thành `Colors.black` hay `Colors.white` mà dùng `context.colorScheme.onSurface`, `context.colorScheme.onPrimary`,...

### 2.3. Lựa chọn Base Widget

- Màn hình trang: Dùng `HookConsumerWidget` (nếu cần Hook như `useTextEditingController`, `useState`) hoặc `ConsumerWidget`.
- Đánh dấu màn hình cho AutoRoute: Bắt buộc thêm annotation `@RoutePage()` trước class Page.

---

## 3. QUY ĐỊNH VỀ ĐA NGÔN NGỮ (LOCALIZATION - L10N)

### 3.1. Nguyên tắc bất di bất dịch

> **TUYỆT ĐỐI KHÔNG HARDCODE CHUỖI VĂN BẢN HIỂN THỊ TRONG WIDGET.**  
> Mọi chuỗi tiếng Việt và tiếng Anh đều phải được khai báo thông qua hệ thống `l10n`.

### 3.2. Quy trình thêm từ khóa hiển thị mới

1. Mở file [lib/l10n/app_vi.arb](file:///d:/Hoclaptrinh/HocFlutter/self_learn/flutter_base_code_riverpod/lib/l10n/app_vi.arb) và thêm từ khóa tiếng Việt:
   ```json
   "productTitle": "Danh sách sản phẩm",
   "addToCart": "Thêm vào giỏ hàng"
   ```
2. Mở file [lib/l10n/app_en.arb](file:///d:/Hoclaptrinh/HocFlutter/self_learn/flutter_base_code_riverpod/lib/l10n/app_en.arb) và thêm từ khóa tiếng Anh tương ứng:
   ```json
   "productTitle": "Product List",
   "addToCart": "Add to Cart"
   ```
3. Chạy lệnh sinh mã localization:
   ```bash
   flutter gen-l10n
   ```
4. Sử dụng trong Widget:
   ```dart
   final l10n = AppLocalizations.of(context)!;
   // hoặc extension: context.l10n
   Text(l10n.productTitle);
   ```

### 3.3. Quy ước đặt tên Key trong file `.arb`

- Đặt theo dạng `camelCase`.
- Thêm tiền tố theo tên màn hình hoặc tính năng:
  - Form Login: `loginEmailLabel`, `loginPasswordHint`, `loginButton`
  - Giỏ hàng: `cartTitle`, `cartCheckout`, `cartEmpty`
  - Thông báo lỗi: `errorHostNotFound`, `errorUnauthorized`, `errorConnectionError`

---

## 4. PHƯƠNG THỨC LẤY DỮ LIỆU & THAO TÁC API (NETWORKING)

### 4.1. Kiến trúc kết nối mạng

Dự án sử dụng thư viện **Dio** được bọc trong `lib/core/network/dio_client.dart` với 3 tầng Interceptors:

1. **`AuthInterceptor`**: Tự động lấy JWT token từ `TokenStorage` và gắn vào Header: `Authorization: Bearer <token>`.
2. **`PrettyLogInterceptor`**: Tự động in Log Request/Response/Error ra Terminal với mã màu ANSI và khung viền trực quan (chỉ bật khi `AppConfig.enableLogging = true`).
3. **`ErrorInterceptor`**: Bắt lỗi mạng/HTTP và chuyển đổi thành `AppException`.

### 4.2. Xử lý lỗi tập trung (`AppException`)

- **Tầng Data & Repository**:
  - Không để rò rỉ ngoại lệ thô (`DioException`, `SocketException`) lên Presentation.
  - Phải bắt lỗi và bọc lại bằng `AppException` với các kiểu định danh rõ ràng trong `ErrorType`:
    - `ErrorType.noInternet`: Mất kết nối mạng
    - `ErrorType.connectionTimeout` / `receiveTimeout`: Quá thời gian phản hồi
    - `ErrorType.unauthorized`: Sai thông tin xác thực hoặc hết hạn token (401)
    - `ErrorType.badResponse`: Lỗi trả về từ server (có `rawMessage` từ API)
    - `ErrorType.serverError`: Lỗi máy chủ 500
- **Tầng Presentation**:
  - Bắt lỗi thông qua `AsyncValue.whenOrNull(error: (err, _))` hoặc `try/catch`.
  - Sử dụng extension `localizedMessage(context)` để hiển thị SnackBar hoặc Dialog thân thiện cho người dùng:
    ```dart
    if (error is AppException) {
      final message = error.type.localizedMessage(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
    ```

### 4.3. Quản lý Token Xác thực (`TokenStorage`)

- Lưu trữ an toàn bằng `FlutterSecureStorage`.
- Được đóng gói trong class `TokenStorage`:
  - `saveTokens({required String accessToken, required String refreshToken})`
  - `getAccessToken()`, `getRefreshToken()`
  - `clearTokens()` (gọi khi đăng xuất hoặc khi token 401 hết hạn)

### 4.4. Quản lý Endpoints tập trung (`ApiEndpoints`)

- **Tuyệt đối không hardcode chuỗi đường dẫn API** (như `'/auth/login'`, `'/products'`) trực tiếp bên trong các hàm DataSource.
- Mọi endpoint phải được khai báo tập trung trong file [lib/core/constants/api_endpoints.dart](file:///d:/Hoclaptrinh/HocFlutter/self_learn/flutter_base_code_riverpod/lib/core/constants/api_endpoints.dart):
  - **Endpoint cố định**: Dùng `static const String`.
  - **Đường dẫn có tham số động (Path Parameters)**: Dùng `static String function(...)`.

```dart
abstract final class ApiEndpoints {
  // 1. Endpoint cố định
  static const String login = '/auth/login';
  static const String me = '/auth/me';
  static const String products = '/products';

  // 2. Endpoint có Path Parameter động (vd: /products/123 hoặc /products/category/smartphones)
  static String productDetail(int id) => '/products/$id';
  static String productsByCategory(String category) => '/products/category/$category';
}
```

#### Cách truyền Parameters trong DataSource với Dio:

1. **Dạng 1: Đường dẫn động (Path Parameter)**:

   ```dart
   final path = category != null
       ? ApiEndpoints.productsByCategory(category)
       : ApiEndpoints.products;
   final response = await _dio.get(path);
   ```

2. **Dạng 2: Tham số truy vấn (Query Parameter)** (vd: `/products?limit=10&skip=20&sortBy=price`):
   ```dart
   final response = await _dio.get(
     ApiEndpoints.products,
     queryParameters: {
       if (category != null) 'category': category,
       'limit': limit,
       'skip': skip,
     },
   );
   ```

---

## 5. CẤU HÌNH MÔI TRƯỜNG (FLAVORS & ENVIRONMENT)

File quản lý: [lib/core/config/app_config.dart](file:///d:/Hoclaptrinh/HocFlutter/self_learn/flutter_base_code_riverpod/lib/core/config/app_config.dart).

Dự án sử dụng cơ chế compile-time environment variables (`--dart-define`):

```dart
class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'https://dummyjson.com');
  static const String flavor = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
  static const bool enableLogging = bool.fromEnvironment('ENABLE_LOGGING', defaultValue: true);

  static bool get isDev => flavor == 'dev';
  static bool get isStaging => flavor == 'staging';
  static bool get isProd => flavor == 'prod';
}
```

### Lệnh chạy theo từng môi trường:

- **Môi trường Dev (Mặc định)**:
  ```bash
  flutter run
  ```
- **Môi trường Staging**:
  ```bash
  flutter run --dart-define=FLAVOR=staging --dart-define=API_BASE_URL=https://staging-api.example.com
  ```
- **Môi trường Production**:
  ```bash
  flutter run --dart-define=FLAVOR=prod --dart-define=API_BASE_URL=https://api.example.com --dart-define=ENABLE_LOGGING=false
  ```

---

## 6. QUY TRÌNH PHÁT TRIỂN TÍNH NĂNG MỚI (STEP-BY-STEP ONBOARDING)

Khi bạn muốn thêm một tính năng mới (ví dụ: Quản lý Sản phẩm - `products`), hãy tuân thủ nghiêm ngặt **6 bước** sau theo thứ tự:

```
[1. Domain Entity & Repo Interface]
               │
               ▼
       [2. Domain UseCases]
               │
               ▼
[3. Data Models, DataSource & Repo Impl]
               │
               ▼
[4. Presentation Providers & Controller]
               │
               ▼
  [5. Localization & Presentation Page]
               │
               ▼
  [6. Router & Build Runner Code Gen]
```

---

### Bước 1: Tạo tầng Domain - Thực thể (Entity) & Interface Repository

Thư mục: `lib/features/product/domain/`

1. **`entities/product_entity.dart`**: Pure Dart class (không phụ thuộc vào thư viện ngoài).

   ```dart
   class ProductEntity {
     final int id;
     final String title;
     final double price;
     final String image;

     const ProductEntity({required this.id, required this.title, required this.price, required this.image});
   }
   ```

2. **`repositories/product_repository.dart`**: Abstract interface định nghĩa các phương thức nghiệp vụ.
   ```dart
   abstract interface class ProductRepository {
     Future<List<ProductEntity>> getProducts();
     Future<ProductEntity> getProductDetail(int id);
   }
   ```

---

### Bước 2: Tạo tầng Domain - Use Cases

Thư mục: `lib/features/product/domain/usecases/`
Mỗi Use Case chỉ đảm nhận **MỘT** nghiệp vụ cụ thể (Single Responsibility Principle):

```dart
// get_products_usecase.dart
class GetProductsUseCase {
  final ProductRepository _repository;
  const GetProductsUseCase(this._repository);

  Future<List<ProductEntity>> call() => _repository.getProducts();
}
```

---

### Bước 3: Tạo tầng Data - Model, Data Source & Repository Impl

Thư mục: `lib/features/product/data/`

1. **`models/product_model.dart`**: DTO để parse dữ liệu từ JSON (dùng Freezed + JsonSerializable).

   > **LƯU Ý QUAN TRỌNG VỚI FREEZED 4**: Bắt buộc khai báo `abstract class ... with _$ProductModel`.

   ```dart
   import 'package:freezed_annotation/freezed_annotation.dart';
   import '../../domain/entities/product_entity.dart';

   part 'product_model.freezed.dart';
   part 'product_model.g.dart';

   @freezed
   abstract class ProductModel with _$ProductModel {
     const factory ProductModel({
       required int id,
       required String title,
       required double price,
       @Default('') String thumbnail,
     }) = _ProductModel;

     factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);
   }

   extension ProductModelX on ProductModel {
     ProductEntity toEntity() => ProductEntity(id: id, title: title, price: price, image: thumbnail);
   }
   ```

2. **`datasources/product_remote_data_source.dart`**: Thao tác trực tiếp với API thông qua Dio.

   ```dart
   import 'package:dio/dio.dart';
   import '../models/product_model.dart';

   class ProductRemoteDataSource {
     final Dio _dio;
     ProductRemoteDataSource(this._dio);

     Future<List<ProductModel>> fetchProducts() async {
       final response = await _dio.get('/products');
       final list = response.data['products'] as List;
       return list.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
     }
   }
   ```

3. **`repositories/product_repository_impl.dart`**: Hiện thực hóa interface từ Domain, bắt lỗi và ánh xạ sang Entity.

   ```dart
   class ProductRepositoryImpl implements ProductRepository {
     final ProductRemoteDataSource _remoteDataSource;
     ProductRepositoryImpl(this._remoteDataSource);

     @override
     Future<List<ProductEntity>> getProducts() async {
       try {
         final models = await _remoteDataSource.fetchProducts();
         return models.map((m) => m.toEntity()).toList();
       } on DioException catch (e) {
         if (e.error is AppException) throw e.error as AppException;
         throw ErrorInterceptor().mapDioError(e);
       }
     }
   }
   ```

---

### Bước 4: Tạo tầng Presentation - Providers & Controller

Thư mục: `lib/features/product/presentation/`

1. **`providers/product_providers.dart`**: Dependency Injection kết nối các tầng.

   ```dart
   final productRemoteDataSourceProvider = Provider<ProductRemoteDataSource>((ref) {
     return ProductRemoteDataSource(ref.watch(dioProvider));
   });

   final productRepositoryProvider = Provider<ProductRepository>((ref) {
     return ProductRepositoryImpl(ref.watch(productRemoteDataSourceProvider));
   });

   final getProductsUseCaseProvider = Provider<GetProductsUseCase>((ref) {
     return GetProductsUseCase(ref.watch(productRepositoryProvider));
   });
   ```

2. **`controllers/product_controller.dart`**: Quản lý State cho UI bằng `@riverpod`.

   ```dart
   import 'package:riverpod_annotation/riverpod_annotation.dart';
   import '../../domain/entities/product_entity.dart';
   import '../providers/product_providers.dart';

   part 'product_controller.g.dart';

   @riverpod
   class ProductListController extends _$ProductListController {
     @override
     FutureOr<List<ProductEntity>> build() async {
       return ref.read(getProductsUseCaseProvider).call();
     }

     Future<void> refresh() async {
       state = const AsyncLoading();
       state = await AsyncValue.guard(() => ref.read(getProductsUseCaseProvider).call());
     }
   }
   ```

---

### Bước 5: Tạo Presentation UI & Localization

1. Thêm từ khóa vào `app_vi.arb` và `app_en.arb` rồi chạy:
   ```bash
   flutter gen-l10n
   ```
2. **`pages/product_list_page.dart`**:

   ```dart
   import 'package:auto_route/auto_route.dart';
   import 'package:flutter/material.dart';
   import 'package:hooks_riverpod/hooks_riverpod.dart';
   import '../controllers/product_controller.dart';

   @RoutePage()
   class ProductListPage extends ConsumerWidget {
     const ProductListPage({super.key});

     @override
     Widget build(BuildContext context, WidgetRef ref) {
       final productsAsync = ref.watch(productListControllerProvider);

       return Scaffold(
         appBar: AppBar(title: const Text('Products')),
         body: productsAsync.when(
           data: (items) => ListView.builder(
             itemCount: items.length,
             itemBuilder: (_, index) => ListTile(title: Text(items[index].title)),
           ),
           loading: () => const Center(child: CircularProgressIndicator()),
           error: (err, _) => Center(child: Text(err.toString())),
         ),
       );
     }
   }
   ```

---

### Bước 6: Đăng ký Router & Sinh mã tự động

1. Mở [lib/routes/app_router.dart](file:///d:/Hoclaptrinh/HocFlutter/self_learn/flutter_base_code_riverpod/lib/routes/app_router.dart) và đăng ký Route mới:
   ```dart
   AutoRoute(page: ProductListRoute.page),
   ```
2. Chạy lệnh sinh mã tổng thể:
   ```bash
   dart run build_runner build
   ```

---

## 7. BẢNG TRA CỨU NHIỆM VỤ TỪNG LOẠI FILE

| Tầng             | Loại File                | Quy ước đặt tên                   | Nhiệm vụ chính                                                                                          |
| :--------------- | :----------------------- | :-------------------------------- | :------------------------------------------------------------------------------------------------------ |
| **Domain**       | **Entity**               | `*_entity.dart`                   | Khai báo cấu trúc dữ liệu thuần túy của nghiệp vụ. Không chứa logic serialize/deserialize.              |
| **Domain**       | **Repository Interface** | `*_repository.dart`               | Định nghĩa hợp đồng (contract) các hàm nghiệp vụ, trả về Entity.                                        |
| **Domain**       | **UseCase**              | `*_usecase.dart`                  | Đóng gói một hành vi nghiệp vụ duy nhất (Single Purpose), gọi Repository.                               |
| **Data**         | **Model**                | `*_model.dart`                    | Data Transfer Object (DTO), ánh xạ JSON từ API qua Freezed/JsonSerializable và hàm chuyển `toEntity()`. |
| **Data**         | **DataSource**           | `*_remote_data_source.dart`       | Gọi HTTP endpoints thông qua Dio Client, parse phản hồi thành Model.                                    |
| **Data**         | **Repository Impl**      | `*_repository_impl.dart`          | Triển khai interface Repository, gọi DataSource, lưu cache/token, chuyển Model -> Entity.               |
| **Presentation** | **Providers**            | `*_providers.dart`                | Khai báo Dependency Injection (DI) thông qua Riverpod Providers.                                        |
| **Presentation** | **Controller**           | `*_controller.dart`               | Quản lý state của màn hình với `riverpod_generator`, xử lý side-effects.                                |
| **Presentation** | **Page**                 | `*_page.dart`                     | Widget toàn màn hình, đánh dấu bằng `@RoutePage()`, lắng nghe Controller.                               |
| **Routes**       | **Router & Guards**      | `app_router.dart`, `*_guard.dart` | Quản lý cây điều hướng ứng dụng và kiểm soát quyền truy cập trang.                                      |

---

## 8. CÁC LỆNH PHÁT TRIỂN THƯỜNG DÙNG (CHEAT SHEET)

```bash
# 1. Cài đặt thư viện dependencies
flutter pub get

# 2. Sinh mã đa ngôn ngữ (chạy sau khi sửa file .arb)
flutter gen-l10n

# 3. Sinh mã tự động cho Freezed, Riverpod Generator, AutoRoute
dart run build_runner build

# 4. Tự động sinh mã khi code thay đổi (Watch mode)
dart run build_runner watch

# 5. Kiểm tra lỗi cú pháp và lints tĩnh toàn dự án
dart analyze

# 6. Chạy toàn bộ Unit & Widget Tests
flutter test

# 7. Chạy ứng dụng trên thiết bị / máy ảo
flutter run
```

> [!TIP]
> **Lưu ý khi dùng FVM (Flutter Version Management)**:  
> Nếu bạn hoặc máy phát triển cấu hình FVM, hãy thêm tiền tố `fvm` trước các lệnh `flutter` hoặc `dart` (ví dụ: `fvm flutter gen-l10n`, `fvm dart run build_runner build`, `fvm flutter test`,...).

---

_Tài liệu được cập nhật tự động đồng bộ theo cấu trúc mã nguồn của dự án._
