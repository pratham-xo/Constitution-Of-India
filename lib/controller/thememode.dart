import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class ThemeModeController extends GetxController {
  var themeMode = ThemeMode.light.obs;

  void switchTheme(bool isDark) {
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }
 bool get isDarkMode => themeMode.value == ThemeMode.dark;
  
}
