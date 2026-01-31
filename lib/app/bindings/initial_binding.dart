import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/analyzer_controller.dart';
import '../controllers/history_controller.dart';
import '../controllers/splash_controller.dart';
import '../controllers/settings_controller.dart';
import '../controllers/theme_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // الكنترولرات الدائمة طوال عمر التطبيق
    Get.put(AuthController(), permanent: true);
    Get.put(HistoryController(), permanent: true);
    Get.put(SplashController(), permanent: true);
    
    // Controllers that can be lazily loaded
    Get.lazyPut(() => AnalyzerController(), fenix: true);
    Get.lazyPut(() => SettingsController(), fenix: true);
    Get.lazyPut(() => ThemeController(), fenix: true);
  }
}
