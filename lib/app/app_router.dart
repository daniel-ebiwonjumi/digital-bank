import 'dart:async';

import 'package:digital_bank/features/auth/data/auth_repository/auth_repository.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_bloc.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_event.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_state.dart';
import 'package:digital_bank/features/auth/data/auth_repository/previous_auth_repository.dart';
import 'package:digital_bank/features/auth/ui/view/login_view.dart';
import 'package:digital_bank/features/auth/ui/view/register_view.dart';
import 'package:digital_bank/features/bank_transfer/bloc/bank_transfer_bloc.dart';
import 'package:digital_bank/features/bank_transfer/presentation/pages/bank_transfer_pages.dart';
import 'package:digital_bank/features/bank_transfer/repositories/bank_transfer_repository.dart';
import 'package:digital_bank/features/fund_account/ui/bloc/fund_account_bloc.dart';
import 'package:digital_bank/features/fund_account/data/repositories/fund_account_repository.dart';
import 'package:digital_bank/features/fund_account/ui/view/fund_account_view.dart';
import 'package:digital_bank/features/fund_account/ui/view/payment_webview.dart';
import 'package:digital_bank/features/home/home_view.dart';
import 'package:digital_bank/features/transfer/bloc/transfer_bloc.dart';
import 'package:digital_bank/features/transfer/presentation/pages/transfer_page.dart';
import 'package:digital_bank/features/transfer/repositories/transfer_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


class AppRoutes {
  static const String home = 'home';
  static const String login = 'login';
  static const String register = 'register';
  static const String fundAccount = 'fundAccount';
  static const String checkout = 'checkout';
  static const String bankTransfer = 'bankTransfer';
  static const String transfer = 'transfer';
}

class AppRouter {

factory AppRouter(AuthBloc authBloc) {
  final notifier = AuthRefreshNotifier(authBloc);
  return AppRouter._(authBloc, notifier);
}

  AppRouter._(this.authBloc, this._authRefreshNotifier)
    :  router = GoRouter(
      initialLocation: '/',
      refreshListenable: _authRefreshNotifier,
      routes: <RouteBase>[
        GoRoute(
          name: AppRoutes.login,
          path: '/',
          builder: (context, state) => const LoginView(),
        ),
        GoRoute(
          name: AppRoutes.register,
          path: '/register',
          builder: (context, state) => const RegisterView(),
        ),
        GoRoute(
          name: AppRoutes.home,
          path: '/home',
          builder: (context, state) => BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
            )..add(const AuthCheckRequested()),
            child: const HomeView(),
          ),
        ),
        GoRoute(
          name: AppRoutes.fundAccount,
          path: '/fund-account',
          builder: (context, state) => BlocProvider(
            create: (context) => FundAccountBloc(
              repository: context.read<FundAccountRepository>(),
            ),
            child: const FundAccountPage(),
          ),
          routes: [
            GoRoute(
              name: AppRoutes.checkout,
              path: 'checkout',
              builder: (context, state) {
                final url = state.extra as String? ?? '';
                return PaymentWebViewPage(checkoutUrl: url);
              },
            ),
          ],
        ),
        GoRoute(
          name: AppRoutes.bankTransfer,
          path: '/bank-transfer',
          builder: (context, state) {
            final extra = state.extra;
            return BlocProvider(
              create: (context) => BankTransferBloc(
                repository: context.read<BankTransferRepository>(),
              ),
              child: BankTransferPage(
                availableBalanceInNaira: extra is double ? extra : null,
              ),
            );
          },
        ),
        GoRoute(
          name: AppRoutes.transfer,
          path: '/transfer',
          builder: (context, state) {
            final extra = state.extra;
            return BlocProvider(
              create: (context) => TransferBloc(
                repository: context.read<TransferRepository>(),
              ),
              child: TransferPage(
                availableBalanceInNaira: extra is double ? extra : null,
              ),
            );
          },
        ),
      ],
      redirect: (context, state) {
        final status = authBloc.state;
        final currentLoc = state.matchedLocation;

        if (status is Unauthenticated) {
          if (currentLoc == '/register') return null;
          return currentLoc == '/' ? null : '/';
        }

        if (status is Authenticated) {
          if (currentLoc == '/' || currentLoc == '/register') {
            return '/home';
          }
        }
        return null;
      },
    );
  

  final AuthBloc authBloc;
  final AuthRefreshNotifier _authRefreshNotifier;
   final GoRouter router;

  void dispose() {
    router.dispose();
    _authRefreshNotifier.dispose();
  }
}

class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier(AuthBloc authBloc) {
    _subscription = authBloc.stream.listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}