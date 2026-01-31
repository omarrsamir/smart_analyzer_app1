import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/dashboard_controller.dart';
import 'widgets/dashboard_card.dart';
import '../../routes/app_routes.dart'; 

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدام lazyPut لتجنب إعادة إنشاء الكنترولر إذا كان موجود
    Get.put(DashboardController(), permanent: true);

    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text('dashboard'.tr)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              DashboardCard(
                title: 'text_analyzer'.tr,
                icon: Icons.text_snippet,
                route: Routes.analyzerText,
              ),
              DashboardCard(
                title: 'image_analyzer'.tr,
                icon: Icons.image,
                route: Routes.analyzerImage,
              ),
              DashboardCard(
                title: 'qr_analyzer'.tr,
                icon: Icons.qr_code,
                route: Routes.analyzerQR,
              ),
              DashboardCard(
                title: 'history'.tr,
                icon: Icons.history,
                route: Routes.history,
              ),

              DashboardCard(
                title: 'settings'.tr,
                icon: Icons.settings,
                route: Routes.settings,
              ),
              DashboardCard(
                title: 'profile'.tr,
                icon: Icons.person,
                route: Routes.profile,
              ),
            ],
          ),
        ),

      ),
    );
  }
}
