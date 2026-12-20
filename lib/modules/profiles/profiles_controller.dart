import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../data/models/profile_model.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/services/age_calculator_service.dart';
import '../../data/services/notification_service.dart';
import '../../shared/utils/id_generator.dart';
import '../settings/settings_controller.dart';

class ProfilesController extends GetxController {
  final ProfileRepository _repository = Get.find();
  final NotificationService _notifications = Get.find();
  final AgeCalculatorService _calculator = Get.find();
  final SettingsController _settings = Get.find();

  final profiles = <PersonProfile>[].obs;
  final loading = false.obs;

  @override
  void onInit() {
    refreshProfiles();
    super.onInit();
  }

  @override
  void onReady() {
    refreshProfiles();
    super.onReady();
  }

  void refreshProfiles() {
    try {
      profiles.assignAll(_repository.getAll());
    } catch (_) {
      Get.snackbar('app_short_name'.tr, 'storage_error'.tr);
    }
  }

  void viewAge(PersonProfile profile) {
    Get.toNamed(
      AppRoutes.ageResult,
      arguments: {'name': profile.name, 'birthDate': profile.birthDate},
    );
  }

  Future<void> addOrEdit({PersonProfile? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    DateTime? date = existing?.birthDate;
    var reminder = existing?.reminderEnabled ?? false;

    final saved = await Get.dialog<bool>(
      AlertDialog(
        title: Text(existing == null ? 'add_profile'.tr : 'edit'.tr),
        content: StatefulBuilder(
          builder: (context, setState) {
            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(labelText: 'your_name'.tr),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('date_of_birth'.tr),
                    subtitle: Text(
                      date == null ? 'select_date'.tr : date.toString().split(' ').first,
                    ),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: date ?? DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null &&
                          !_calculator.isFutureBirthDate(picked)) {
                        setState(() => date = picked);
                      }
                    },
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('reminder_on'.tr),
                    value: reminder,
                    onChanged: (value) => setState(() => reminder = value),
                  ),
                ],
              ),
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('cancel'.tr),
          ),
          FilledButton(
            onPressed: () => Get.back(result: true),
            child: Text('save'.tr),
          ),
        ],
      ),
    );

    if (saved != true || date == null) {
      nameController.dispose();
      return;
    }
    if (_calculator.isFutureBirthDate(date!)) {
      Get.snackbar('app_short_name'.tr, 'invalid_future_date'.tr);
      nameController.dispose();
      return;
    }

    final now = DateTime.now();
    final profile = PersonProfile(
      id: existing?.id ?? newProfileId(),
      name: nameController.text.trim().isEmpty
          ? 'Profile'
          : nameController.text.trim(),
      birthDate: date!,
      reminderEnabled: reminder,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );
    nameController.dispose();

    try {
      await _repository.upsert(profile);
      if (profile.reminderEnabled) {
        if (!_settings.notificationsEnabled.value) {
          await _settings.setNotificationsEnabled(true);
        }
        await _notifications.scheduleBirthdayReminder(profile);
      } else {
        await _notifications.cancelBirthdayReminder(profile.id);
      }
      refreshProfiles();
      Get.snackbar('app_short_name'.tr, 'profile_saved'.tr);
    } catch (_) {
      Get.snackbar('app_short_name'.tr, 'storage_error'.tr);
    }
  }

  Future<void> confirmDelete(PersonProfile profile) async {
    final ok = await Get.dialog<bool>(
      AlertDialog(
        title: Text('delete_profile_title'.tr),
        content: Text('delete_profile_body'.tr),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('cancel'.tr),
          ),
          FilledButton(
            onPressed: () => Get.back(result: true),
            child: Text('delete'.tr),
          ),
        ],
      ),
    );
    if (ok == true) {
      await deleteProfile(profile);
    }
  }

  Future<void> deleteProfile(PersonProfile profile) async {
    try {
      await _notifications.cancelBirthdayReminder(profile.id);
      await _repository.delete(profile.id);
      refreshProfiles();
      Get.snackbar('app_short_name'.tr, 'profile_deleted'.tr);
    } catch (_) {
      Get.snackbar('app_short_name'.tr, 'storage_error'.tr);
    }
  }
}
