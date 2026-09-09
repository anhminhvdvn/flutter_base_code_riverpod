import 'app_exception.dart';

abstract class Failure {
  final ErrorType type;
  final int? statusCode;
  const Failure(this.type, {this.statusCode});
}

class ServerFailure extends Failure {
  const ServerFailure(super.type, {super.statusCode});
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.type);
}

class CacheFailure extends Failure {
  const CacheFailure(super.type);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.type);
}
