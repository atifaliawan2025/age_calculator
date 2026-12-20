import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/models/age_result.dart';
import '../../data/models/profile_model.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/services/age_calculator_service.dart';
import '../../data/services/notification_service.dart';
import '../../shared/utils/date_formatters.dart';
import '../../shared/utils/id_generator.dart';
import '../settings/settings_controller.dart';

class AgeResultController extends GetxController {
  final AgeCalculatorService _calculator = Get.find();
  final ProfileRepository _profiles = Get.find();
  final NotificationService _notifications = Get.find();
  final SettingsController _settings = Get.find();

  late final String name;
  late final DateTime birthDate;
  late final AgeResult result;
  final reminderEnabled = false.obs;
  final saving = false.obs;

  @override
  void onInit() {
    final args = (Get.arguments as Map?) ?? {};
    name = (args['name'] as String?)?.trim() ?? '';
    birthDate = args['birthDate'] as DateTime;
    result = _calculator.calculate(birthDate);
    super.onInit();
  }

  Future<void> shareResult() async {
    final label = name.isEmpty ? 'Age' : name;
    await SharePlus.instance.share(
      ShareParams(
        text:
            '$label is ${result.formattedAge}.\n'
            '${'total_days'.tr}: ${result.totalDays}\n'
            '${'next_birthday'.tr}: ${DateFormatters.longDate(result.nextBirthday)} '
            '(${result.daysUntilBirthday} ${'days'.tr.toLowerCase()})',
      ),
    );
  }

  Future<void> saveProfile() async {
    saving.value = true;
    try {
      final now = DateTime.now();
      final profile = PersonProfile(
        id: newProfileId(),
        name: name.isEmpty ? 'Profile' : name,
        birthDate: birthDate,
        reminderEnabled: reminderEnabled.value,
        createdAt: now,
        updatedAt: now,
      );
      await _profiles.upsert(profile);
      if (_settings.notificationsEnabled.value && profile.reminderEnabled) {
        await _notifications.scheduleBirthdayReminder(profile);
      }
      Get.snackbar('app_short_name'.tr, 'profile_saved'.tr);
    } catch (_) {
      Get.snackbar('app_short_name'.tr, 'storage_error'.tr);
    } finally {
      saving.value = false;
    }
  }
}
