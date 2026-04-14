import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_screen.dart';
import 'create_account_screen.dart';
import 'forgot_password_screen.dart';
import 'otp_screen.dart';
import 'dashboard_screen.dart';

void main() {
  runApp(const BizzConnectApp());
}

class BizzConnectApp extends StatelessWidget {
  const BizzConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bizz Connect Lead Hub',
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),

      // First screen
      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const CreateAccountScreen(),
        '/forgot': (context) => const ForgotPasswordScreen(),
        '/otp': (context) => const OTPScreen(),
        '/dashboard': (context) => const DashboardScreen(),
      },
    );
  }
}