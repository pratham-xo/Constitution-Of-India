import 'package:flutter/material.dart';

ThemeData darkThemeMode = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
  ),
  textTheme: const TextTheme(
     bodySmall: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.black),
  ),
);

