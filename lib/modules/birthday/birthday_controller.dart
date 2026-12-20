import 'package:get/get.dart';

import '../../data/models/age_result.dart';
import '../../data/models/profile_model.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/services/age_calculator_service.dart';
import '../../data/services/notification_service.dart';
import '../../shared/utils/id_generator.dart';
import '../settings/settings_controller.dart';

class BirthdayController extends GetxController {
  final AgeCalculatorService _calculator = Get.find();
  final ProfileRepository _profiles = Get.find();
  final NotificationService _notifications = Get.find();
  final SettingsController _settings = Get.find();

  final profiles = <PersonProfile>[].obs;
  final selected = Rxn<PersonProfile>();
  final result = Rxn<AgeResult>();
  final reminderEnabled = false.obs;

  @override
  void onInit() {
    profiles.assignAll(_profiles.getAll());
    final args = Get.arguments;
    if (args is Map && args['birthDate'] is DateTime) {
      final birthDate = args['birthDate'] as DateTime;
      final name = (args['name'] as String?) ?? '';
      final temp = PersonProfile(
        id: 'temp',
        name: name,
        birthDate: birthDate,
        reminderEnabled: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      selected.value = temp;
      result.value = _calculator.calculate(birthDate);
    } else if (profiles.isNotEmpty) {
      select(profiles.first);
    }
    super.onInit();
  }

  void select(PersonProfile profile) {
    selected.value = profile;
    result.value = _calculator.calculate(profile.birthDate);
    reminderEnabled.value = profile.reminderEnabled;
  }

  Future<void> toggleReminder(bool enabled) async {
    reminderEnabled.value = enabled;
    final profile = selected.value;
    if (profile == null || profile.id == 'temp') {
      if (enabled && !_settings.notificationsEnabled.value) {
        await _settings.setNotificationsEnabled(true);
      }
      return;
    }
    if (enabled && !_settings.notificationsEnabled.value) {
      await _settings.setNotificationsEnabled(true);
    }
    final updated = profile.copyWith(
      reminderEnabled: enabled,
      updatedAt: DateTime.now(),
    );
    await _profiles.upsert(updated);
    selected.value = updated;
    if (enabled && _settings.notificationsEnabled.value) {
      await _notifications.scheduleBirthdayReminder(updated);
    } else {
      await _notifications.cancelBirthdayReminder(updated.id);
    }
  }

  Future<void> saveTemporaryWithReminder() async {
    final profile = selected.value;
    if (profile == null || profile.id != 'temp') return;
    final now = DateTime.now();
    final saved = PersonProfile(
      id: newProfileId(),
      name: profile.name.isEmpty ? 'Profile' : profile.name,
      birthDate: profile.birthDate,
      reminderEnabled: reminderEnabled.value,
      createdAt: now,
      updatedAt: now,
    );
    await _profiles.upsert(saved);
    if (saved.reminderEnabled) {
      if (!_settings.notificationsEnabled.value) {
        await _settings.setNotificationsEnabled(true);
      }
      await _notifications.scheduleBirthdayReminder(saved);
    }
    selected.value = saved;
    profiles.assignAll(_profiles.getAll());
    Get.snackbar('app_short_name'.tr, 'profile_saved'.tr);
  }
}
