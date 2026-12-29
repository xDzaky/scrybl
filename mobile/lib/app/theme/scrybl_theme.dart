import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/widgets/scrybl_animations.dart';
import 'scrybl_colors.dart';

class ScryblTheme {
  ScryblTheme._();

  static ThemeData light({Color accentColor = ScryblColors.primary}) {
    final secondaryColor = Color.lerp(accentColor, ScryblColors.indigo, 0.45) ?? ScryblColors.indigo;

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ScryblColors.canvas,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentColor,
        primary: accentColor,
        secondary: secondaryColor,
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
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(backgroundColor: accentColor),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return null;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return accentColor;
          return null;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return accentColor;
          return null;
        }),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: accentColor),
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
