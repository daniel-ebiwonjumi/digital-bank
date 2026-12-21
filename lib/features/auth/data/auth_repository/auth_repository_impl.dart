import 'package:digital_bank/features/auth/auth_model/auth_registration_result.dart';
import 'package:digital_bank/features/auth/auth_model/auth_sessio_event.dart';
import 'package:digital_bank/features/auth/auth_model/auth_user_model.dart';
import 'package:digital_bank/features/auth/data/auth_repository/auth_repository.dart';
import 'package:digital_bank/features/auth/data/auth_service/supabase_auth_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:supabase_flutter/supabase_flutter.dart';


@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  AuthUserModel? _mapUser(supabase.User? user) {
    if (user == null) return null;

    return AuthUserModel.fromSupabase(user);
  }

  @override
  AuthUserModel? get currentUser => _mapUser(_authService.currentUser);

  @override
  Stream<AuthSessionEvent> get authStateChanges {
    return _authService.authStateChanges.map((authState) {
      final user = _mapUser(authState.session?.user);

      switch (authState.event) {
        case supabase.AuthChangeEvent.initialSession:
          return AuthSessionEvent(
            type: AuthSessionEventType.initialSession,
            user: user,
          );

        case supabase.AuthChangeEvent.signedIn:
          return AuthSessionEvent(
            type: AuthSessionEventType.signedIn,
            user: user,
          );

        case supabase.AuthChangeEvent.signedOut:
        case supabase.AuthChangeEvent.userDeleted:
          return const AuthSessionEvent(
            type: AuthSessionEventType.signedOut,
          );

        case supabase.AuthChangeEvent.passwordRecovery:
          return AuthSessionEvent(
            type: AuthSessionEventType.passwordRecovery,
            user: user,
          );

        case supabase.AuthChangeEvent.tokenRefreshed:
        case supabase.AuthChangeEvent.userUpdated:
        case supabase.AuthChangeEvent.mfaChallengeVerified:
          return AuthSessionEvent(
            type: AuthSessionEventType.sessionUpdated,
            user: user,
          );
      }
    });
  }

  @override
  Future<AuthUserModel> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _authService.signIn(
      email: email,
      password: password,
    );

    final user = _mapUser(response.user);

    if (user == null || response.session == null) {
      throw const AuthException(
        'Authentication did not return a valid session.',
      );
    }

    return user;
  }

  @override
  Future<AuthRegistrationResult> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? emailRedirectTo,
  }) async {
    final response = await _authService.signUp(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      emailRedirectTo: emailRedirectTo,
    );

    return AuthRegistrationResult(
      user: _mapUser(response.user),
      requiresEmailConfirmation: response.session == null,
    );
  }

  @override
  Future<void> signOut() {
    return _authService.signOut();
  }

  @override
  Future<void> sendPasswordResetEmail({
    required String email,
    required String redirectTo,
  }) {
    return _authService.sendPasswordResetEmail(
      email: email,
      redirectTo: redirectTo,
    );
  }

  @override
  Future<void> updatePassword({
    required String newPassword,
  }) {
    return _authService.updatePassword(
      newPassword: newPassword,
    );
  }
}
