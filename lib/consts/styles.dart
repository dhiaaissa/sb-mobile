import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyles {
  static TextStyle label_style_w4_14(Color color) {
    return GoogleFonts.roboto(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle label_style_w6_16(Color color) {
    return GoogleFonts.roboto(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle label_style_w7_18(Color color) {
    return GoogleFonts.roboto(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle label_style_w5_12(Color color) {
    return GoogleFonts.roboto(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }
}
