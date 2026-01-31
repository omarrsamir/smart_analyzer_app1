import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../routes/app_routes.dart';

class SplashController extends GetxController {
  final box = GetStorage(); // لتخزين واسترجاع بيانات المستخدم

  // استخدام onReady لتجنب مشاكل التنقل قبل بناء الواجهة
  @override
  void onReady() {
    super.onReady();
    _navigate(); // ننتظر 3 ثواني ثم نحدد الشاشة التالية
  }

  // وظيفة لتحديد الصفحة التالية بعد Splash
  void _navigate() async {
    await Future.delayed(const Duration(seconds: 5)); // تأخير 3 ثواني
    bool isLoggedIn = box.read('isLoggedIn') ?? false; // تحقق من حالة تسجيل الدخول

    if (isLoggedIn) {
      // إذا مسجل دخول → نذهب للـ Dashboard
      Get.offAllNamed(Routes.dashboard);
    } else {
      // إذا غير مسجل → نذهب لشاشة Login
      Get.offAllNamed(Routes.login);
    }
  }
}
