import 'package:flutter/material.dart';

import 'ui/login/login_screen.dart';
import 'ui/splash/splash._screen.dart';

class CineBoxMainApp extends StatelessWidget {
  const CineBoxMainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineBox',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
