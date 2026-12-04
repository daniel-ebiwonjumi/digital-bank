import 'package:digital_bank/app/app_router.dart';
import 'package:digital_bank/features/auth/ui/view_model/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DigitalBank extends StatefulWidget {
  const DigitalBank({required this.authBloc, super.key});
  final AuthBloc authBloc;

  @override
  State<DigitalBank> createState() => _DigitalBankState(authBloc);
}

class _DigitalBankState extends State<DigitalBank> {
  
  _DigitalBankState(AuthBloc authBloc) : _appRouter = AppRouter(authBloc);

  final AppRouter _appRouter;

  @override
  void dispose()  {
    widget.authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Digital Bank',
      theme: 
        ThemeData(
        useMaterial3: true,
        // Sets the default size for standard Icon widgets across the app
        iconTheme: const IconThemeData(
          size: 40.0, 
          color: Colors.blue,
        ),
         textTheme: const TextTheme(
          // Default style for standard Text('Hello') widgets
          bodyMedium: TextStyle(fontSize: 20.0),
          // Larger body copy
          bodyLarge: TextStyle(fontSize: 18.0),
          // Titles and headings
          titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontSize: 28.0),
      ),
      navigationBarTheme: NavigationBarThemeData(
      iconTheme:   WidgetStateProperty.all(
      const IconThemeData(size: 40.0),)),),


      routerConfig: _appRouter.router,
    );
  }
}
