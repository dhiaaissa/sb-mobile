import 'package:flutter/material.dart';
import 'package:sabeel/views/auth/auth_page.dart';
import 'package:sabeel/views/home_page/home_view.dart';
import 'package:sabeel/views/onboarding/onboarding_page.dart';
import 'package:sabeel/views/profiling/profiling_page.dart';
import 'package:sabeel/views/qr_scanner/qr_scanner_page.dart';
import 'package:sabeel/views/splash_screen/splash_screen.dart';


class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String qrcode='/qrcode';
  static const String login='/login';
  static const String profiling = '/profiling';



  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingPage());
      case qrcode:
          return MaterialPageRoute(builder: (_) => QRScanner());
      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case profiling:
        return MaterialPageRoute(builder: (_) => MultiFormPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
