import 'package:flutter/material.dart';
import 'package:time_tracking/utlis/colors.dart';

class AppTheme {
  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'cairo',
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.DARK_PRIMARY),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: AppColors.LIGHT_GREY,
      titleTextStyle: TextStyle(
        color: AppColors.BLACK,
        fontSize: 28,
        fontWeight: FontWeight.w500,
      ),
    ),
    scaffoldBackgroundColor: AppColors.LIGHT_GREY,
    cardTheme: CardThemeData(color: AppColors.WHITE),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 57, color: AppColors.BLACK),
      displayMedium: TextStyle(fontSize: 45, color: AppColors.BLACK),
      displaySmall: TextStyle(fontSize: 36, color: AppColors.BLACK),
      headlineLarge: TextStyle(fontSize: 32, color: AppColors.BLACK),
      headlineMedium: TextStyle(fontSize: 18, color: AppColors.BLACK),
      headlineSmall: TextStyle(fontSize: 16, color: AppColors.BLACK),
      titleLarge: TextStyle(fontSize: 22, color: AppColors.BLACK),
      titleMedium: TextStyle(fontSize: 16, color: AppColors.BLACK),
      titleSmall: TextStyle(fontSize: 14, color: AppColors.BLACK),
      bodyLarge: TextStyle(fontSize: 16, color: AppColors.BLACK),
      bodyMedium: TextStyle(fontSize: 15, color: AppColors.BLACK),
      bodySmall: TextStyle(fontSize: 13, color: AppColors.BLACK),
      labelLarge: TextStyle(fontSize: 14, color: AppColors.BLACK),
      labelMedium: TextStyle(fontSize: 12, color: AppColors.BLACK),
      labelSmall: TextStyle(fontSize: 11, color: AppColors.BLACK),
    ),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'cairo',
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.DARK_PRIMARY,
      brightness: Brightness.dark,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: AppColors.DARK_GREY,
      titleTextStyle: TextStyle(
        color: AppColors.WHITE,
        fontSize: 28,
        fontWeight: FontWeight.w500,
      ),
    ),
    scaffoldBackgroundColor: AppColors.DARK_GREY,
    cardTheme: CardThemeData(color: AppColors.BLACK),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 57, color: AppColors.WHITE),
      displayMedium: TextStyle(fontSize: 45, color: AppColors.WHITE),
      displaySmall: TextStyle(fontSize: 36, color: AppColors.WHITE),
      headlineLarge: TextStyle(fontSize: 32, color: AppColors.WHITE),
      headlineMedium: TextStyle(fontSize: 18, color: AppColors.WHITE),
      headlineSmall: TextStyle(fontSize: 16, color: AppColors.WHITE),
      titleLarge: TextStyle(fontSize: 22, color: AppColors.WHITE),
      titleMedium: TextStyle(fontSize: 16, color: AppColors.WHITE),
      titleSmall: TextStyle(fontSize: 14, color: AppColors.WHITE),
      bodyLarge: TextStyle(fontSize: 16, color: AppColors.WHITE),
      bodyMedium: TextStyle(fontSize: 15, color: AppColors.WHITE),
      bodySmall: TextStyle(fontSize: 13, color: AppColors.WHITE),
      labelLarge: TextStyle(fontSize: 14, color: AppColors.WHITE),
      labelMedium: TextStyle(fontSize: 12, color: AppColors.WHITE),
      labelSmall: TextStyle(fontSize: 11, color: AppColors.WHITE),
    ),
  );
}
