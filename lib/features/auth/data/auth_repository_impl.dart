import 'package:digital_bank/core/app_exceptions/app_exeption.dart';
import 'package:digital_bank/features/auth/data/auth_service.dart';
import 'package:digital_bank/features/auth/domain/repositories/auth_repository.dart'; // Update path as needed
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._authService);

  final SupabaseAuthService _authService;

  @override
  Future<User> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await _authService.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      final user = response.user;
      if (user == null) {
        throw const AppException('SignUp not successful, please try again');
      }
      return user;
    } on AuthException catch (e) {
      throw AppException(e.message);
    } catch (e) {
      throw const AppException('An unexpected error occurred during sign up.');
    }
  }

  @override
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _authService.signIn(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const AppException(
          'Sign in failed, email or password is incorrect',
        );
      }
      return user;
    } on AuthException catch (e) {
      throw AppException(e.message);
    } catch (e) {
      throw const AppException('An unexpected error occurred during sign in.');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _authService.signOut();
    } catch (e) {
      throw const AppException('Unable to sign you out');
    }
  }
}
