import 'dart:io';

import 'package:age_calculator/data/models/profile_model.dart';
import 'package:age_calculator/data/repositories/profile_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory tempDir;
  late Box<dynamic> box;
  late ProfileRepository repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('age_profiles_');
    Hive.init(tempDir.path);
    box = await Hive.openBox<dynamic>('profiles_test_${DateTime.now().microsecondsSinceEpoch}');
    repository = ProfileRepository(box);
  });

  tearDown(() async {
    await box.close();
    await Hive.close();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('starts empty', () {
    expect(repository.getAll(), isEmpty);
  });

  test('saves, updates and deletes profiles', () async {
    final now = DateTime(2026, 1, 1);
    final profile = PersonProfile(
      id: '1',
      name: 'Ada',
      birthDate: DateTime(1990, 5, 10),
      reminderEnabled: true,
      createdAt: now,
      updatedAt: now,
    );
    await repository.upsert(profile);
    expect(repository.getAll().single.name, 'Ada');

    await repository.upsert(profile.copyWith(name: 'Ada Lovelace', updatedAt: now.add(const Duration(days: 1))));
    expect(repository.getById('1')?.name, 'Ada Lovelace');

    await repository.delete('1');
    expect(repository.getAll(), isEmpty);
  });

  test('survives reopening the box', () async {
    await repository.upsert(
      PersonProfile(
        id: 'keep',
        name: 'Kept',
        birthDate: DateTime(2001, 2, 2),
        reminderEnabled: false,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      ),
    );
    final name = box.name;
    await box.close();
    final reopened = await Hive.openBox<dynamic>(name);
    final again = ProfileRepository(reopened);
    expect(again.getById('keep')?.name, 'Kept');
    await reopened.close();
  });
}
