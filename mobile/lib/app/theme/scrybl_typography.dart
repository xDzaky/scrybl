import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'scrybl_colors.dart';

class ScryblTypography {
  ScryblTypography._();

  static TextStyle display(double size, {FontWeight weight = FontWeight.w800, Color color = ScryblColors.ink}) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: -0.02 * size,
      color: color,
    );
  }

  static TextStyle body(double size, {FontWeight weight = FontWeight.w400, Color color = ScryblColors.inkSecondary, double height = 1.45}) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }
}
