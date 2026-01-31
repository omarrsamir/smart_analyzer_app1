import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {

    final SettingsController settingsController = Get.find<SettingsController>();

    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text('settings'.tr)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Language Section
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                   padding: const EdgeInsets.all(16),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                           const Icon(Icons.language),
                           const SizedBox(width: 8),
                           Text('language'.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                         ],
                       ),
                       const SizedBox(height: 16),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           _buildLanguageButton(
                             context, 
                             'English', 
                             'en', 
                             settingsController.selectedLanguage.value == 'en',
                             () => settingsController.changeLanguage('en')
                           ),
                           const SizedBox(width: 16),
                           _buildLanguageButton(
                             context, 
                             'العربية', 
                             'ar', 
                             settingsController.selectedLanguage.value == 'ar',
                             () => settingsController.changeLanguage('ar')
                           ),
                         ],
                       ),
                     ],
                   ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Appearance Section
              Card(
                 elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.dark_mode_outlined),
                      title: Text('Dark Mode'.tr), // Need translation or use English for now
                      trailing: Switch(
                        value: settingsController.isDarkMode.value,
                        onChanged: (value) => settingsController.toggleDarkMode(value),
                        activeColor: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }

  Widget _buildLanguageButton(BuildContext context, String label, String code, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.black),
          boxShadow: isSelected 
            ? [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4, offset: const Offset(0, 2))]
            : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
             fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
