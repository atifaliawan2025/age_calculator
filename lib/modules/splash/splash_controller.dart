import 'package:get/get.dart';

import '../../app/bindings/initial_binding.dart';
import '../../app/routes/app_routes.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/services/notification_service.dart';
import '../../data/services/storage_service.dart';
import '../settings/settings_controller.dart';

class SplashController extends GetxController {
  final loading = true.obs;
  final error = RxnString();

  @override
  void onReady() {
    super.onReady();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      await Get.find<StorageService>().init();
      await registerPersistentDependencies();
      await Get.find<NotificationService>().init();
      final settings = Get.find<SettingsController>();
      Get.changeThemeMode(settings.themeMode.value);
      Get.updateLocale(settings.locale);
      await Get.find<NotificationService>().rescheduleAll(
        Get.find<ProfileRepository>().getAll(),
        globallyEnabled: settings.notificationsEnabled.value,
      );
      await Future<void>.delayed(const Duration(milliseconds: 1200));
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      error.value = 'storage_error'.tr;
    } finally {
      loading.value = false;
    }
  }
}
