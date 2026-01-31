import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  var isDark = false.obs;
  var isBlue = false.obs;

  ThemeData get currentTheme {
    if (isBlue.value) {
      return ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.blue[50],
      );
    } else if (isDark.value) {
      return ThemeData.dark();
    } else {
      return ThemeData.light();
    }
  }

  void changeToDark() => isDark.value = true;
  void changeToLight() => isDark.value = false;
  void changeToBlue() {
    isBlue.value = true;
    isDark.value = false;
  }

  void resetBlue() => isBlue.value = false;
}
