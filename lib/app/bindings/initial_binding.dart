import 'package:get/get.dart';

import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/services/age_calculator_service.dart';
import '../../data/services/notification_service.dart';
import '../../data/services/storage_service.dart';
import '../../modules/settings/settings_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AgeCalculatorService(), permanent: true);
    Get.put(StorageService(), permanent: true);
    Get.put(NotificationService(), permanent: true);
  }
}

Future<void> registerPersistentDependencies() async {
  final storage = Get.find<StorageService>();
  Get.put(ProfileRepository(storage.profilesBox), permanent: true);
  Get.put(SettingsRepository(storage.settingsBox), permanent: true);
  Get.put(SettingsController(), permanent: true);
}
