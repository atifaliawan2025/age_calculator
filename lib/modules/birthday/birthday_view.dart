import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_colors.dart';
import '../../shared/utils/date_formatters.dart';
import '../../shared/widgets/empty_state.dart';
import 'birthday_controller.dart';

class BirthdayView extends GetView<BirthdayController> {
  const BirthdayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('birthday_countdown'.tr)),
      body: SafeArea(
        child: Obx(() {
          final result = controller.result.value;
          if (result == null) {
            return EmptyState(
              icon: Icons.cake_outlined,
              title: 'birthday_countdown'.tr,
              message: 'select_dob_first'.tr,
            );
          }
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (controller.profiles.isNotEmpty)
                DropdownButtonFormField(
                  initialValue:
                      controller.selected.value?.id == 'temp'
                      ? null
                      : controller.selected.value?.id,
                  hint: Text('saved_profiles'.tr),
                  items: controller.profiles
                      .map(
                        (profile) => DropdownMenuItem(
                          value: profile.id,
                          child: Text(profile.name),
                        ),
                      )
                      .toList(),
                  onChanged: (id) {
                    final profile = controller.profiles.firstWhereOrNull(
                      (item) => item.id == id,
                    );
                    if (profile != null) controller.select(profile);
                  },
                ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  gradient: AppColors.brandGradient,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  children: [
                    Text(
                      result.isBirthdayToday
                          ? 'birthday_today'.tr
                          : '${result.daysUntilBirthday}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 56,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      result.isBirthdayToday
                          ? ''
                          : 'days_remaining'.tr,
                      style: const TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      DateFormatters.longDate(result.nextBirthday),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SwitchListTile(
                title: Text('reminder_on'.tr),
                subtitle: Text('birthday_reminders'.tr),
                value: controller.reminderEnabled.value,
                onChanged: controller.toggleReminder,
              ),
              if (controller.selected.value?.id == 'temp')
                FilledButton(
                  onPressed: controller.saveTemporaryWithReminder,
                  child: Text('save_profile'.tr),
                ),
            ],
          );
        }),
      ),
    );
  }
}
