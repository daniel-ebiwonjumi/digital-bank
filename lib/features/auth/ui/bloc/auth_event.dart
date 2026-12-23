import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class AuthLoginSubmitted extends AuthEvent {

  const AuthLoginSubmitted({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

// Registration.
class AuthRegisterSubmitted extends AuthEvent {

  const AuthRegisterSubmitted({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
  });
  final String email;
  final String password;
  final String firstName;
  final String lastName;

  @override
  List<Object?> get props => [
    email,
    password,
    firstName,
    lastName,
  ];
}

// Logout.
class AuthLogoutSubmitted extends AuthEvent {
  const AuthLogoutSubmitted();
}

