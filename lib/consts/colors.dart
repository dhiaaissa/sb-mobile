import 'package:flutter/material.dart';


// KEYS
///white color
const Color primary40 = Color(0xFFFFFFFF);

/// Primary Colors (Purple)
const Color primary50 = Color(0xFFE6E5FF);
const Color primary100 = Color(0xFFB3B1EB);
const Color primary200 = Color(0xFF9695E2);
const Color primary300 = Color(0xFF7A79D7);
const Color primary400 = Color(0xFF5E5DCC);
const Color primary500 = Color(0xFF2F2E7C);
const Color primary600 = Color(0xFF2E2E99);
const Color primary700 = Color(0xFF1F1F73);
const Color primary800 = Color(0xFF131349);
const Color primary900 = Color(0xFF0B0B2F);

/// Secondary Colors (Green/Teal)
const Color secondary50 = Color(0xFFDEF3EF);
const Color secondary100 = Color(0xFFBEE5DB);
const Color secondary200 = Color(0xFF9ED7C7);
const Color secondary300 = Color(0xFF7DC9B2);
const Color secondary400 = Color(0xFF5CBB9E);
const Color secondary500 = Color(0xFF3AAB87);
const Color secondary600 = Color(0xFF298A6E);
const Color secondary700 = Color(0xFF1E6A56);
const Color secondary800 = Color(0xFF134B3E);
const Color secondary900 = Color(0xFF082D26);

/// Tertiary Colors (Orange)
const Color tertiary50 = Color(0xFFFFF4E5);
const Color tertiary100 = Color(0xFFFFE3BF);
const Color tertiary200 = Color(0xFFFFD29A);
const Color tertiary300 = Color(0xFFFFC275);
const Color tertiary400 = Color(0xFFFFB151);
const Color tertiary500 = Color(0xFFFFA12C);
const Color tertiary600 = Color(0xFFCC811F);
const Color tertiary700 = Color(0xFF995F15);
const Color tertiary800 = Color(0xFF663E0C);




const Color pink50 = Color(0xFFF6E0E3);
const Color pink500 = Color(0xFFD86175);
const Color pink100 = Color(0xFFECA9B9);



/// Neutral Colors (Grayscale)
const Color neutral50 = Color(0xFFF7F7F7);
const Color neutral100 = Color(0xFFE3E3E3);
const Color neutral200 = Color(0xFFC7C7C7);
const Color neutral300 = Color(0xFFABABAB);
const Color neutral400 = Color(0xFF8F8F8F);
const Color neutral500 = Color(0xFF737373);
const Color neutral600 = Color(0xFF595959);
const Color neutral700 = Color(0xFF404040);
const Color neutral800 = Color(0xFF262626);
const Color neutral900 = Color(0xFF121212);

const Color orangeColor = Color(0XFFF09125);
const Color yellowColor = Color(0XFFF7E259);
const Color light_grey_color = Color(0XFFF4F4FB);
const Color pink_color = Color(0XFFEF5DA8);
const Color light_orange = Color(0XFFF6C083);
const Color light_green = Color(0XFF7EC6C3);
const Color light_green_container = Color(0XFFC6E6E5);
const Color light_purple_color = Color(0XFFC0C0E8);
const Color green_color = Color(0XFF348E0B);
const Color purple_container_color = Color(0XFFC0C0E8);
const Color very_light_green = Color(0XFFF1F9F8);
const Color  light_apricot = Color(0xFFFAD8B3);

/// Other Colors
const Color dangerColor = tertiary500; // Aligned with tertiary for error tones
const Color successColor = secondary300; // Green tones for success
const Color dividerColor = neutral300;

/// Box Shadows
const BoxShadow shadow = BoxShadow(
  color: Color(0x40000000), // 25% black
  offset: Offset(0, 4),
  blurRadius: 10,
);

const BoxShadow shadowSoft = BoxShadow(
  color: Color(0x20000000), // 12.5% black
  offset: Offset(0, 2),
  blurRadius: 6,
);

const BoxShadow shadowDark = BoxShadow(
  color: Color(0x80000000), // 50% black
  offset: Offset(0, 6),
  blurRadius: 12,
);

const BoxShadow shadow1 = BoxShadow(
  color: Color(0x1A000000), // 10% black
  offset: Offset(0, 2),
  blurRadius: 8,
);

const BoxShadow shadow2 = BoxShadow(
  color: Color(0x26000000), // 15% black
  offset: Offset(0, 4),
  blurRadius: 10,
);

const BoxShadow shadow3 = BoxShadow(
  color: Color(0x33000000), // 20% black
  offset: Offset(0, 6),
  blurRadius: 14,
);

/// Text Theme
const TextTheme appTextTheme = TextTheme(
  displayLarge: TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
    color: primary900,
  ),
  displayMedium: TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700, // Bold
    letterSpacing: 0.05,
    fontFamily: 'Roboto',
    color: primary700,
  ),
  displaySmall: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.05,
    fontFamily: 'Roboto',
    color: primary600,
  ),
  headlineMedium: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
    color: neutral800,
  ),
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600, // Semi-Bold
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
    color: neutral700,
  ),
  bodyMedium: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400, // Regular
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
    color: neutral600,
  ),
  labelSmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500, // Medium
    letterSpacing: 0.0,
    fontFamily: 'Roboto',
    color: neutral500,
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
  appBarTheme: const AppBarTheme(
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
  buttonTheme: const ButtonThemeData(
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
      borderSide: const BorderSide(color: neutral300),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: primary500),
      borderRadius: BorderRadius.circular(8),
    ),
    labelStyle: const TextStyle(
      color: neutral700,
      fontSize: 14,
    ),
  ),
);
