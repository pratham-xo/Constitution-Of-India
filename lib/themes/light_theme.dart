import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(backgroundColor: Colors.white,foregroundColor: Colors.black),
  textTheme: TextTheme(
    bodySmall: TextStyle(color:Colors.black),
    bodyMedium: TextStyle(color:Colors.black),
  )
);
