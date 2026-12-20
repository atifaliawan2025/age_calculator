import 'package:get/get.dart';

import '../../data/services/age_calculator_service.dart';

class DatePickerController extends GetxController {
  DatePickerController() {
    final arg = Get.arguments;
    final today = _calculator.calendarDate(DateTime.now());
    final initial = arg is DateTime ? _calculator.calendarDate(arg) : today;
    selected.value = initial.isAfter(today) ? today : initial;
  }

  final AgeCalculatorService _calculator = Get.find();
  final selected = DateTime.now().obs;

  DateTime get lastDate => _calculator.calendarDate(DateTime.now());
  DateTime get firstDate => DateTime(1900, 1, 1);

  void onDateChanged(DateTime value) {
    if (_calculator.isFutureBirthDate(value)) return;
    selected.value = _calculator.calendarDate(value);
  }

  void confirm() {
    if (_calculator.isFutureBirthDate(selected.value)) {
      Get.snackbar('app_short_name'.tr, 'invalid_future_date'.tr);
      return;
    }
    Get.back(result: selected.value);
  }
}
