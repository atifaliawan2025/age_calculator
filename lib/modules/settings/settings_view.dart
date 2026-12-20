import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('appearance'.tr, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Obx(
            () => SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text('light_mode'.tr),
                  icon: const Icon(Icons.light_mode_outlined),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text('dark_mode'.tr),
                  icon: const Icon(Icons.dark_mode_outlined),
                ),
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text('system_mode'.tr),
                  icon: const Icon(Icons.brightness_auto),
                ),
              ],
              selected: {controller.themeMode.value},
              onSelectionChanged: (value) =>
                  controller.setThemeMode(value.first),
            ),
          ),
          const SizedBox(height: 24),
          Text('language'.tr, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Obx(
            () => DropdownButtonFormField<String>(
              initialValue: controller.localeCode.value,
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'es', child: Text('Español')),
                DropdownMenuItem(value: 'fr', child: Text('Français')),
                DropdownMenuItem(value: 'hi', child: Text('हिन्दी')),
              ],
              onChanged: (code) {
                if (code != null) controller.setLocale(code);
              },
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'notifications'.tr,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Obx(
            () => SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('birthday_reminders'.tr),
              value: controller.notificationsEnabled.value,
              onChanged: controller.setNotificationsEnabled,
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text('privacy_policy'.tr),
            onTap: () => Get.toNamed(AppRoutes.privacy),
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: Text('terms'.tr),
            onTap: () => Get.toNamed(AppRoutes.terms),
          ),
        ],
      ),
    );
  }
}
