import 'package:digital_bank/app/app.dart';
import 'package:digital_bank/core/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://jugcaxhtcacigtpfjyun.supabase.co',
    publishableKey: 'sb_publishable_-WUXqL-IGTb89G7Ezarqig_V9_0sypr',
  );

  configureDependencies();

  runApp(const DigitalBank());
}
