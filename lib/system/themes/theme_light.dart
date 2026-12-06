import 'package:flutter/material.dart';

class ThemeLight {
  static const MaterialColor _baseColor = Colors.blue;

  static ThemeData get theme => ThemeData.light(useMaterial3: false).copyWith(
        appBarTheme: const AppBarTheme().copyWith(color: _baseColor),

        primaryColor: _baseColor,

        // accentColor: _baseColor,
        scaffoldBackgroundColor: _baseColor[50],
        cardColor: _baseColor[50],
        // textSelectionColor: _baseColor,
        // errorColor: _baseColor,
      );
}
