import 'package:digital_bank/features/auth/auth_model/auth_user_model.dart';
import 'package:equatable/equatable.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// --------------------------------------------------
// INITIAL STATES
// --------------------------------------------------

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthSessionLoading extends AuthState {
  const AuthSessionLoading();
}

// --------------------------------------------------
// AUTHENTICATION SESSION STATES
// --------------------------------------------------

final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

final class AuthAuthenticated extends AuthState {
  final AuthUserModel user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

final class AuthPasswordRecovery extends AuthState {
  final AuthUserModel user;

  const AuthPasswordRecovery(this.user);

  @override
  List<Object?> get props => [user];
}

// --------------------------------------------------
// OPERATION IN PROGRESS
// --------------------------------------------------

sealed class AuthActionInProgress extends AuthState {
  final AuthState previousState;

  const AuthActionInProgress({
    required this.previousState,
  });

  @override
  List<Object?> get props => [previousState];
}

final class AuthLoginInProgress extends AuthActionInProgress {
  const AuthLoginInProgress({
    required super.previousState,
  });
}

final class AuthRegistrationInProgress extends AuthActionInProgress {
  const AuthRegistrationInProgress({
    required super.previousState,
  });
}

final class AuthLogoutInProgress extends AuthActionInProgress {
  const AuthLogoutInProgress({
    required super.previousState,
  });
}

final class AuthPasswordResetInProgress extends AuthActionInProgress {
  const AuthPasswordResetInProgress({
    required super.previousState,
  });
}

final class AuthPasswordUpdateInProgress extends AuthActionInProgress {
  const AuthPasswordUpdateInProgress({
    required super.previousState,
  });
}

// --------------------------------------------------
// RESULT STATES
// --------------------------------------------------

final class AuthFailure extends AuthState {
  final String message;
  final AuthState previousState;

  const AuthFailure({
    required this.message,
    required this.previousState,
  });

  @override
  List<Object?> get props => [
    message,
    previousState,
  ];
}

final class AuthSessionStreamFailure extends AuthState {
  final String message;
  final AuthState previousState;

  const AuthSessionStreamFailure({
    required this.message,
    required this.previousState,
  });

  @override
  List<Object?> get props => [
    message,
    previousState,
  ];
}

final class AuthEmailConfirmationRequired extends AuthState {
  const AuthEmailConfirmationRequired();
}

final class AuthPasswordResetEmailSent extends AuthState {
  const AuthPasswordResetEmailSent();
}

final class AuthPasswordUpdated extends AuthState {
  final AuthUserModel user;

  const AuthPasswordUpdated(this.user);

  @override
  List<Object?> get props => [user];
}

// --------------------------------------------------
// STATE HELPERS
// --------------------------------------------------

extension AuthStateX on AuthState {
  /// Whether an authentication operation is currently running.
  bool get isBusy => this is AuthActionInProgress;

  /// Resolves transient states to their underlying session state.
  ///
  /// Useful for routing because loading and failure states should
  /// not change the customer's current authentication status.
  AuthState get resolvedState {
    return switch (this) {
      AuthActionInProgress(:final previousState) => previousState.resolvedState,

      AuthFailure(:final previousState) => previousState.resolvedState,

      AuthSessionStreamFailure(:final previousState) =>
        previousState.resolvedState,

      AuthEmailConfirmationRequired() => const AuthUnauthenticated(),

      AuthPasswordResetEmailSent() => const AuthUnauthenticated(),

      AuthPasswordUpdated(:final user) => AuthAuthenticated(user),

      _ => this,
    };
  }
}
