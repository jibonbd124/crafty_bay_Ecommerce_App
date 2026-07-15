import 'package:crafty_bay/app/app_theme.dart';
import 'package:crafty_bay/app/routes.dart';
import 'package:crafty_bay/features/auth/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';


class CraftyBayApp extends StatelessWidget {
  const CraftyBayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Crafty Bay',
      home: SplashScreen(),
      initialRoute: SplashScreen.name,
      onGenerateRoute: AppRoutes.onGenerateRoute,    
      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.system,
     
     
    );
  }
}