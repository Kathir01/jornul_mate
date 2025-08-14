import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RobotoFont {
  static TextStyle getAppFont({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
  }) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}
