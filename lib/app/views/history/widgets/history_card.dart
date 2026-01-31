import 'package:flutter/material.dart';
import '../../../models/history_model.dart';

class HistoryCard extends StatelessWidget {
  final HistoryModel item;

  const HistoryCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: ListTile(
        leading: const Icon(Icons.analytics),
        title: Text(item.type),
        subtitle: Text(item.result),
        trailing: Text(
          "${item.date.year}-${item.date.month.toString().padLeft(2,'0')}-${item.date.day.toString().padLeft(2,'0')}",
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}
