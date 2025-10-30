import 'package:flutter/material.dart';

import '../movies/movies_sreen.dart';
import 'widgets/home_bottom_nav_bar_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: Duration(milliseconds: 400),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        child: MoviesSreen(),
      ),
      bottomNavigationBar: HomeBottomNavBar(),
    );
  }
}
