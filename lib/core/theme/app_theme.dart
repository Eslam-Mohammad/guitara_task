

import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {

  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    searchBarTheme: SearchBarThemeData(
      backgroundColor:  WidgetStatePropertyAll(Color(0xFFF5F5F5)),
    ),
    brightness: Brightness.light,
    primaryColor: AppColors.primaryLight,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme: ColorScheme.light(
      primary: AppColors.primaryLight,
      secondary: AppColors.secondaryBoth,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundLight,
    ),

  );

  static ThemeData darkTheme = ThemeData(
    searchBarTheme: SearchBarThemeData(
      backgroundColor:  WidgetStatePropertyAll(Color(0xFF23272b)),
    ),
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primaryDark,
      secondary: AppColors.secondaryBoth,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundDark,
    ),
  );
}



