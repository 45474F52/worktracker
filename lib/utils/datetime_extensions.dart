import 'package:intl/intl.dart';

extension Format on DateTime {
  String formatString(String format, String locale) =>
      DateFormat(format, locale).format(this);
}
