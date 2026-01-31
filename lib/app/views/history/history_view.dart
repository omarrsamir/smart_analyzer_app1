import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/history_controller.dart';
import 'widgets/history_list.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final HistoryController controller = Get.put(HistoryController());

    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text('history'.tr),
          actions: [
            IconButton(
              onPressed: () => _showClearConfirmation(context, controller),
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'clear_all'.tr,
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: HistoryList(controller: controller),
        ),
      ),
    );
  }

  void _showClearConfirmation(BuildContext context, HistoryController controller) {
    Get.defaultDialog(
      title: 'clear_all'.tr,
      middleText: 'clear_history_confirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.clearHistory();
        Get.back();
      },
    );
  }
}
