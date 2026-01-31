import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../controllers/analyzer_controller.dart';

// widgets
import 'widgets/analyzer_input.dart';
import 'widgets/analyzer_action_button.dart';
import 'widgets/analyzer_result_card.dart';

class AnalyzerView extends StatelessWidget {
  AnalyzerView({super.key});

  final AnalyzerController controller = Get.put(AnalyzerController());
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('analyzer_title'.tr),
          bottom: TabBar(
            tabs: [
              Tab(text: 'text_tab'.tr),
              Tab(text: 'image_tab'.tr),
              Tab(text: 'qr_tab'.tr),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _textAnalyzer(),
            _imageAnalyzer(),
            _qrAnalyzer(),
          ],
        ),
      ),
    );
  }

  /// -------- TEXT ANALYZER --------
  Widget _textAnalyzer() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          AnalyzerInput(
            controller: textController,
            hintText: 'text_input_hint'.tr,
          ),
          const SizedBox(height: 16),

          AnalyzerActionButton(
            text: 'analyze_button'.tr,
            onPressed: () => controller.analyzeText(textController.text),
          ),

          const SizedBox(height: 20),

          Obx(() => controller.isLoading.value
              ? const CircularProgressIndicator()
              : AnalyzerResultCard(result: controller.result.value)),
        ],
      ),
    );
  }

  /// -------- IMAGE ANALYZER --------
  Widget _imageAnalyzer() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Obx(() => controller.selectedImage.value != null
              ? Image.file(
            controller.selectedImage.value!,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          )
              : Center(
            child: Text('no_image'.tr),
          )),

          const SizedBox(height: 16),

          AnalyzerActionButton(
            text: 'pick_image'.tr,
            onPressed: controller.pickImage,
          ),

          const SizedBox(height: 20),

          Obx(() => controller.isLoading.value
              ? const CircularProgressIndicator()
              : AnalyzerResultCard(result: controller.result.value)),
        ],
      ),
    );
  }

  /// -------- QR ANALYZER --------
  Widget _qrAnalyzer() {
    return MobileScanner(
      onDetect: (capture) {
        for (final barcode in capture.barcodes) {
          final String? code = barcode.rawValue;
          if (code != null) {
            controller.analyzeQR(code);
          }
        }
      },
    );
  }
}
