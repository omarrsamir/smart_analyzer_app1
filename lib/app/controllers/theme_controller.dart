import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _storage = GetStorage();

  // اسم الثيم الحالي
  final selectedTheme = 'light'.obs;

  @override
  void onInit() {
    super.onInit();
    // تحميل الثيم المحفوظ من GetStorage
    final storedTheme = _storage.read('theme') ?? 'light';
    changeTheme(storedTheme, save: false);
  }

  /// تغيير الثيم
  void changeTheme(String theme, {bool save = true}) {
    selectedTheme.value = theme;

    // تغيير الثيم مباشرة
    switch (theme) {
      case 'dark':
        Get.changeThemeMode(ThemeMode.dark);
        break;
      case 'blue_tech':
        Get.changeTheme(_blueTechTheme);
        break;
      case 'light':
      default:
        Get.changeThemeMode(ThemeMode.light);
    }

    // حفظ الاختيار
    if (save) {
      _storage.write('theme', theme);
    }
  }

  /// تعريف ثيم أزرق تقني
  final ThemeData _blueTechTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.blue[800],
    scaffoldBackgroundColor: Colors.blue[50],
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Colors.blue,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(
      secondary: Colors.blueAccent,
    ),
  );
}
