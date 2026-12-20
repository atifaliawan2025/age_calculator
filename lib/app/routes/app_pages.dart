import 'package:get/get.dart';

import '../../modules/about/about_controller.dart';
import '../../modules/about/about_view.dart';
import '../../modules/age_result/age_result_controller.dart';
import '../../modules/age_result/age_result_view.dart';
import '../../modules/birthday/birthday_controller.dart';
import '../../modules/birthday/birthday_view.dart';
import '../../modules/date_picker/date_picker_controller.dart';
import '../../modules/date_picker/date_picker_view.dart';
import '../../modules/home/home_controller.dart';
import '../../modules/home/home_view.dart';
import '../../modules/profiles/profiles_controller.dart';
import '../../modules/profiles/profiles_view.dart';
import '../../modules/settings/legal_document_view.dart';
import '../../modules/settings/settings_view.dart';
import '../../modules/splash/splash_controller.dart';
import '../../modules/splash/splash_view.dart';
import '../../shared/utils/legal_copy.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: BindingsBuilder.put(() => SplashController()),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: BindingsBuilder.put(() => HomeController()),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.datePicker,
      page: () => const DatePickerView(),
      binding: BindingsBuilder.put(() => DatePickerController()),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.ageResult,
      page: () => const AgeResultView(),
      binding: BindingsBuilder.put(() => AgeResultController()),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.birthday,
      page: () => const BirthdayView(),
      binding: BindingsBuilder.put(() => BirthdayController()),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.profiles,
      page: () => const ProfilesView(),
      binding: BindingsBuilder.put(() => ProfilesController()),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.about,
      page: () => const AboutView(),
      binding: BindingsBuilder.put(() => AboutController()),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.privacy,
      page: () => LegalDocumentView(
        title: 'privacy_policy'.tr,
        body: LegalCopy.privacyPolicy,
      ),
    ),
    GetPage(
      name: AppRoutes.terms,
      page: () =>
          LegalDocumentView(title: 'terms'.tr, body: LegalCopy.terms),
    ),
  ];
}
