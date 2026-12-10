class AppException implements Exception {

  const AppException({required this.message, this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() {
    return message;
  }
}

class NetworkException extends AppException {
  const NetworkException({super.message = 'Unable to connect to the server'});
}

class ServerException extends AppException {
  const ServerException({required super.message, super.statusCode});
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({super.message = 'Your session has expired'});
}
