import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/main_navigation.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const FinanceMateApp());
}

class FinanceMateApp extends StatelessWidget {
  const FinanceMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinanceMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,     
      darkTheme: AppTheme.darkTheme,  
      themeMode: ThemeMode.light,     
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const MainNavigation(),
      },
    );
  }
}