import 'package:flutter/material.dart';

abstract final class AppColors {
  static const maroon = Color(0xFF6B1A22);
  static const wine = Color(0xFF4A0A10);
  static const beige = Color(0xFFE6D0AE);
  static const taupe = Color(0xFFA38E75);
  static const night = Color(0xFF2A090D);
  static const nightCard = Color(0xFF4A1A21);
}

abstract final class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final surface = isDark ? AppColors.nightCard : AppColors.beige;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.maroon,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? AppColors.beige : AppColors.maroon,
      onPrimary: isDark ? AppColors.wine : AppColors.beige,
      surface: surface,
      onSurface: isDark ? AppColors.beige : AppColors.wine,
    );
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark ? AppColors.night : AppColors.taupe,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.maroon,
        foregroundColor: AppColors.beige,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: isDark ? AppColors.beige : AppColors.wine,
        foregroundColor: isDark ? AppColors.wine : AppColors.beige,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? AppColors.night : const Color(0xFFF5EBDD),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
