import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import '../storage/token_storage.dart';
import 'error_interceptor.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/pretty_log_interceptor.dart';

part 'dio_client.g.dart';

class DioClient {
  static Dio create(TokenStorage tokenStorage) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    // 1. Tự động gắn Token vào header nếu đã đăng nhập
    dio.interceptors.add(AuthInterceptor(tokenStorage: tokenStorage));

    // 2. Chuyển đổi mã lỗi server thành AppException
    dio.interceptors.add(ErrorInterceptor());

    // 3. Log chi tiết trong quá trình dev với định dạng đẹp & màu sắc
    if (AppConfig.enableLogging) {
      dio.interceptors.add(PrettyLogInterceptor());
    }

    return dio;
  }
}

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final tokenStorage = ref.watch(tokenStorageProvider);
  return DioClient.create(tokenStorage);
}
