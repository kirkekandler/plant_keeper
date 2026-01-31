import 'package:intl/intl.dart';

import '../../views/constants/strings.dart';

class DateFormatter {
  static String format(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final inputDate = DateTime(date.year, date.month, date.day);

    if (inputDate == today) {
      return Strings.today;
    } else if (inputDate == today.subtract(const Duration(days: 1))) {
      return Strings.yesterday;
    }

    return DateFormat('MMM d, y').format(date);
  }
}