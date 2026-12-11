import 'package:flutter/material.dart';

const _green = Color(0xFF2DC76B);
const _darkGreen = Color(0xFF206641);

final appTheme = ThemeData(
  colorScheme: const ColorScheme.light(
    primary: _green,
    onPrimary: Color(0xFF103E26),
    secondary: _darkGreen,
    surface: Colors.white,
    onSurface: Color(0xFF1D1D1D),
  ),
  scaffoldBackgroundColor: const Color(0xFFEDEDED),
  inputDecorationTheme: const InputDecorationThemeData(
    filled: true,
    fillColor: Color(0xFFEDEDED),
    labelStyle: TextStyle(color: _darkGreen),
    floatingLabelBehavior: FloatingLabelBehavior.always,
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    enabledBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: _darkGreen),
    ),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: _darkGreen, width: 2),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size(232, 48),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: _darkGreen,
      side: const BorderSide(color: _darkGreen, width: 2),
      minimumSize: const Size(232, 48),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
  textTheme: const TextTheme(
    titleMedium: TextStyle(
      fontSize: 22,
      height: 1.1,
      fontWeight: FontWeight.w600,
    ),
    bodyMedium: TextStyle(fontSize: 16),
  ),
);
