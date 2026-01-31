import 'dart:io';
import 'package:flutter/foundation.dart'; // for compute
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;

import '../models/history_model.dart';
import 'history_controller.dart';

class AnalyzerController extends GetxController {
  var result = ''.obs;
  var isLoading = false.obs;
  var selectedImage = Rx<File?>(null);

  final HistoryController historyController = Get.find();

  // ================= TEXT =================
  void analyzeText(String text) async {
    if (text.isEmpty) return;

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    result.value = "${'text_length'.tr}: ${text.length}";

    isLoading.value = false;
    saveResult(type: "Text", resultText: result.value);
  }

  // ================= IMAGE PICK =================
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      selectedImage.value = File(image.path);
      result.value = '';
      analyzeImage();
    }
  }

  // ================= IMAGE ANALYZE =================
  void analyzeImage() async {
    if (selectedImage.value == null) return;

    isLoading.value = true;

    try {
      final bytes = await selectedImage.value!.readAsBytes();
      
      // Run heavy image processing in a separate isolate
      final resultData = await compute(_analyzeImageInIsolate, bytes);

      if (resultData.isEmpty) {
         result.value = 'image_error'.tr;
      } else {
         final output = resultData.map((e) {
           return "${e.key.tr} - ${e.value.toStringAsFixed(1)}%";
         }).toList();

         result.value = "${'top_colors'.tr}:\n${output.join('\n')}";
         saveResult(type: "Image", resultText: result.value);
      }

    } catch (e) {
      result.value = "${'error'.tr}: $e";
    }

    isLoading.value = false;
  }

  // ================= COLOR NAME =================
  // Instance method kept for reference or other uses, but static/outside version used for compute
  String getColorName(int r, int g, int b) {
     return _getColorNameStatic(r, g, b); // redirect to static
  }

  // ================= QR =================
  void analyzeQR(String code) {
    if (code.isEmpty) return;

    result.value = "${'qr_result'.tr}: $code";

    saveResult(type: "QR", resultText: result.value);
  }

  // ================= HISTORY =================
  void saveResult({
    required String type,
    required String resultText,
  }) {
    final model = HistoryModel(
      type: type,
      result: resultText,
      date: DateTime.now(),
    );
    historyController.addHistory(model);
  }

  void clear() {
    result.value = '';
    selectedImage.value = null;
  }
}

// Top-level function for compute()
List<MapEntry<String, double>> _analyzeImageInIsolate(List<int> bytes) {
  final image = img.decodeImage(Uint8List.fromList(bytes));

  if (image == null) {
    return [];
  }

  Map<String, int> colorCounter = {};

  // sample pixels (performance)
  for (int y = 0; y < image.height; y += 5) {
    for (int x = 0; x < image.width; x += 5) {
      final pixel = image.getPixel(x, y);

      final int r = pixel.r.toInt();
      final int g = pixel.g.toInt();
      final int b = pixel.b.toInt();

      final colorName = _getColorNameStatic(r, g, b);
      colorCounter[colorName] = (colorCounter[colorName] ?? 0) + 1;
    }
  }

  final sorted = colorCounter.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  final total = colorCounter.values.fold(0, (a, b) => a + b);

  List<MapEntry<String, double>> output = [];

  for (int i = 0; i < (sorted.length > 5 ? 5 : sorted.length); i++) {
    final name = sorted[i].key;
    final percent = (sorted[i].value / total) * 100;
    output.add(MapEntry(name, percent));
  }

  return output;
}

String _getColorNameStatic(int r, int g, int b) {
    if (r > 220 && g > 220 && b > 220) return 'white';
    if (r < 40 && g < 40 && b < 40) return 'black';
    if (r > 200 && g < 80 && b < 80) return 'red';
    if (r < 80 && g > 200 && b < 80) return 'green';
    if (r < 80 && g < 80 && b > 200) return 'blue';
    if (r > 200 && g > 200 && b < 80) return 'yellow';
    if (r > 200 && g < 80 && b > 200) return 'magenta';
    if (r < 80 && g > 200 && b > 200) return 'cyan';

    return 'unknown';
}
