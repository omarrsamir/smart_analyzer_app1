import 'package:flutter/material.dart';

class AnalyzerInput extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const AnalyzerInput({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
