// lib/app/routes/app_pages.dart
import 'package:get/get.dart';
import '../routes/app_routes.dart';

// Views
import '../views/dashboard/dashboard_view.dart';
import '../views/history/history_view.dart';
import '../views/settings/settings_view.dart';
import '../views/analyzer/text_analyzer_view.dart';
import '../views/analyzer/image_analyzer_view.dart';
import '../views/analyzer/qr_analyzer_view.dart';
import '../views/profile/profile_view.dart';
import '../views/auth/login_view.dart';
import '../views/auth/signup_view.dart';
import '../views/splash/splash_view.dart';

// Controllers
import '../controllers/analyzer_controller.dart';
import '../controllers/history_controller.dart';

class AppPages {
  static final pages = [
    // Splash
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
    ),

    // Login
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
    ),

    // Signup
    GetPage(
      name: Routes.signup,
      page: () => const SignupView(),
    ),

    // Dashboard
    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardView(),
    ),

    // Settings
    GetPage(
      name: Routes.settings,
      page: () => const SettingsView(),
    ),

    // History
    GetPage(
      name: Routes.history,
      page: () => const HistoryView(),
      binding: BindingsBuilder(() {
        Get.put(HistoryController(), permanent: true);
      }),
    ),

    // Text Analyzer
    GetPage(
      name: Routes.analyzerText,
      page: () => TextAnalyzerView(),
      binding: BindingsBuilder(() {
        Get.put(HistoryController(), permanent: true);
        Get.put(AnalyzerController(), permanent: true);
      }),
    ),

    // Image Analyzer
    GetPage(
      name: Routes.analyzerImage,
      page: () => ImageAnalyzerView(),
      binding: BindingsBuilder(() {
        Get.put(HistoryController(), permanent: true);
        Get.put(AnalyzerController(), permanent: true);
      }),
    ),

    // QR Analyzer
    GetPage(
      name: Routes.analyzerQR,
      page: () => QRAnalyzerView(),
      binding: BindingsBuilder(() {
        Get.put(HistoryController(), permanent: true);
        Get.put(AnalyzerController(), permanent: true);
      }),
    ),

    // Profile
    GetPage(
      name: Routes.profile,
      page: () => const ProfileView(),
    ),
  ];
}
