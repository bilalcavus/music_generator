import 'package:flutter/material.dart';
import '../screens/home/home_shell.dart';

class AppRoutes {
  static const root = '/';
}

class AppRouter {
  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.root:
        return _buildRoute(const HomeShell());
      default:
        return _buildRoute(const HomeShell());
    }
  }

  MaterialPageRoute<dynamic> _buildRoute(Widget child) {
    return MaterialPageRoute(builder: (_) => child);
  }
}
