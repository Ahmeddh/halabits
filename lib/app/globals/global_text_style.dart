import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GlobalTextStyle {
  static textStyle(Color textColor, double fontSize, FontWeight fontWeight) {
    return GoogleFonts.cairo(
        color: textColor, fontSize: fontSize, fontWeight: fontWeight);
  }
}
