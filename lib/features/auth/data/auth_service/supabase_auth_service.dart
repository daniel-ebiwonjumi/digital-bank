import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@lazySingleton
class SupabaseAuthService {

  SupabaseAuthService(this._client);
  final SupabaseClient _client;

  // Current authenticated user.
  User? get currentUser => _client.auth.currentUser;

  // Authentication state stream.
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  // Login.
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return _client.auth.signInWithPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
  }

  // Registration.
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? emailRedirectTo,
  }) async {
    return _client.auth.signUp(
      email: email.trim().toLowerCase(),
      password: password,
      emailRedirectTo: emailRedirectTo,
      data: {
        'first_name': firstName.trim(),
        'last_name': lastName.trim(),
      },
    );
  }

  // Logout from this device.
  Future<void> signOut() async {
    await _client.auth.signOut(
      scope: SignOutScope.local,
    );
  }

  // Request password recovery.
  Future<void> sendPasswordResetEmail({
    required String email,
    required String redirectTo,
  }) async {
    await _client.auth.resetPasswordForEmail(
      email.trim().toLowerCase(),
      redirectTo: redirectTo,
    );
  }

  // Update password after recovery.
  Future<void> updatePassword({
    required String newPassword,
  }) async {
    await _client.auth.updateUser(
      UserAttributes(
        password: newPassword,
      ),
    );
  }
}
