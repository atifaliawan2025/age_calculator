import 'package:age_calculator/data/services/age_calculator_service.dart';
import 'package:age_calculator/data/services/notification_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('notification ids are stable and non-negative', () {
    const id = 'profile-42';
    expect(NotificationService.notificationIdFor(id), NotificationService.notificationIdFor(id));
    expect(NotificationService.notificationIdFor(id), greaterThanOrEqualTo(0));
    expect(
      NotificationService.notificationIdFor('a') !=
          NotificationService.notificationIdFor('b'),
      isTrue,
    );
  });

  test('scheduled birthday date for Feb 29 uses Feb 28 outside leap years', () {
    final next = AgeCalculatorService().nextBirthday(
      DateTime(2012, 2, 29),
      today: DateTime(2025, 6, 1),
    );
    expect(next.month, 2);
    expect(next.day, 28);
  });
}
