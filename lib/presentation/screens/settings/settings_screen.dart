import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_text_styles.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings_title'.tr),
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text('language'.tr, style: AppTextStyles.titleMedium),
            subtitle: Text(Get.locale?.languageCode == 'ar' ? 'العربية' : 'English'),
            leading: const Icon(Icons.language),
            onTap: () {
              if (Get.locale?.languageCode == 'ar') {
                Get.updateLocale(const Locale('en', 'US'));
              } else {
                Get.updateLocale(const Locale('ar', 'SA'));
              }
            },
          ),
          const Divider(),
          ListTile(
            title: Text('dark_mode'.tr, style: AppTextStyles.titleMedium),
            leading: const Icon(Icons.brightness_6),
            trailing: Switch(
              value: Get.isDarkMode,
              onChanged: (val) {
                Get.changeThemeMode(val ? ThemeMode.dark : ThemeMode.light);
              },
            ),
          ),
          const Divider(),
          ListTile(
            title: Text('about_app'.tr, style: AppTextStyles.titleMedium),
            leading: const Icon(Icons.info_outline),
            subtitle: Text('${'version'.tr} 1.0.0'),
          ),
        ],
      ),
    );
  }
}
