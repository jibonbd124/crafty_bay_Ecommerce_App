import 'package:flutter/material.dart';

import '../features/auth/presentation/screens/splash_screen.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
   Widget widget = SizedBox();
    switch (settings.name) {
      case '/':
        widget = SplashScreen();
        break;
      default:
        widget = Scaffold(
          body: Center(
            child: Text('No route defined for ${settings.name}'),
          ),
        );
    }
    return MaterialPageRoute(builder: (context) => widget);
  }
}