import 'dart:io';

import 'package:age_calculator/data/models/app_settings.dart';
import 'package:age_calculator/data/repositories/settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory tempDir;
  late Box<dynamic> box;
  late SettingsRepository repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('age_settings_');
    Hive.init(tempDir.path);
    box = await Hive.openBox<dynamic>('settings_test_${DateTime.now().microsecondsSinceEpoch}');
    repository = SettingsRepository(box);
  });

  tearDown(() async {
    await box.close();
    await Hive.close();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('defaults when empty', () {
    expect(repository.load().themeMode, ThemeMode.system);
    expect(repository.load().localeCode, 'en');
    expect(repository.load().notificationsEnabled, isFalse);
  });

  test('persists theme, language and notification preference', () async {
    await repository.save(
      const AppSettings(
        themeMode: ThemeMode.dark,
        localeCode: 'es',
        notificationsEnabled: true,
      ),
    );
    final loaded = repository.load();
    expect(loaded.themeMode, ThemeMode.dark);
    expect(loaded.localeCode, 'es');
    expect(loaded.notificationsEnabled, isTrue);
  });
}
