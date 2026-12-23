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

import '../../features/auth/data/auth_repository_impl.dart' as _i781;
import '../../features/auth/data/auth_service.dart' as _i903;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/ui/bloc/auth_bloc.dart' as _i918;
import '../../features/fund_account/data/repositories/fund_account_repository.dart'
    as _i1043;
import '../../features/fund_account/ui/bloc/fund_account_bloc.dart' as _i229;
import '../app_exceptions/api_exception.dart' as _i169;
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
    gh.factory<_i229.FundAccountBloc>(
      () => _i229.FundAccountBloc(
        repository: gh<_i1043.FundAccountRepository>(),
        maxVerifyAttempts: gh<int>(),
        verifyRetryDelay: gh<Duration>(),
        error: gh<_i169.ApiException>(),
      ),
    );
    gh.lazySingleton<_i903.SupabaseAuthService>(
      () => _i903.SupabaseAuthService(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i781.AuthRepositoryImpl(gh<_i903.SupabaseAuthService>()),
    );
    gh.factory<_i918.AuthBloc>(
      () => _i918.AuthBloc(gh<_i787.AuthRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
