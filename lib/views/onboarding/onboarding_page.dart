import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/routes/route_manager.dart';

const MaterialColor primaryColor = Colors.blue;
const Color buttonTextColor = Colors.white;
const Color backgroundColor = Color(0xFFF8F9FA);

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/Onboarding.png',
              fit: BoxFit.cover,
            ),
          ),

          // Foreground Content
          Directionality(
            textDirection: TextDirection.rtl, // Add RTL directionality
            child: Column(
              children: [
                // Top Section
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32.0, vertical: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center
                    ),
                  ),
                ),

                // Bottom Section
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32.0, vertical: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // QR Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary500,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, AppRouter.qrcode);

                          },
                          child: Text(
                            'سكان الكود QR',
                            style: GoogleFonts.roboto(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: primary50,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Manual Code Button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: primary500),
                            backgroundColor: primary500,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                              Navigator.pushNamed(context, AppRouter.qrcode);
                          },
                          child: Text(
                            'اكتب الكود متاعك',
                            style: GoogleFonts.roboto(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: primary50,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
