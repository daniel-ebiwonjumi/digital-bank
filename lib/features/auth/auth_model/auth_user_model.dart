import 'package:equatable/equatable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthUserModel extends Equatable {
  final String id;
  final String? email;
  final String? phone;

  const AuthUserModel({
    required this.id,
    this.email,
    this.phone,
  });

  factory AuthUserModel.fromSupabase(User user) {
    return AuthUserModel(
      id: user.id,
      email: user.email,
      phone: user.phone,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    phone,
  ];
}
