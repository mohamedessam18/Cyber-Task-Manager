import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CyberTheme {
  // Cyberpunk Color Palette
  static const Color neonGreen = Color(0xFF00FF41);
  static const Color neonCyan = Color(0xFF00FFFF);
  static const Color neonPurple = Color(0xFFBF00FF);
  static const Color neonPink = Color(0xFFFF00FF);
  static const Color neonBlue = Color(0xFF0080FF);
  static const Color neonYellow = Color(0xFFFFFF00);
  static const Color neonRed = Color(0xFFFF0040);
  static const Color neonOrange = Color(0xFFFF8000);

  // Dark Background Colors
  static const Color deepBlack = Color(0xFF0A0A0F);
  static const Color darkGrey = Color(0xFF1A1A2E);
  static const Color midGrey = Color(0xFF2D2D44);
  static const Color lightGrey = Color(0xFF3D3D5C);

  // Status Colors
  static const Color todoColor = Color(0xFF00FFFF);
  static const Color inProgressColor = Color(0xFFFF8000);
  static const Color doneColor = Color(0xFF00FF41);
  static const Color highPriorityColor = Color(0xFFFF0040);
  static const Color mediumPriorityColor = Color(0xFFFFFF00);
  static const Color lowPriorityColor = Color(0xFF00FF41);

  // Gradients
  static const LinearGradient cyberGradient = LinearGradient(
    colors: [neonPurple, neonBlue, neonCyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [neonGreen, neonCyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [neonPurple, neonPink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Glow Effects
  static List<Shadow> neonGlow(Color color, {double blur = 10}) {
    return [
      Shadow(color: color.withValues(alpha: 0.8), blurRadius: blur),
      Shadow(color: color.withValues(alpha: 0.4), blurRadius: blur * 2),
    ];
  }

  static BoxShadow neonBoxShadow(Color color, {double blur = 15}) {
    return BoxShadow(
      color: color.withValues(alpha: 0.5),
      blurRadius: blur,
      spreadRadius: 2,
    );
  }

  // Typography
  static TextStyle get hackerText => GoogleFonts.shareTechMono();
  static TextStyle get cyberText => GoogleFonts.orbitron();
  static TextStyle get bodyText => GoogleFonts.robotoMono();

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: deepBlack,
      primaryColor: neonCyan,
      colorScheme: const ColorScheme.dark(
        primary: neonCyan,
        secondary: neonPurple,
        surface: darkGrey,
        error: neonRed,
        onPrimary: deepBlack,
        onSecondary: Colors.white,
        onSurface: Colors.white,
        onError: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: cyberText.copyWith(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: cyberText.copyWith(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: cyberText.copyWith(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        headlineLarge: hackerText.copyWith(
          color: neonCyan,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: hackerText.copyWith(
          color: neonGreen,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: hackerText.copyWith(
          color: Colors.white,
          fontSize: 18,
        ),
        bodyLarge: bodyText.copyWith(
          color: Colors.white70,
          fontSize: 16,
        ),
        bodyMedium: bodyText.copyWith(
          color: Colors.white60,
          fontSize: 14,
        ),
        bodySmall: bodyText.copyWith(
          color: Colors.white54,
          fontSize: 12,
        ),
        labelLarge: hackerText.copyWith(
          color: neonCyan,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: darkGrey.withValues(alpha: 0.9),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: cyberText.copyWith(
          color: neonCyan,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          shadows: neonGlow(neonCyan, blur: 8),
        ),
        iconTheme: const IconThemeData(color: neonCyan),
      ),
      cardTheme: CardThemeData(
        color: darkGrey.withValues(alpha: 0.8),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: neonCyan, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: midGrey.withValues(alpha: 0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: neonCyan, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: neonCyan.withValues(alpha: 0.5), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: neonCyan, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: neonRed, width: 1),
        ),
        labelStyle: hackerText.copyWith(color: neonCyan),
        hintStyle: bodyText.copyWith(color: Colors.white38),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonCyan.withValues(alpha: 0.2),
          foregroundColor: neonCyan,
          elevation: 8,
          shadowColor: neonCyan.withValues(alpha: 0.5),
          side: const BorderSide(color: neonCyan, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: hackerText.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: neonPurple.withValues(alpha: 0.9),
        foregroundColor: Colors.white,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: neonPink, width: 2),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: darkGrey.withValues(alpha: 0.95),
        selectedItemColor: neonCyan,
        unselectedItemColor: Colors.white38,
        selectedLabelStyle: hackerText.copyWith(fontSize: 12),
        unselectedLabelStyle: hackerText.copyWith(fontSize: 12),
        type: BottomNavigationBarType.fixed,
        elevation: 16,
      ),
      dividerTheme: DividerThemeData(
        color: neonCyan.withValues(alpha: 0.3),
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: darkGrey,
        contentTextStyle: hackerText.copyWith(color: neonGreen),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: neonGreen, width: 1),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

