import 'package:flutter/material.dart';

import '../../../core/constants/app_gradients.dart';
import 'home_screen.dart';

/// Hosts bottom navigation and shared gradient background.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: isDark
            ? AppGradients.darkBackground
            : AppGradients.lightBackground,
      ),
      child: const Scaffold(
        backgroundColor: Colors.transparent,
        body: HomeScreen(),
      ),
    );
  }
}
