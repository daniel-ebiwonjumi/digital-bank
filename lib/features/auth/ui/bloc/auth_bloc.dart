import 'dart:async';
import 'package:digital_bank/features/auth/domain/repositories/auth_repository.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_event.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {

  AuthBloc(this._repository) : super(const AuthLoading()) {
    on<AuthLoginSubmitted>(_login);
    on<AuthRegisterSubmitted>(_register);
    on<AuthLogoutSubmitted>(_logout);
  }
  final AuthRepository _repository;

  Future<void> _login(
    AuthLoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _repository.signIn(email: event.email, password: event.password);
      emit(const Authenticated());
    } catch (_) {
      emit(const Unauthenticated());
    }
  }

  Future<void> _register(
    AuthRegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _repository.signUp(
        email: event.email,
        password: event.password,
        firstName: event.firstName,
        lastName: event.lastName,
      );
      emit(const Authenticated());
    } catch (_) {
      emit(const Unauthenticated());
    }
  }

  Future<void> _logout(
    AuthLogoutSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _repository.signOut();
      emit(const Unauthenticated());
    } catch (e) {
      emit(const Authenticated());
    }
  }
}
