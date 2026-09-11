enum ErrorType {
  timeout,
  connectionError,
  hostNotFound,
  unauthorized,
  serverError,
  badResponse,
  unknown,
}

class AppException implements Exception {
  final ErrorType type;
  final int? statusCode;
  final String? rawMessage;

  const AppException(this.type, {this.statusCode, this.rawMessage});

  @override
  String toString() => 'AppException: $type (code: $statusCode, raw: $rawMessage)';
}
