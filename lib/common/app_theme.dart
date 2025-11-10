import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF2196F3);
  static const Color lightSecondary = Color(0xFF03DAC6);
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color lightSurface = Colors.white;
  static const Color lightError = Color(0xFFB00020);
  
  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFF90CAF9);
  static const Color darkSecondary = Color(0xFF03DAC6);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkError = Color(0xFFCF6679);

  // Section Colors - Light Mode
  static const Map<String, Color> sectionColorsLight = {
    'aktuelles': Color(0xFFFF9800), // Amber/Orange
    'glaube': Color(0xFF9C27B0), // Purple
    'menschen': Color(0xFF2196F3), // Blue
    'begegnung': Color(0xFF4CAF50), // Green
    'pfarrheim': Color(0xFF3F51B5), // Indigo
  };

  // Section Colors - Dark Mode
  static const Map<String, Color> sectionColorsDark = {
    'aktuelles': Color(0xFFFFB74D),
    'glaube': Color(0xFFBA68C8),
    'menschen': Color(0xFF64B5F6),
    'begegnung': Color(0xFF81C784),
    'pfarrheim': Color(0xFF7986CB),
  };

  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: lightPrimary,
    scaffoldBackgroundColor: lightBackground,
    colorScheme: const ColorScheme.light(
      primary: lightPrimary,
      secondary: lightSecondary,
      surface: lightSurface,
      error: lightError,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: lightPrimary,
      foregroundColor: Colors.white,
    ),
    cardTheme: const CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 4,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 6,
    ),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: darkPrimary,
    scaffoldBackgroundColor: darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: darkPrimary,
      secondary: darkSecondary,
      surface: darkSurface,
      error: darkError,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: darkSurface,
      foregroundColor: darkPrimary,
    ),
    cardTheme: const CardThemeData(
      elevation: 4,
      color: darkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 4,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 6,
    ),
  );

  // Get gradient colors based on theme mode
  static List<Color> getGradientColors(BuildContext context, String section) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorMap = isDark ? sectionColorsDark : sectionColorsLight;
    final baseColor = colorMap[section] ?? lightPrimary;
    
    if (isDark) {
      return [
        darkBackground,
        baseColor.withOpacity(0.1),
      ];
    } else {
      return [
        baseColor.withOpacity(0.1),
        Colors.white,
      ];
    }
  }

  // Get section color based on theme
  static Color getSectionColor(BuildContext context, String section) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorMap = isDark ? sectionColorsDark : sectionColorsLight;
    return colorMap[section] ?? (isDark ? darkPrimary : lightPrimary);
  }
}
