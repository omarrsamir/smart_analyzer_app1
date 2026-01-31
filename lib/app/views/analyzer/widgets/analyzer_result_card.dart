import 'package:flutter/material.dart';

class AnalyzerResultCard extends StatelessWidget {
  final String result;

  const AnalyzerResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(result.isEmpty ? 'Result will appear here' : result),
      ),
    );
  }
}
