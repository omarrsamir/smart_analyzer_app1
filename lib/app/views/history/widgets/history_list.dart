import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/history_controller.dart';
import 'history_card.dart';

class HistoryList extends StatelessWidget {
  final HistoryController controller;

  const HistoryList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.historyList.isEmpty) {
        return const Center(child: Text('No History Found'));
      }

      return ListView.builder(
        itemCount: controller.historyList.length,
        itemBuilder: (context, index) {
          final item = controller.historyList[index];
          return HistoryCard(item: item);
        },
      );
    });
  }
}
