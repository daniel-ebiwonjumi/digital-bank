// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

import '../../features/auth/data/auth_repository/auth_repository.dart' as _i203;
import '../../features/auth/data/auth_repository/auth_repository_impl.dart'
    as _i471;
import '../../features/auth/data/auth_service/supabase_auth_service.dart' as _i1060;
import '../../features/auth/ui/bloc/auth_bloc.dart' as _i918;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabaseClient);
    gh.lazySingleton<_i1060.AuthService>(
      () => _i1060.AuthService(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i203.AuthRepository>(
      () => _i471.AuthRepositoryImpl(gh<_i1060.AuthService>()),
    );
    gh.factory<_i918.AuthBloc>(
      () => _i918.AuthBloc(gh<_i203.AuthRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
