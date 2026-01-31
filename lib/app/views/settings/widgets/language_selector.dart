// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/settings_controller.dart';

class LanguageSelector extends StatelessWidget {
  final SettingsController controller;

  const LanguageSelector({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        ListTile(
          title: const Text('English'),
          leading: Radio<String>(
            value: 'en',
            groupValue: controller.selectedLanguage.value,
            onChanged: (value) => controller.changeLanguage(value!),
          ),
          onTap: () => controller.changeLanguage('en'),
        ),
        ListTile(
          title: const Text('العربية'),
          leading: Radio<String>(
            value: 'ar',
            groupValue: controller.selectedLanguage.value,
            onChanged: (value) => controller.changeLanguage(value!),
          ),
          onTap: () => controller.changeLanguage('ar'),
        ),
      ],
    ));
  }
}
