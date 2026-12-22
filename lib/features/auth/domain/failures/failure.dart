import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

// 1. Maps from Supabase AuthException
final class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code});
}

// 2. Maps from Supabase PostgrestException (Database / RLS errors)
final class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, {super.code});
}

// 3. Maps from Supabase StorageException
final class StorageFailure extends Failure {
  const StorageFailure(super.message, {super.code});
}

// 4. Maps from SocketException / ClientException (Offline)
final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

// 5. Fallback for unexpected errors
final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'An unexpected error occurred']);
}
