import '../models/age_result.dart';

class AgeCalculatorException implements Exception {
  AgeCalculatorException(this.message);
  final String message;

  @override
  String toString() => message;
}

class AgeCalculatorService {
  DateTime calendarDate(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  bool isLeapYear(int year) =>
      (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);

  int daysInMonth(int year, int month) => DateTime(year, month + 1, 0).day;

  bool isFutureBirthDate(DateTime birthDate, {DateTime? now}) {
    final today = calendarDate(now ?? DateTime.now());
    return calendarDate(birthDate).isAfter(today);
  }

  /// Adds calendar months and clamps the day to the last valid day
  /// of the target month (31 January + 1 month → 28/29 February).
  DateTime addMonths(DateTime date, int monthsToAdd) {
    final base = calendarDate(date);
    final totalMonths = base.year * 12 + (base.month - 1) + monthsToAdd;
    final year = totalMonths ~/ 12;
    final month = totalMonths % 12 + 1;
    final day = base.day > daysInMonth(year, month)
        ? daysInMonth(year, month)
        : base.day;
    return DateTime(year, month, day);
  }

  AgeResult calculate(DateTime birthDate, {DateTime? now}) {
    final today = calendarDate(now ?? DateTime.now());
    final birth = calendarDate(birthDate);

    if (birth.isAfter(today)) {
      throw AgeCalculatorException('Birth date cannot be in the future.');
    }

    var cursor = birth;
    var years = 0;
    while (!addMonths(cursor, 12).isAfter(today)) {
      cursor = addMonths(cursor, 12);
      years += 1;
    }

    var months = 0;
    while (!addMonths(cursor, 1).isAfter(today)) {
      cursor = addMonths(cursor, 1);
      months += 1;
    }

    final days = today.difference(cursor).inDays;
    final totalDays = today.difference(birth).inDays;
    final next = nextBirthday(birth, today: today);
    final daysUntil = next.difference(today).inDays;

    return AgeResult(
      years: years,
      months: months,
      days: days,
      totalDays: totalDays,
      totalWeeks: totalDays ~/ 7,
      totalMonths: years * 12 + months,
      totalHours: totalDays * 24,
      nextBirthday: next,
      daysUntilBirthday: daysUntil,
      isBirthdayToday: daysUntil == 0,
      birthDate: birth,
    );
  }

  DateTime nextBirthday(DateTime birthDate, {DateTime? today}) {
    final now = calendarDate(today ?? DateTime.now());
    final birth = calendarDate(birthDate);
    var candidate = birthdayInYear(now.year, birth.month, birth.day);
    if (candidate.isBefore(now)) {
      candidate = birthdayInYear(now.year + 1, birth.month, birth.day);
    }
    return candidate;
  }

  /// February 29 birthdays are observed on February 28 in non-leap years.
  DateTime birthdayInYear(int year, int month, int day) {
    if (month == 2 && day == 29 && !isLeapYear(year)) {
      return DateTime(year, 2, 28);
    }
    final lastDay = daysInMonth(year, month);
    final clampedDay = day > lastDay ? lastDay : day;
    return DateTime(year, month, clampedDay);
  }
}
