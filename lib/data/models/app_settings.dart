import 'package:flutter/material.dart';

class AppSettings {
  const AppSettings({
    required this.themeMode,
    required this.localeCode,
    required this.notificationsEnabled,
  });

  final ThemeMode themeMode;
  final String localeCode;
  final bool notificationsEnabled;

  factory AppSettings.defaults() {
    return const AppSettings(
      themeMode: ThemeMode.system,
      localeCode: 'en',
      notificationsEnabled: false,
    );
  }

  AppSettings copyWith({
    ThemeMode? themeMode,
    String? localeCode,
    bool? notificationsEnabled,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'themeMode': themeMode.name,
      'localeCode': localeCode,
      'notificationsEnabled': notificationsEnabled,
    };
  }

  factory AppSettings.fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) return AppSettings.defaults();
    return AppSettings(
      themeMode: ThemeMode.values.firstWhere(
        (mode) => mode.name == map['themeMode'],
        orElse: () => ThemeMode.system,
      ),
      localeCode: map['localeCode'] as String? ?? 'en',
      notificationsEnabled: map['notificationsEnabled'] as bool? ?? false,
    );
  }
}
