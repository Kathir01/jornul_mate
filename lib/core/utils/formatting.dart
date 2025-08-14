import 'package:intl/intl.dart';

final formatting = Formatting._internal();

class Formatting {
  Formatting._internal();
  String formattedDateTime(dynamic date, String format) {
    DateTime? dateTime;

    if (date is String && date.isNotEmpty) {
      dateTime = DateTime.parse(date);
    }
    if (dateTime != null) {
      final formatter = DateFormat(format);
      String formattedDateTime = formatter.format(dateTime);
      return formattedDateTime;
    }

    return '';
  }
}
