import 'package:digital_bank/features/auth/auth_model/auth_sessio_event.dart';
import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

// Start listening to authentication changes.
class AuthSubscriptionRequested extends AuthEvent {
  const AuthSubscriptionRequested();
}

// Session changes from Supabase.
class AuthSessionChanged extends AuthEvent {
  final AuthSessionEvent sessionEvent;

  const AuthSessionChanged(this.sessionEvent);

  @override
  List<Object?> get props => [sessionEvent];
}

// Authentication stream failure.
class AuthSessionStreamFailed extends AuthEvent {
  const AuthSessionStreamFailed();
}

// Login.
class AuthLoginSubmitted extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginSubmitted({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

// Registration.
class AuthRegisterSubmitted extends AuthEvent {
  final String email;
  final String password;
  final String firstName;
  final String lastName;

  const AuthRegisterSubmitted({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
  });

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

// Forgot password.
class AuthPasswordResetSubmitted extends AuthEvent {
  final String email;

  const AuthPasswordResetSubmitted({
    required this.email,
  });

  @override
  List<Object?> get props => [email];
}

// Update password.
class AuthPasswordUpdateSubmitted extends AuthEvent {
  final String newPassword;

  const AuthPasswordUpdateSubmitted({
    required this.newPassword,
  });

  @override
  List<Object?> get props => [newPassword];
}

// Clear messages displayed by the UI.
class AuthMessageCleared extends AuthEvent {
  const AuthMessageCleared();
}
