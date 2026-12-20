import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/utils/date_formatters.dart';
import '../../shared/widgets/empty_state.dart';
import 'profiles_controller.dart';

class ProfilesView extends GetView<ProfilesController> {
  const ProfilesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('saved_profiles'.tr)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => controller.addOrEdit(),
        icon: const Icon(Icons.add),
        label: Text('add_profile'.tr),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.profiles.isEmpty) {
            return EmptyState(
              icon: Icons.people_outline,
              title: 'empty_profiles'.tr,
              message: 'empty_profiles_hint'.tr,
              action: FilledButton(
                onPressed: () => controller.addOrEdit(),
                child: Text('add_profile'.tr),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
            itemCount: controller.profiles.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final profile = controller.profiles[index];
              return Card(
                child: ListTile(
                  onTap: () => controller.viewAge(profile),
                  leading: CircleAvatar(
                    child: Text(
                      profile.name.isEmpty
                          ? '?'
                          : profile.name.characters.first.toUpperCase(),
                    ),
                  ),
                  title: Text(profile.name),
                  subtitle: Text(DateFormatters.mediumDate(profile.birthDate)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'edit'.tr,
                        onPressed: () => controller.addOrEdit(existing: profile),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                      IconButton(
                        tooltip: 'delete'.tr,
                        onPressed: () => controller.confirmDelete(profile),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
