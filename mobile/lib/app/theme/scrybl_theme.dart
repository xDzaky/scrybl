import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/widgets/scrybl_animations.dart';
import 'scrybl_colors.dart';

class ScryblTheme {
  ScryblTheme._();

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ScryblColors.canvas,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ScryblColors.primary,
        primary: ScryblColors.primary,
        secondary: ScryblColors.indigo,
        surface: ScryblColors.surface,
      ),
      textTheme: GoogleFonts.interTextTheme(),
    );

    return base.copyWith(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ScryblPageTransitionsBuilder(),
          TargetPlatform.iOS: ScryblPageTransitionsBuilder(),
          TargetPlatform.windows: ScryblPageTransitionsBuilder(),
          TargetPlatform.linux: ScryblPageTransitionsBuilder(),
          TargetPlatform.macOS: ScryblPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: ScryblColors.surface,
        foregroundColor: ScryblColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ScryblColors.ink,
        ),
      ),
      cardTheme: CardThemeData(
        color: ScryblColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: ScryblColors.border),
        ),
      ),
    );
  }
}
