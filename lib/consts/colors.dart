import 'package:flutter/material.dart';

// URLS
const baseUrl = "";

// KEYS

/// Primary Colors
const Color primary40 = Color(0xFFFFFFFF);
const Color primary50 = Color(0xFFE2E3FF);
const Color primary100 = Color(0xFFC3C4FF);
const Color primary200 = Color(0xFFA5A6FF);
const Color primary300 = Color(0xFF8586FF);
const Color primary400 = Color(0xFF6768FF);
const Color primary500 = Color(0xFF4C4DF4);
const Color primary600 = Color(0xFF2E30F0);
const Color primary700 = Color(0xFF0F13EA);
const Color primary800 = Color(0xFF0000D4);
const Color primary900 = Color(0xFF0000A6);

/// Secondary Colors
const Color secondary50 = Color(0xFFFFF7E2);
const Color secondary100 = Color(0xFFFFECCC);
const Color secondary200 = Color(0xFFFFD9AA);
const Color secondary300 = Color(0xFFFFC488);
const Color secondary400 = Color(0xFFFFB065);
const Color secondary500 = Color(0xFFFF9B42);
const Color secondary600 = Color(0xFFFF8622);
const Color secondary700 = Color(0xFFEA7400);
const Color secondary800 = Color(0xFFB55C00);
const Color secondary900 = Color(0xFF7A3F00);

/// Tertiary Colors
const Color tertiary50 = Color(0xFFFDEAF1);
const Color tertiary100 = Color(0xFFFBD4E3);
const Color tertiary200 = Color(0xFFF9BFD5);
const Color tertiary300 = Color(0xFFF7AAC7);
const Color tertiary400 = Color(0xFFF496B9);
const Color tertiary500 = Color(0xFFF182AA);
const Color tertiary600 = Color(0xFFEF6C9C);
const Color tertiary700 = Color(0xFFE94D85);
const Color tertiary800 = Color(0xFFBF3870);
const Color tertiary900 = Color(0xFF8A2954);

/// Neutral Colors
const Color neutral50 = Color(0xFFF5F5F5);
const Color neutral100 = Color(0xFFE1E1E1);
const Color neutral200 = Color(0xFFC7C7C7);
const Color neutral300 = Color(0xFFABABAB);
const Color neutral400 = Color(0xFF8F8F8F);
const Color neutral500 = Color(0xFF737373);
const Color neutral600 = Color(0xFF595959);
const Color neutral700 = Color(0xFF404040);
const Color neutral800 = Color(0xFF262626);
const Color neutral900 = Color(0xFF000000);

/// Other Colors
const Color dangerColor = tertiary500; // Aligned with tertiary for red tones
const Color successColor = secondary300; // Green tones for success
const Color dividerColor = neutral300;

/// Box Shadows
final BoxShadow shadow = BoxShadow(
  color: Color(0x40000000), // 25% black
  offset: Offset(0, 4),
  blurRadius: 10,
);

final BoxShadow shadowSoft = BoxShadow(
  color: Color(0x20000000), // 12.5% black
  offset: Offset(0, 2),
  blurRadius: 6,
);

final BoxShadow shadowDark = BoxShadow(
  color: Color(0x80000000), // 50% black
  offset: Offset(0, 6),
  blurRadius: 12,
);

final BoxShadow shadow1 = BoxShadow(
  color: Color(0x1A000000), // 10% black
  offset: Offset(0, 2),
  blurRadius: 8,
);

final BoxShadow shadow2 = BoxShadow(
  color: Color(0x26000000), // 15% black
  offset: Offset(0, 4),
  blurRadius: 10,
);

final BoxShadow shadow3 = BoxShadow(
  color: Color(0x33000000), // 20% black
  offset: Offset(0, 6),
  blurRadius: 14,
);

/// Text Theme
final TextTheme appTextTheme = TextTheme(
  displayLarge: TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
  ),
  displayMedium: TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700, // Bold
    letterSpacing: 0.05, // 5% spacing
    fontFamily: 'Roboto',
  ),
  displaySmall: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.05, // 5% spacing
    fontFamily: 'Roboto',
  ),
  headlineMedium: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
  ),
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
  ),
  bodyMedium: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400, // Regular
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
  ),
  labelSmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500, // Medium
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
  ),
);


/// Input Decoration for OTP Fields
InputDecoration otpInputDecoration = InputDecoration(
  contentPadding: const EdgeInsets.symmetric(vertical: 5),
  enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: primary500.withOpacity(0.10)),
    borderRadius: BorderRadius.circular(10.0),
  ),
  focusedBorder: const OutlineInputBorder(),
);

/// Theme Data
final ThemeData appTheme = ThemeData(
  primaryColor: primary500,
  scaffoldBackgroundColor: neutral50,
  appBarTheme: AppBarTheme(
    backgroundColor: primary500,
    titleTextStyle: TextStyle(
      color: neutral50,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(
      color: neutral50,
    ),
  ),
  textTheme: appTextTheme,
  buttonTheme: ButtonThemeData(
    buttonColor: primary500,
    textTheme: ButtonTextTheme.primary,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primary500,
      foregroundColor: neutral50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: neutral100,
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: neutral300),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: primary500),
      borderRadius: BorderRadius.circular(8),
    ),
    labelStyle: TextStyle(
      color: neutral700,
      fontSize: 14,
    ),
  ),
);
