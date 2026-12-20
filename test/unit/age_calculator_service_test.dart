import 'package:age_calculator/data/services/age_calculator_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final service = AgeCalculatorService();

  group('AgeCalculatorService', () {
    test('calculates exact years, months and days', () {
      final result = service.calculate(
        DateTime(2000, 1, 15),
        now: DateTime(2026, 3, 20),
      );
      expect(result.years, 26);
      expect(result.months, 2);
      expect(result.days, 5);
      expect(result.totalMonths, 26 * 12 + 2);
    });

    test('handles leap year birthday on Feb 29 in a leap year', () {
      final result = service.calculate(
        DateTime(2000, 2, 29),
        now: DateTime(2024, 2, 29),
      );
      expect(result.years, 24);
      expect(result.months, 0);
      expect(result.days, 0);
      expect(result.isBirthdayToday, isTrue);
    });

    test('observes Feb 29 birthdays on Feb 28 in non-leap years', () {
      final next = service.nextBirthday(
        DateTime(2000, 2, 29),
        today: DateTime(2025, 1, 1),
      );
      expect(next, DateTime(2025, 2, 28));
    });

    test('after Feb 28 in a non-leap year, next Feb 29 birthday is next year', () {
      final next = service.nextBirthday(
        DateTime(2000, 2, 29),
        today: DateTime(2025, 3, 1),
      );
      expect(next, DateTime(2026, 2, 28));
    });

    test('handles January 31 into February', () {
      final result = service.calculate(
        DateTime(2024, 1, 31),
        now: DateTime(2024, 3, 1),
      );
      expect(result.years, 0);
      expect(result.months, 1);
      expect(result.days, 1);
    });

    test('handles month-end March 31 to April 30', () {
      final result = service.calculate(
        DateTime(2024, 3, 31),
        now: DateTime(2024, 4, 30),
      );
      expect(result.years, 0);
      expect(result.months, 0);
      expect(result.days, 30);
    });

    test('rejects future birth dates', () {
      expect(service.isFutureBirthDate(DateTime(2099, 1, 1), now: DateTime(2026, 12, 20)), isTrue);
      expect(
        () => service.calculate(DateTime(2099, 1, 1), now: DateTime(2026, 12, 20)),
        throwsA(isA<AgeCalculatorException>()),
      );
    });

    test('today is a valid birth date with zero age', () {
      final today = DateTime(2026, 12, 20);
      final result = service.calculate(today, now: today);
      expect(result.years, 0);
      expect(result.months, 0);
      expect(result.days, 0);
      expect(result.totalDays, 0);
      expect(result.isBirthdayToday, isTrue);
    });

    test('total days, weeks and hours use calendar dates', () {
      final result = service.calculate(
        DateTime(2026, 12, 10),
        now: DateTime(2026, 12, 20),
      );
      expect(result.totalDays, 10);
      expect(result.totalWeeks, 1);
      expect(result.totalHours, 240);
    });

    test('identifies leap years including century rules', () {
      expect(service.isLeapYear(2000), isTrue);
      expect(service.isLeapYear(2024), isTrue);
      expect(service.isLeapYear(1900), isFalse);
      expect(service.isLeapYear(2025), isFalse);
    });

    test('next birthday stays this year when it has not occurred yet', () {
      final next = service.nextBirthday(
        DateTime(1990, 12, 25),
        today: DateTime(2026, 12, 20),
      );
      expect(next, DateTime(2026, 12, 25));
    });
  });
}
