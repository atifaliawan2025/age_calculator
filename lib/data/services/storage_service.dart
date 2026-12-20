import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../repositories/profile_repository.dart';
import '../repositories/settings_repository.dart';

class StorageService {
  StorageService();

  Box<dynamic>? _profilesBox;
  Box<dynamic>? _settingsBox;

  Box<dynamic> get profilesBox {
    final box = _profilesBox;
    if (box == null || !box.isOpen) {
      throw StateError('Profiles storage is not ready.');
    }
    return box;
  }

  Box<dynamic> get settingsBox {
    final box = _settingsBox;
    if (box == null || !box.isOpen) {
      throw StateError('Settings storage is not ready.');
    }
    return box;
  }

  Future<void> init({String? path}) async {
    if (path != null) {
      Hive.init(path);
    } else {
      try {
        await Hive.initFlutter();
      } catch (_) {
        final dir = await getApplicationDocumentsDirectory();
        Hive.init(dir.path);
      }
    }

    _profilesBox = await Hive.openBox<dynamic>(ProfileRepository.boxName);
    _settingsBox = await Hive.openBox<dynamic>(SettingsRepository.boxName);
  }

  Future<void> close() async {
    await _profilesBox?.close();
    await _settingsBox?.close();
  }
}
