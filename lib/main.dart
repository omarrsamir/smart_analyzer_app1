import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// استدعاء الملفات المهمة
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/lang/en.dart';
import 'app/lang/ar.dart';

// Bindings
import 'app/bindings/initial_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة GetStorage قبل تشغيل التطبيق
  await GetStorage.init();

  runApp(const SmartAnalyzerApp());
}

class SmartAnalyzerApp extends StatelessWidget {
  const SmartAnalyzerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Analyzer App',

      // ربط الكنترولرات عبر AppBindings
      initialBinding: AppBindings(),

      // البداية تكون على Splash
      initialRoute: Routes.splash,
      getPages: AppPages.pages,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),

      translations: MyTranslations(),
      locale: const Locale('en'),
      fallbackLocale: const Locale('en'),
    );
  }
}

/// تعريف الترجمات
class MyTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en': en,
    'ar': ar,
  };
}
