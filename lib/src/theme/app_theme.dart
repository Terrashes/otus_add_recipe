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
  textTheme: const TextTheme(
    titleMedium: TextStyle(
      fontSize: 22,
      height: 1.1,
      fontWeight: FontWeight.w600,
    ),
    bodyMedium: TextStyle(fontSize: 16),
  ),
);
