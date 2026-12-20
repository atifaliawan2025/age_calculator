import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../data/services/age_calculator_service.dart';

class HomeController extends GetxController {
  final nameController = TextEditingController();
  final selectedDate = Rxn<DateTime>();
  final AgeCalculatorService _calculator = Get.find();

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }

  Future<void> pickDate() async {
    final result = await Get.toNamed(
      AppRoutes.datePicker,
      arguments: selectedDate.value,
    );
    if (result is DateTime) {
      selectedDate.value = result;
    }
  }

  void calculate() {
    final date = selectedDate.value;
    if (date == null) {
      Get.snackbar('app_short_name'.tr, 'select_dob_first'.tr);
      return;
    }
    if (_calculator.isFutureBirthDate(date)) {
      Get.snackbar('app_short_name'.tr, 'invalid_future_date'.tr);
      return;
    }
    Get.toNamed(
      AppRoutes.ageResult,
      arguments: {
        'name': nameController.text.trim(),
        'birthDate': date,
      },
    );
  }

  void openBirthday() {
    final date = selectedDate.value;
    if (date == null) {
      Get.toNamed(AppRoutes.birthday);
      return;
    }
    Get.toNamed(
      AppRoutes.birthday,
      arguments: {
        'name': nameController.text.trim(),
        'birthDate': date,
      },
    );
  }
}
