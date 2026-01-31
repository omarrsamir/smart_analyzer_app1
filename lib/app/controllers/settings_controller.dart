import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  final isDarkMode = false.obs;
  final selectedTheme = 'light'.obs;
  final selectedLanguage = 'en'.obs;

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void changeTheme(String theme) {
    selectedTheme.value = theme;
  }

  void changeLanguage(String langCode) {
    selectedLanguage.value = langCode;
    Get.updateLocale(Locale(langCode));
  }
}
