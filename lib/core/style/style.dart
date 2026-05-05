import 'package:flutter/material.dart';

import 'repo.dart';

abstract class AppStyle {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: 'Cairo',
    scaffoldBackgroundColor: StyleRepo.lightBackground,

    colorScheme: ColorScheme.light(
      primary: StyleRepo.primary,
      secondary: StyleRepo.accent,
      surface: StyleRepo.lightCard,
      error: StyleRepo.error,
      onPrimary: StyleRepo.primaryGlow,
      onSecondary: Colors.white,
      onSurface: StyleRepo.lightForeground,
      onError: Colors.white,
      onSurfaceVariant: StyleRepo.black,
      outlineVariant: StyleRepo.grey.shade50
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: StyleRepo.lightForeground,
    ),
      cardTheme:CardThemeData(
    color: StyleRepo.lightCard,
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: StyleRepo.primary,fontSize: 18,fontWeight: FontWeight.bold,height: 1.1),
       bodyMedium: TextStyle(color: StyleRepo.black,fontSize: 12,fontWeight: FontWeight.w500),
      titleLarge: TextStyle(
        color: StyleRepo.lightForeground,
        fontSize: 16,
          fontWeight: FontWeight.bold,
      ),
      titleMedium:TextStyle(
        fontWeight: FontWeight.bold,
        color: StyleRepo.black,
        fontSize: 18,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: StyleRepo.secondary,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: StyleRepo.border),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: StyleRepo.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        padding: EdgeInsets.symmetric(vertical: 14),
      ),
    ),
  );

  // 🌙 Dark Theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'Cairo',
    scaffoldBackgroundColor: StyleRepo.darkBackground,

    colorScheme: ColorScheme.dark(
      primary: StyleRepo.darkPrimary,
      secondary: StyleRepo.darkAccent,
      surface: StyleRepo.darkCard,
      error: StyleRepo.darkError,
      onPrimary: Colors.black,
      onSecondary: Colors.black,
      onSurface: StyleRepo.darkForeground,
      onError: Colors.black,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: StyleRepo.darkForeground,
    ),

    cardTheme: CardThemeData(
      color: StyleRepo.darkCard,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: StyleRepo.darkForeground),
      bodyMedium: TextStyle(color: StyleRepo.darkForeground),
      titleLarge: TextStyle(
        color: StyleRepo.darkForeground,
        fontWeight: FontWeight.bold,
      ),
      titleMedium:TextStyle(
        fontWeight: FontWeight.bold,
        color: StyleRepo.white,
        fontSize: 18,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: StyleRepo.darkCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: StyleRepo.darkPrimary,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        padding: EdgeInsets.symmetric(vertical: 14),
      ),
    ),
  );
}

