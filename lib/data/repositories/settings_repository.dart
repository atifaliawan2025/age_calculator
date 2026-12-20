import 'package:hive/hive.dart';

import '../models/app_settings.dart';

class SettingsRepository {
  SettingsRepository(this._box);

  static const boxName = 'settings';
  static const _key = 'app_settings';

  final Box<dynamic> _box;

  AppSettings load() {
    final raw = _box.get(_key);
    if (raw is Map) {
      return AppSettings.fromMap(raw);
    }
    return AppSettings.defaults();
  }

  Future<void> save(AppSettings settings) async {
    await _box.put(_key, settings.toMap());
  }
}
