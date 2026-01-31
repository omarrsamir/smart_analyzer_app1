import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/settings_controller.dart';

class ThemeSelector extends StatelessWidget {
  final SettingsController controller;

  const ThemeSelector({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        SwitchListTile(
          title: const Text('Dark Mode'),
          value: controller.isDarkMode.value,
          onChanged: controller.toggleDarkMode,
        ),
        const SizedBox(height: 8),
        DropdownButton<String>(
          value: controller.selectedTheme.value,
          isExpanded: true,
          items: const [
            DropdownMenuItem(
                value: 'light', child: Text('Light')),
            DropdownMenuItem(
                value: 'dark', child: Text('Dark')),
            DropdownMenuItem(
                value: 'blue', child: Text('Blue Tech')),
          ],
          onChanged: (value) {
            if (value != null) {
              controller.changeTheme(value);
            }
          },
        ),
      ],
    ));
  }
}
