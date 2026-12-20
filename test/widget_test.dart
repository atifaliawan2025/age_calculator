import 'dart:io';

import 'package:age_calculator/app/theme/app_theme.dart';
import 'package:age_calculator/app/translations/app_translations.dart';
import 'package:age_calculator/data/repositories/profile_repository.dart';
import 'package:age_calculator/data/repositories/settings_repository.dart';
import 'package:age_calculator/data/services/age_calculator_service.dart';
import 'package:age_calculator/data/services/notification_service.dart';
import 'package:age_calculator/modules/home/home_controller.dart';
import 'package:age_calculator/modules/home/home_view.dart';
import 'package:age_calculator/modules/settings/settings_controller.dart';
import 'package:age_calculator/modules/settings/settings_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDir;

  setUp(() async {
    Get.testMode = true;
    Get.reset();
    tempDir = await Directory.systemTemp.createTemp('age_widget_');
    Hive.init(tempDir.path);
    final profiles = await Hive.openBox<dynamic>('profiles_${DateTime.now().microsecondsSinceEpoch}');
    final settings = await Hive.openBox<dynamic>('settings_${DateTime.now().microsecondsSinceEpoch}');
    Get.put(AgeCalculatorService(), permanent: true);
    Get.put(ProfileRepository(profiles), permanent: true);
    Get.put(SettingsRepository(settings), permanent: true);
    Get.put(NotificationService(), permanent: true);
    Get.put(SettingsController(), permanent: true);
  });

  tearDown(() async {
    await Hive.close();
    Get.reset();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  testWidgets('home screen shows calculate action', (tester) async {
    Get.put(HomeController());
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),
        theme: AppTheme.light(),
        home: const HomeView(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Calculate Age'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
  });

  testWidgets('settings screen can switch to dark mode', (tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        home: const SettingsView(),
      ),
    );
    await tester.pump();
    expect(find.text('Settings'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pump();
    expect(Get.find<SettingsController>().themeMode.value, ThemeMode.dark);
    expect(
      Get.find<SettingsRepository>().load().themeMode,
      ThemeMode.dark,
    );
  });
}
