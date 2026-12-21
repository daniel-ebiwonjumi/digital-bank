import 'package:digital_bank/app/app.dart';
import 'package:digital_bank/core/config/dio_config.dart';
import 'package:digital_bank/features/auth/data/auth_repository/previous_auth_repository.dart';
import 'package:digital_bank/features/auth/data/auth_service/api_auth_service.dart';
import 'package:digital_bank/features/auth/data/auth_service/auth_token_storage.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_bloc.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_event.dart';
import 'package:digital_bank/core/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Supabase.initialize(
    url: 'https://jugcaxhtcacigtpfjyun.supabase.co',
    publishableKey: 'sb_publishable_-WUXqL-IGTb89G7Ezarqig_V9_0sypr',
  );

   configureDependencies();  
  //Find out later if this is really necessary even if
  //I'm using flutter_secure_storage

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
final supabase = Supabase.instance.client;
