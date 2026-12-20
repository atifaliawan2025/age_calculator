import 'package:hive/hive.dart';

import '../models/profile_model.dart';

class ProfileRepository {
  ProfileRepository(this._box);

  static const boxName = 'profiles';

  final Box<dynamic> _box;

  List<PersonProfile> getAll() {
    final profiles = _box.values
        .whereType<Map>()
        .map(PersonProfile.fromMap)
        .toList();
    profiles.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return profiles;
  }

  PersonProfile? getById(String id) {
    final raw = _box.get(id);
    if (raw is Map) {
      return PersonProfile.fromMap(raw);
    }
    return null;
  }

  Future<void> upsert(PersonProfile profile) async {
    await _box.put(profile.id, profile.toMap());
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
