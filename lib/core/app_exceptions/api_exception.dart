import 'dart:io';
import 'package:dio/dio.dart';

sealed class ApiException extends DioException { // safe to show to the user

  factory ApiException.fromDio(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionTimeout => ConnectionTimeoutException(e),
      DioExceptionType.sendTimeout => SendTimeoutException(e),
      DioExceptionType.receiveTimeout => ReceiveTimeoutException(e),
      DioExceptionType.transformTimeout => TransformTimeoutException(e),
      DioExceptionType.badCertificate => BadCertificateException(e),
      DioExceptionType.badResponse => _fromResponse(e),
      DioExceptionType.cancel => RequestCancelledException(e),
      DioExceptionType.connectionError => NetworkException(e),
      DioExceptionType.unknown =>
        e.error is SocketException ? NetworkException(e) : UnknownException(e),
    };
  }
  ApiException._(DioException e, this.userMessage)
    : super(
        requestOptions: e.requestOptions,
        response: e.response,
        type: e.type,
        error: e.error,
        stackTrace: e.stackTrace,
        message: userMessage,
      );

  final String userMessage;

  static ApiException _fromResponse(DioException e) {
    final status = e.response?.statusCode ?? 0;
    final serverMessage = _serverMessage(e.response?.data);

    return switch (status) {
      400 || 422 => ValidationException(e, serverMessage),
      401 => UnauthorizedException(e, serverMessage),
      403 => ForbiddenException(e),
      404 => NotFoundException(e),
      409 => ConflictException(e, serverMessage),
      >= 500 => ServerException(e),
      _ => UnknownException(e),
    };
  }

  // NestJS sends { statusCode, message, error }; message can be a String
  // or a List<String> (validation errors).
  static String? _serverMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message is String && message.isNotEmpty) return message;
      if (message is List && message.isNotEmpty) return message.join('\n');
    }
    return null;
  }
}

// ---- One class per DioExceptionType ----

class ConnectionTimeoutException extends ApiException {
  ConnectionTimeoutException(DioException e)
    : super._(
        e,
        "We couldn't reach the server. Check your connection and try again.",
      );
}

class SendTimeoutException extends ApiException {
  SendTimeoutException(DioException e)
    : super._(
        e,
        'Your request is taking too long to send. Check your connection and try again.',
      );
}

class ReceiveTimeoutException extends ApiException {
  ReceiveTimeoutException(DioException e)
    : super._(
        e,
        'The server is taking too long to respond. If you were making a payment, check your transaction history before trying again.',
      );
}

class TransformTimeoutException extends ApiException {
  TransformTimeoutException(DioException e)
    : super._(
        e,
        "We couldn't process the server's response in time. Please try again.",
      );
}

class BadCertificateException extends ApiException {
  BadCertificateException(DioException e)
    : super._(
        e,
        "We couldn't verify a secure connection to the server. Try a different network or update the app.",
      );
}

class RequestCancelledException extends ApiException {
  RequestCancelledException(DioException e)
    : super._(e, 'The request was cancelled.');
}

class NetworkException extends ApiException {
  NetworkException(DioException e)
    : super._(
        e,
        'No internet connection. Check your network and try again.',
      );
}

class UnknownException extends ApiException {
  UnknownException(DioException e)
    : super._(e, 'Something went wrong. Please try again.');
}

// ---- badResponse, split by status code ----

class ValidationException extends ApiException {
  ValidationException(DioException e, [String? serverMessage])
    : super._(
        e,
        serverMessage ??
            'Some of the details are invalid. Please check them and try again.',
      );
}

class UnauthorizedException extends ApiException {
  UnauthorizedException(DioException e, [String? serverMessage])
    : super._(
        e,
        serverMessage ?? 'Your session has expired. Please log in again.',
      );
}

class ForbiddenException extends ApiException {
  ForbiddenException(DioException e)
    : super._(e, "You don't have permission to do this.");
}

class NotFoundException extends ApiException {
  NotFoundException(DioException e)
    : super._(e, "We couldn't find what you were looking for.");
}

class ConflictException extends ApiException {
  ConflictException(DioException e, [String? serverMessage])
    : super._(
        e,
        serverMessage ??
            'This action conflicts with an earlier one. Refresh and try again.',
      );
}

class ServerException extends ApiException {
  ServerException(DioException e)
    : super._(e, 'Something went wrong on our end. Please try again later.');
}
