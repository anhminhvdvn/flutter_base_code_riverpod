import 'package:dio/dio.dart';

import '../errors/app_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appException = mapDioError(err);
    handler.next(err.copyWith(error: appException));
  }

  AppException mapDioError(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppException(ErrorType.timeout);

      case DioExceptionType.connectionError:
        final rawError = err.error?.toString() ?? '';
        if (rawError.contains('Failed host lookup')) {
          return AppException(ErrorType.hostNotFound, rawMessage: rawError);
        }
        return AppException(ErrorType.connectionError, rawMessage: rawError);

      case DioExceptionType.badResponse:
        return AppException(
          ErrorType.badResponse,
          statusCode: err.response?.statusCode,
          rawMessage: err.response?.data?['message']?.toString(),
        );

      default:
        return AppException(ErrorType.unknown, rawMessage: err.message);
    }
  }
}
