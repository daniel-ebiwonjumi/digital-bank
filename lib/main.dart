import 'package:digital_bank/app/app.dart';
import 'package:digital_bank/core/dio_config.dart';
import 'package:digital_bank/features/auth/data/auth_repository.dart';
import 'package:digital_bank/features/auth/data/auth_service.dart';
import 'package:digital_bank/features/auth/data/auth_token_storage.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_bloc.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_event.dart';
import 'package:digital_bank/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
   configureDependencies();  
  //Find out later if this is really necessary even if
  //I'm using flutter_secure_storage
  WidgetsFlutterBinding.ensureInitialized();
  //Auth feature
  final authTokenStorage = AuthTokenStorage();
  final dioConfig = DioConfig(authTokenStorage);
  final dio = dioConfig.dio;
  final authService = AuthService(dio);
  final authRepository = AuthRepository(
    authService: authService,
    authTokenStorage: authTokenStorage,
  );
  final authBloc = AuthBloc(authRepository: authRepository)
    ..add(const AuthCheckRequested());

  //Home feature

  runApp(
    BlocProvider.value(
    value: authBloc,

      child: DigitalBank(authBloc: authBloc),
    ),
  );
}
