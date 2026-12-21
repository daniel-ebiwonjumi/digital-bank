import 'package:digital_bank/features/auth/auth_model/auth_user_model.dart';
import 'package:equatable/equatable.dart';

enum AuthSessionEventType {
  initialSession,
  signedIn,
  signedOut,
  passwordRecovery,
  sessionUpdated,
}

class AuthSessionEvent extends Equatable {

  const AuthSessionEvent({
    required this.type,
    this.user,
  });
  final AuthSessionEventType type;
  final AuthUserModel? user;

  @override
  List<Object?> get props => [
    type,
    user,
  ];
}
