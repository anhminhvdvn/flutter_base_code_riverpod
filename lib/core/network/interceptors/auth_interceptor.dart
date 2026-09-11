import 'package:dio/dio.dart';

import '../../storage/token_storage.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({required this.tokenStorage});

  final TokenStorage tokenStorage;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Nếu request không yêu cầu auth (ví dụ login/register) thì bỏ qua
    final requiresAuth = options.extra['requiresAuth'] ?? true;
    if (requiresAuth) {
      final token = await tokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    return handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    // Xử lý 401 Unauthorized (Token hết hạn)
    if (err.response?.statusCode == 401) {
      // TODO: Thêm logic Refresh Token ở đây nếu backend có hỗ trợ
      await tokenStorage.clearTokens();
    }
    return handler.next(err);
  }
}
