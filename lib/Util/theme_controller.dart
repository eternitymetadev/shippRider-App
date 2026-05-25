import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'themes.dart';  // Import the themes file

class ThemeController extends GetxController {
  // RxBool for reactive theme state
  RxBool isDarkMode = false.obs;

  // Method to toggle the theme
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }

  // Method to get the current theme
  ThemeData get currentTheme => isDarkMode.value ? darkTheme : lightTheme;
}
