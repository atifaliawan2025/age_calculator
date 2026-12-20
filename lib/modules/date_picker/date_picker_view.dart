import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/utils/date_formatters.dart';
import 'date_picker_controller.dart';

class DatePickerView extends GetView<DatePickerController> {
  const DatePickerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('select_date'.tr)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Obx(
                () => Text(
                  DateFormatters.longDate(controller.selected.value),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Card(
                  child: Obx(
                    () => CalendarDatePicker(
                      key: ValueKey(controller.selected.value),
                      initialDate: controller.selected.value,
                      firstDate: controller.firstDate,
                      lastDate: controller.lastDate,
                      onDateChanged: controller.onDateChanged,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: Get.back,
                      child: Text('cancel'.tr),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: controller.confirm,
                      child: Text('confirm'.tr),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
