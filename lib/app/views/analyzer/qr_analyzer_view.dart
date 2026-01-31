import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../controllers/analyzer_controller.dart';
import 'widgets/analyzer_input.dart';
import 'widgets/analyzer_action_button.dart';
import 'widgets/analyzer_result_card.dart';

class QRAnalyzerView extends StatelessWidget {
  QRAnalyzerView({super.key});

  final AnalyzerController controller = Get.find<AnalyzerController>();
  @override
  Widget build(BuildContext context) {
    // Clear result when opening the page
    controller.result.value = '';

    return Scaffold(
      appBar: AppBar(title: Text('qr_analyzer_title'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Camera Scan Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () => _openQRScanner(context),
                icon: const Icon(Icons.qr_code_scanner, size: 28),
                label: Text(
                  'Scan QR Code with Camera'.tr,
                  style: const TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Result Display
            Obx(() => controller.isLoading.value
                ? const CircularProgressIndicator()
                : AnalyzerResultCard(result: controller.result.value)),
          ],
        ),
      ),
    );
  }

  void _openQRScanner(BuildContext context) {
    Get.to(
      () => _QRScannerScreen(controller: controller),
      transition: Transition.cupertino,
    );
  }
}

// QR Scanner Screen with Camera
class _QRScannerScreen extends StatefulWidget {
  final AnalyzerController controller;

  const _QRScannerScreen({required this.controller});

  @override
  State<_QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<_QRScannerScreen> {
  MobileScannerController cameraController = MobileScannerController();
  bool isScanned = false;

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (isScanned) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;

    final barcode = barcodes.first;
    final String? code = barcode.rawValue;

    if (code != null && code.isNotEmpty) {
      isScanned = true;
      
      // Analyze the QR code
      widget.controller.analyzeQR(code);
      
      // Show success feedback
      Get.snackbar(
        'QR Code Detected'.tr,
        code,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      // Go back after a short delay
      Future.delayed(const Duration(milliseconds: 500), () {
        Get.back();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scan QR Code'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => cameraController.toggleTorch(),
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => cameraController.switchCamera(),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Camera Preview
          MobileScanner(
            controller: cameraController,
            onDetect: _onDetect,
          ),

          // Overlay with scanning frame
          CustomPaint(
            painter: _ScannerOverlay(),
            child: Container(),
          ),

          // Instructions
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Point camera at QR code'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for scanner overlay
class _ScannerOverlay extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    final cutoutSize = size.width * 0.7;
    final cutoutLeft = (size.width - cutoutSize) / 2;
    final cutoutTop = (size.height - cutoutSize) / 2;

    final cutoutPath = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(cutoutLeft, cutoutTop, cutoutSize, cutoutSize),
          const Radius.circular(16),
        ),
      );

    final backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.5)
      ..style = PaintingStyle.fill;

    final path = Path.combine(PathOperation.difference, backgroundPath, cutoutPath);
    canvas.drawPath(path, backgroundPaint);

    // Draw corner brackets
    final bracketPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final bracketLength = 30.0;

    // Top-left
    canvas.drawLine(
      Offset(cutoutLeft, cutoutTop + bracketLength),
      Offset(cutoutLeft, cutoutTop),
      bracketPaint,
    );
    canvas.drawLine(
      Offset(cutoutLeft, cutoutTop),
      Offset(cutoutLeft + bracketLength, cutoutTop),
      bracketPaint,
    );

    // Top-right
    canvas.drawLine(
      Offset(cutoutLeft + cutoutSize - bracketLength, cutoutTop),
      Offset(cutoutLeft + cutoutSize, cutoutTop),
      bracketPaint,
    );
    canvas.drawLine(
      Offset(cutoutLeft + cutoutSize, cutoutTop),
      Offset(cutoutLeft + cutoutSize, cutoutTop + bracketLength),
      bracketPaint,
    );

    // Bottom-left
    canvas.drawLine(
      Offset(cutoutLeft, cutoutTop + cutoutSize - bracketLength),
      Offset(cutoutLeft, cutoutTop + cutoutSize),
      bracketPaint,
    );
    canvas.drawLine(
      Offset(cutoutLeft, cutoutTop + cutoutSize),
      Offset(cutoutLeft + bracketLength, cutoutTop + cutoutSize),
      bracketPaint,
    );

    // Bottom-right
    canvas.drawLine(
      Offset(cutoutLeft + cutoutSize - bracketLength, cutoutTop + cutoutSize),
      Offset(cutoutLeft + cutoutSize, cutoutTop + cutoutSize),
      bracketPaint,
    );
    canvas.drawLine(
      Offset(cutoutLeft + cutoutSize, cutoutTop + cutoutSize - bracketLength),
      Offset(cutoutLeft + cutoutSize, cutoutTop + cutoutSize),
      bracketPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
