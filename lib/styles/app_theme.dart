import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData theme = ThemeData(

    scaffoldBackgroundColor: AppColorStyle.backgroundColor,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: AppColorStyle.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}