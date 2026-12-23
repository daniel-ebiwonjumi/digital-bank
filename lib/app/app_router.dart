import 'dart:async';

import 'package:digital_bank/features/auth/ui/bloc/auth_bloc.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_state.dart';
import 'package:digital_bank/features/auth/ui/view/login_screen.dart';
import 'package:digital_bank/features/auth/ui/view/register_screen.dart';
import 'package:digital_bank/features/bank_transfer/bloc/bank_transfer_bloc.dart';
import 'package:digital_bank/features/bank_transfer/presentation/pages/bank_transfer_pages.dart';
import 'package:digital_bank/features/fund_account/ui/bloc/fund_account_bloc.dart';
import 'package:digital_bank/features/fund_account/ui/view/fund_account_view.dart';
import 'package:digital_bank/features/fund_account/ui/view/payment_webview.dart';
import 'package:digital_bank/features/home/home_view.dart';
import 'package:digital_bank/features/transfer/bloc/transfer_bloc.dart';
import 'package:digital_bank/features/transfer/presentation/pages/transfer_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

class AppRoutes {
  static const String home = 'home';
  static const String login = 'login';
  static const String register = 'register';
  static const String fundAccount = 'fundAccount';
  static const String checkout = 'checkout';
  static const String bankTransfer = 'bankTransfer';
  static const String transfer = 'transfer';
}

@lazySingleton
class AppRouter {
  AppRouter(
    AuthBloc authBloc,
    AuthRefreshNotifier authRefreshNotifier,
    FundAccountBloc Function() createFundAccountBloc,
    BankTransferBloc Function() createBankTransferBloc,
    TransferBloc Function() createTransferBloc,
  ) : router = GoRouter(
        initialLocation: '/',
        refreshListenable: authRefreshNotifier,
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
            builder: (context, state) => const HomeView(),
          ),
          GoRoute(
            name: AppRoutes.fundAccount,
            path: '/fund-account',
            builder: (context, state) => BlocProvider(
              create: (_) => createFundAccountBloc(),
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
                create: (_) => createBankTransferBloc(),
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
                create: (_) => createTransferBloc(),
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

  final GoRouter router;
}

@lazySingleton
class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier(AuthBloc authBloc)
    : _subscription = authBloc.stream.listen((_) {});

  final StreamSubscription<AuthState> _subscription;

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _subscription.onData((_) => notifyListeners());
  }

  @disposeMethod
  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
