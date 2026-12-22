import 'package:digital_bank/features/auth/auth_model/auth_registration_result.dart';
import 'package:digital_bank/features/auth/auth_model/auth_sessio_event.dart';
import 'package:digital_bank/features/auth/auth_model/auth_user_model.dart';



abstract interface class AuthRepository {
  AuthUserModel? get currentUser;

  Stream<AuthSessionEvent> get authStateChanges;

  Future<AuthUserModel> signIn({
    required String email,
    required String password,
  });

  Future<AuthRegistrationResult> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? emailRedirectTo,
  });

  Future<void> signOut();

  Future<void> sendPasswordResetEmail({
    required String email,
    required String redirectTo,
  });

  Future<void> updatePassword({
    required String newPassword,
  });
}
