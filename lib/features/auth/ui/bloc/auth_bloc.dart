import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:digital_bank/core/config/auth_redirect_config.dart';
import 'package:digital_bank/features/auth/auth_model/auth_sessio_event.dart';
import 'package:digital_bank/features/auth/data/auth_repository/auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;


import 'package:digital_bank/features/auth/ui/bloc/auth_event.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository;

  StreamSubscription<AuthSessionEvent>? _authSubscription;

  AuthBloc(this._repository) : super(const AuthInitial()) {
    on<AuthEvent>(
      _onEvent,
      transformer: sequential(),
    );
  }

  // --------------------------------------------------
  // EVENT DISPATCHER
  // --------------------------------------------------

  Future<void> _onEvent(
    AuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    if (event is AuthSubscriptionRequested) {
      await _onSubscriptionRequested(emit);
    } else if (event is AuthSessionChanged) {
      _onSessionChanged(event, emit);
    } else if (event is AuthSessionStreamFailed) {
      _onSessionStreamFailed(emit);
    } else if (event is AuthLoginSubmitted) {
      await _onLoginSubmitted(event, emit);
    } else if (event is AuthRegisterSubmitted) {
      await _onRegisterSubmitted(event, emit);
    } else if (event is AuthLogoutSubmitted) {
      await _onLogoutSubmitted(emit);
    } else if (event is AuthPasswordResetSubmitted) {
      await _onPasswordResetSubmitted(event, emit);
    } else if (event is AuthPasswordUpdateSubmitted) {
      await _onPasswordUpdateSubmitted(event, emit);
    }
  }

  // --------------------------------------------------
  // 1. AUTHENTICATION SESSION SUBSCRIPTION
  // --------------------------------------------------

  Future<void> _onSubscriptionRequested(
    Emitter<AuthState> emit,
  ) async {
    if (_authSubscription != null) return;

    emit(const AuthSessionLoading());

    _authSubscription = _repository.authStateChanges.listen(
      (sessionEvent) {
        if (!isClosed) {
          add(AuthSessionChanged(sessionEvent));
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        if (!isClosed) {
          // Send a BLoC event rather than emitting from
          // the stream callback.
          add(const AuthSessionStreamFailed());
        }
      },
    );
  }

  // --------------------------------------------------
  // 2. HANDLE SUPABASE SESSION CHANGES
  // --------------------------------------------------

  void _onSessionChanged(
    AuthSessionChanged event,
    Emitter<AuthState> emit,
  ) {
    final sessionEvent = event.sessionEvent;

    switch (sessionEvent.type) {
      case AuthSessionEventType.initialSession:
        _handleInitialSession(sessionEvent, emit);
        break;

      case AuthSessionEventType.signedIn:
        _handleSignedIn(sessionEvent, emit);
        break;

      case AuthSessionEventType.signedOut:
        emit(const AuthUnauthenticated());
        break;

      case AuthSessionEventType.passwordRecovery:
        _handlePasswordRecovery(sessionEvent, emit);
        break;

      case AuthSessionEventType.sessionUpdated:
        _handleSessionUpdated(sessionEvent, emit);
        break;
    }
  }

  void _handleInitialSession(
    AuthSessionEvent event,
    Emitter<AuthState> emit,
  ) {
    final user = event.user;

    if (user == null) {
      emit(const AuthUnauthenticated());
      return;
    }

    emit(AuthAuthenticated(user));
  }

  void _handleSignedIn(
    AuthSessionEvent event,
    Emitter<AuthState> emit,
  ) {
    final user = event.user;

    if (user == null) return;

    emit(AuthAuthenticated(user));
  }

  void _handlePasswordRecovery(
    AuthSessionEvent event,
    Emitter<AuthState> emit,
  ) {
    final user = event.user;

    if (user == null) {
      emit(const AuthUnauthenticated());
      return;
    }

    emit(AuthPasswordRecovery(user));
  }

  void _handleSessionUpdated(
    AuthSessionEvent event,
    Emitter<AuthState> emit,
  ) {
    final user = event.user;

    if (user == null) return;

    final currentState = state.resolvedState;

    if (currentState is AuthPasswordRecovery) {
      emit(AuthPasswordRecovery(user));
    } else {
      emit(AuthAuthenticated(user));
    }
  }

  // --------------------------------------------------
  // 3. SESSION STREAM FAILURE
  // --------------------------------------------------

  void _onSessionStreamFailed(
    Emitter<AuthState> emit,
  ) {
    emit(
      AuthSessionStreamFailure(
        message:
            'Unable to refresh your authentication status. '
            'Please check your internet connection.',
        previousState: state.resolvedState,
      ),
    );
  }

  // --------------------------------------------------
  // 4. LOGIN
  // --------------------------------------------------

  Future<void> _onLoginSubmitted(
    AuthLoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final previousState = state.resolvedState;

    if (previousState is! AuthUnauthenticated) return;

    emit(
      AuthLoginInProgress(
        previousState: previousState,
      ),
    );

    try {
      final user = await _repository.signIn(
        email: event.email,
        password: event.password,
      );

      emit(AuthAuthenticated(user));
    } catch (error) {
      _emitFailure(error, previousState, emit);
    }
  }

  // --------------------------------------------------
  // 5. REGISTRATION
  // --------------------------------------------------

  Future<void> _onRegisterSubmitted(
    AuthRegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final previousState = state.resolvedState;

    if (previousState is! AuthUnauthenticated) return;

    emit(
      AuthRegistrationInProgress(
        previousState: previousState,
      ),
    );

    try {
      final result = await _repository.signUp(
        email: event.email,
        password: event.password,
        firstName: event.firstName,
        lastName: event.lastName,
        emailRedirectTo: AuthRedirectConfig.emailConfirmation,
      );

      if (result.user == null) {
        throw StateError(
          'Registration could not be completed.',
        );
      }

      if (result.requiresEmailConfirmation) {
        emit(const AuthEmailConfirmationRequired());
        return;
      }

      emit(AuthAuthenticated(result.user!));
    } catch (error) {
      _emitFailure(error, previousState, emit);
    }
  }

  // --------------------------------------------------
  // 6. LOGOUT
  // --------------------------------------------------

  Future<void> _onLogoutSubmitted(
    Emitter<AuthState> emit,
  ) async {
    final previousState = state.resolvedState;

    if (previousState is! AuthAuthenticated &&
        previousState is! AuthPasswordRecovery) {
      return;
    }

    emit(
      AuthLogoutInProgress(
        previousState: previousState,
      ),
    );

    try {
      await _repository.signOut();

      emit(const AuthUnauthenticated());
    } catch (error) {
      _emitFailure(error, previousState, emit);
    }
  }

  // --------------------------------------------------
  // 7. PASSWORD RESET EMAIL
  // --------------------------------------------------

  Future<void> _onPasswordResetSubmitted(
    AuthPasswordResetSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final previousState = state.resolvedState;

    if (previousState is! AuthUnauthenticated) return;

    emit(
      AuthPasswordResetInProgress(
        previousState: previousState,
      ),
    );

    try {
      await _repository.sendPasswordResetEmail(
        email: event.email,
        redirectTo: AuthRedirectConfig.passwordRecovery,
      );

      emit(const AuthPasswordResetEmailSent());
    } catch (error) {
      _emitFailure(error, previousState, emit);
    }
  }

  // --------------------------------------------------
  // 8. UPDATE PASSWORD
  // --------------------------------------------------

  Future<void> _onPasswordUpdateSubmitted(
    AuthPasswordUpdateSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final previousState = state.resolvedState;

    if (previousState is! AuthPasswordRecovery) {
      emit(
        AuthFailure(
          message:
              'Your password recovery session is invalid or expired. '
              'Please request another recovery email.',
          previousState: previousState,
        ),
      );
      return;
    }

    emit(
      AuthPasswordUpdateInProgress(
        previousState: previousState,
      ),
    );

    try {
      await _repository.updatePassword(
        newPassword: event.newPassword,
      );

      final updatedUser = _repository.currentUser ?? previousState.user;

      emit(AuthPasswordUpdated(updatedUser));
    } catch (error) {
      _emitFailure(error, previousState, emit);
    }
  }

  // --------------------------------------------------
  // 9. ERROR HANDLING
  // --------------------------------------------------

  void _emitFailure(
    Object error,
    AuthState previousState,
    Emitter<AuthState> emit,
  ) {
    emit(
      AuthFailure(
        message: _mapAuthError(error),
        previousState: previousState,
      ),
    );
  }

  String _mapAuthError(Object error) {
    if (error is supabase.AuthException) {
      switch (error.code) {
        case 'invalid_credentials':
          return 'Invalid email or password.';

        case 'email_not_confirmed':
          return 'Please confirm your email address before signing in.';

        case 'user_already_exists':
        case 'email_exists':
          return 'An account with this email already exists.';

        case 'weak_password':
          return 'Your password does not meet the security requirements.';

        case 'over_email_send_rate_limit':
        case 'over_request_rate_limit':
          return 'Too many requests. Please try again later.';

        case 'email_address_invalid':
          return 'Please enter a valid email address.';

        case 'signup_disabled':
          return 'Registration is currently unavailable.';

        default:
          if (error.statusCode == null) {
            return 'Unable to connect to the authentication service. '
                'Please check your internet connection.';
          }

          return 'Authentication failed. Please try again.';
      }
    }

    if (error is TimeoutException) {
      return 'The request timed out. Please try again.';
    }

    return 'Something went wrong. Please try again.';
  }

  // --------------------------------------------------
  // CLOSE
  // --------------------------------------------------

  @override
  Future<void> close() async {
    await _authSubscription?.cancel();
    return super.close();
  }
}
