import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'state/app_state.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const LaporJalanApp(),
    ),
  );
}

class LaporJalanApp extends StatelessWidget {
  const LaporJalanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LaporJalan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme(compact: false),
      home: const LoginScreen(),
    );
  }
}
