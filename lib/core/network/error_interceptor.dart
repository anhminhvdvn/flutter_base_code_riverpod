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
          return const AppException(ErrorType.hostNotFound);
        }
        return const AppException(ErrorType.connectionError);

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final serverMessage = err.response?.data is Map
            ? err.response?.data['message']?.toString()
            : null;

        if (statusCode == 401 || (statusCode == 400 && serverMessage == 'Invalid credentials')) {
          return AppException(
            ErrorType.unauthorized,
            statusCode: statusCode,
            rawMessage: serverMessage,
          );
        }

        if (statusCode != null && statusCode >= 500) {
          return AppException(
            ErrorType.serverError,
            statusCode: statusCode,
            rawMessage: serverMessage,
          );
        }

        return AppException(
          ErrorType.badResponse,
          statusCode: statusCode,
          rawMessage: serverMessage,
        );

      default:
        return const AppException(ErrorType.unknown);
    }
  }
}
