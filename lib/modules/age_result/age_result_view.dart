import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/utils/date_formatters.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/stat_tile.dart';
import 'age_result_controller.dart';

class AgeResultView extends GetView<AgeResultController> {
  const AgeResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final result = controller.result;
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.name.isEmpty ? 'app_short_name'.tr : controller.name),
        actions: [
          IconButton(
            tooltip: 'share'.tr,
            onPressed: controller.shareResult,
            icon: const Icon(Icons.share_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (result.isBirthdayToday)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'birthday_today'.tr,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'years'.tr,
                    value: '${result.years}',
                    icon: Icons.cake_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'months'.tr,
                    value: '${result.months}',
                    icon: Icons.calendar_view_month,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'days'.tr,
                    value: '${result.days}',
                    icon: Icons.today,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            StatTile(
              label: 'total_days'.tr,
              value: '${result.totalDays}',
              icon: Icons.timelapse,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'total_weeks'.tr,
                    value: '${result.totalWeeks}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'total_months'.tr,
                    value: '${result.totalMonths}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            StatTile(
              label: 'total_hours'.tr,
              value: '${result.totalHours}',
              icon: Icons.schedule,
            ),
            const SizedBox(height: 12),
            StatTile(
              label: 'next_birthday'.tr,
              value:
                  '${DateFormatters.longDate(result.nextBirthday)}\n${result.daysUntilBirthday} ${'days_remaining'.tr.toLowerCase()}',
              icon: Icons.celebration_outlined,
            ),
            const SizedBox(height: 20),
            Obx(
              () => SwitchListTile(
                title: Text('reminder_on'.tr),
                value: controller.reminderEnabled.value,
                onChanged: (value) => controller.reminderEnabled.value = value,
              ),
            ),
            const SizedBox(height: 8),
            Obx(
              () => GradientButton(
                label: 'save_profile'.tr,
                icon: Icons.bookmark_add_outlined,
                onPressed: controller.saving.value
                    ? null
                    : controller.saveProfile,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: controller.shareResult,
              icon: const Icon(Icons.ios_share),
              label: Text('share'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
