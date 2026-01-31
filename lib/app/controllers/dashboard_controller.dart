import 'package:get/get.dart';
import '../routes/app_routes.dart';

class DashboardController extends GetxController {
  // Index الحالي للشاشة المحددة
  var selectedIndex = 0.obs;

  // تغيير التبويب عند الضغط على BottomNavigationBar
  void changeTab(int index) {
    selectedIndex.value = index;
  }

  // توجيه للصفحات من DashboardCard
  void goToTextAnalyzer() => Get.toNamed(Routes.analyzerText);
  void goToImageAnalyzer() => Get.toNamed(Routes.analyzerImage);
  void goToQRAnalyzer() => Get.toNamed(Routes.analyzerQR);
  void goToHistory() => Get.toNamed(Routes.history);
  void goToSettings() => Get.toNamed(Routes.settings);
  void goToProfile() => Get.toNamed(Routes.profile);

}
