class AgeResult {
  const AgeResult({
    required this.years,
    required this.months,
    required this.days,
    required this.totalDays,
    required this.totalWeeks,
    required this.totalMonths,
    required this.totalHours,
    required this.nextBirthday,
    required this.daysUntilBirthday,
    required this.isBirthdayToday,
    required this.birthDate,
  });

  final int years;
  final int months;
  final int days;
  final int totalDays;
  final int totalWeeks;
  final int totalMonths;
  final int totalHours;
  final DateTime nextBirthday;
  final int daysUntilBirthday;
  final bool isBirthdayToday;
  final DateTime birthDate;

  String get formattedAge => '$years years, $months months, $days days';
}
