import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/app_settings.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/services/notification_service.dart';

class SettingsController extends GetxController {
  SettingsRepository get _settingsRepository => Get.find();
  ProfileRepository get _profileRepository => Get.find();
  NotificationService get _notificationService => Get.find();

  final themeMode = ThemeMode.system.obs;
  final localeCode = 'en'.obs;
  final notificationsEnabled = false.obs;

  static const languages = {
    'en': Locale('en', 'US'),
    'es': Locale('es', 'ES'),
    'fr': Locale('fr', 'FR'),
    'hi': Locale('hi', 'IN'),
  };

  @override
  void onInit() {
    final saved = _settingsRepository.load();
    themeMode.value = saved.themeMode;
    localeCode.value = saved.localeCode;
    notificationsEnabled.value = saved.notificationsEnabled;
    super.onInit();
  }

  Locale get locale => languages[localeCode.value] ?? const Locale('en', 'US');

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode;
    Get.changeThemeMode(mode);
    await _persist();
  }

  Future<void> setLocale(String code) async {
    localeCode.value = code;
    Get.updateLocale(languages[code] ?? const Locale('en', 'US'));
    await _persist();
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    if (enabled) {
      final granted = await _notificationService.requestPermission();
      if (!granted) {
        notificationsEnabled.value = false;
        Get.snackbar('notifications'.tr, 'Permission was not granted.');
        return;
      }
    }
    notificationsEnabled.value = enabled;
    await _persist();
    await _notificationService.rescheduleAll(
      _profileRepository.getAll(),
      globallyEnabled: enabled,
    );
  }

  Future<void> _persist() async {
    await _settingsRepository.save(
      AppSettings(
        themeMode: themeMode.value,
        localeCode: localeCode.value,
        notificationsEnabled: notificationsEnabled.value,
      ),
    );
  }
}
