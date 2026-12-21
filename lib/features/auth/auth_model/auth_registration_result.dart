import 'package:digital_bank/features/auth/auth_model/auth_user_model.dart';

class AuthRegistrationResult {

  const AuthRegistrationResult({
    required this.user,
    required this.requiresEmailConfirmation,
  });
  final AuthUserModel? user;
  final bool requiresEmailConfirmation;
}
