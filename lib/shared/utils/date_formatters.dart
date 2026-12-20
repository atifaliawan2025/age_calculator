import 'package:intl/intl.dart';

class DateFormatters {
  DateFormatters._();

  static String longDate(DateTime date) => DateFormat.yMMMMd().format(date);

  static String mediumDate(DateTime date) => DateFormat.yMMMd().format(date);
}
