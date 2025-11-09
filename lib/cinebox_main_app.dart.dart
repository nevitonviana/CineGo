import 'package:flutter/material.dart';

import 'ui/core/themes/theme.dart';
import 'ui/home/home_screen.dart';
import 'ui/login/login_screen.dart';
import 'ui/movie_detail/movie_detail_screen.dart';
import 'ui/splash/splash._screen.dart';

final navKey = GlobalKey<NavigatorState>();

class CineBoxMainApp extends StatelessWidget {
  const CineBoxMainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineBox',
      navigatorKey: navKey,
      theme: AppTheme.theme,
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/details': (context) => const MovieDetailScreen(),
      },
    );
  }
}
