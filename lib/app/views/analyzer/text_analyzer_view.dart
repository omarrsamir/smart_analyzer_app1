import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/analyzer_controller.dart';
import 'widgets/analyzer_input.dart';
import 'widgets/analyzer_action_button.dart';
import 'widgets/analyzer_result_card.dart';

class TextAnalyzerView extends StatelessWidget {
  TextAnalyzerView({super.key});

  final AnalyzerController controller = Get.find<AnalyzerController>();
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // تفريغ النتيجة عند فتح الصفحة
    controller.result.value = '';
    textController.clear();

    return Scaffold(
      appBar: AppBar(title: Text('text_analyzer_title'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AnalyzerInput(
              controller: textController,
              hintText: 'text_input_hint'.tr,
            ),

            const SizedBox(height: 16),

            AnalyzerActionButton(
              text: 'analyze_text_button'.tr,
              onPressed: () {
                if (textController.text.isNotEmpty) {
                  controller.analyzeText(textController.text);
                }
              },
            ),

            const SizedBox(height: 16),

            Obx(() => controller.isLoading.value
                ? const CircularProgressIndicator()
                : AnalyzerResultCard(result: controller.result.value)),
          ],
        ),
      ),
    );
  }
}
