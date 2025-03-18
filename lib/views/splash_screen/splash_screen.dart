import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/utils/size_utils.dart';

import '../../view_models/user/user_view_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  bool isConnected = false;
  bool isQrScanned = true;
 void checkUserSession() async {
    if (GlobalPreferences().getToken() != null) {
      isConnected = true;
    }
    if (GlobalPreferences().getIsQrScanned() == null ||GlobalPreferences().getIsQrScanned() == false){

      isQrScanned = false;
    }
    print("is qr scanned $isQrScanned");
  }


  @override
  void initState() {
    super.initState();
    checkUserSession();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 2), () async {
      if (!isQrScanned) {
        Navigator.pushReplacementNamed(context, '/onboarding');
      } else {
        isConnected && isQrScanned
            ? Navigator.pushReplacementNamed(context, '/home')
            : Navigator.pushReplacementNamed(context, '/login');
      }

    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary40,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              width: 100.v,
              height: 100.v,
              decoration: BoxDecoration(
                color: primary50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  'assets/logo.png',
                  width: 144.v,
                  height: 144.v,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
