import 'package:digital_bank/app/app_router.dart';
import 'package:digital_bank/core/di/injection.dart';
import 'package:digital_bank/features/auth/ui/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DigitalBank extends StatelessWidget {
  const DigitalBank({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = getIt<AppRouter>();

    return BlocProvider.value(
      value: getIt<AuthBloc>(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Digital Bank',
        theme: _buildTheme(),
        routerConfig: appRouter.router,
      ),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      iconTheme: const IconThemeData(
        size: 40.0,
        color: Colors.blue,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(fontSize: 20.0),
        bodyLarge: TextStyle(fontSize: 18.0),
        titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(fontSize: 28.0),
      ),
      navigationBarTheme: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.all(
          const IconThemeData(size: 40.0),
        ),
      ),
    );
  }
}
