import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/analyzer_controller.dart';
import 'widgets/analyzer_action_button.dart';
import 'widgets/analyzer_result_card.dart';

class ImageAnalyzerView extends StatelessWidget {
  ImageAnalyzerView({super.key});

  final AnalyzerController controller = Get.find<AnalyzerController>();

  @override
  Widget build(BuildContext context) {
    // تفريغ النتائج عند فتح الصفحة
    controller.clear();

    return Scaffold(
      appBar: AppBar(title: Text('image_analyzer_title'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // عرض الصورة المرفوعة أو رسالة لا توجد صورة
            Obx(() {
              if (controller.selectedImage.value != null) {
                return Image.file(
                  controller.selectedImage.value!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              }
              return Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text('no_image'.tr),
                ),
              );
            }),

            const SizedBox(height: 16),

            // زر رفع الصورة وتحليلها مباشرة
            AnalyzerActionButton(
              text: 'pick_analyze_image'.tr,
              onPressed: controller.pickImage,
            ),

            const SizedBox(height: 16),

            // عرض النتيجة أو مؤشر التحميل
            Obx(() {
              if (controller.isLoading.value) {
                return const CircularProgressIndicator();
              } else if (controller.result.value.isNotEmpty) {
                return AnalyzerResultCard(result: controller.result.value);
              } else {
                return const SizedBox.shrink();
              }
            }),
          ],
        ),
      ),
    );
  }
}
