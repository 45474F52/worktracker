import 'package:work_tracker/models/hours_in_day.dart';
import 'package:work_tracker/models/work_stat.dart';
import 'package:work_tracker/services/serialization/serializer.dart';

class WorkStatProvider {
  final WorkStat workStat;

  const WorkStatProvider(this.workStat);

  static Future<WorkStat> loadWorkStat() async {
    var data = await Serializer.deserialize<WorkStat>();
    return data ?? WorkStat.empty();
  }

  Set<HoursInDay> _getStat(DateTime date) {
    try {
      return workStat.yearWork
          .singleWhere((x) => x.year == date.year)
          .monthWork
          .singleWhere((x) => x.month == date.month)
          .daysStat;
    } on StateError {
      return <HoursInDay>{};
    }
  }

  HoursInDay? _getWorkDay(Set<HoursInDay> stat, DateTime date) {
    var days = stat.where((x) => x.day == date.day);

    if (days.length > 1) {
      throw Exception('Many days expected');
    }

    return days.firstOrNull;
  }

  bool containsWorkDay(DateTime date) {
    var stat = _getStat(date);
    return stat.any((x) => x.day == date.day);
  }

  int getHours(DateTime date) {
    if (!containsWorkDay(date)) {
      throw Exception('Date "${date.toString()}" does not contain work hours');
    }

    var stat = _getStat(date);
    var day = _getWorkDay(stat, date);

    if (day == null) {
      throw ArgumentError.notNull('work day');
    }

    return day.hours;
  }

  void setHours(int hours, DateTime date) {
    var stat = _getStat(date);
    var day = _getWorkDay(stat, date);

    if (day == null) {
      if (!stat.add(HoursInDay(date.day, hours))) {
        throw Exception(
          'Can not create HoursInDay: day "${date.day}" is already exists',
        );
      }
    } else {
      day.hours = hours;
    }
  }

  void clearHours(DateTime date) {
    var stat = _getStat(date);
    var day = _getWorkDay(stat, date);

    if (day == null) {
      return;
    } else {
      if (!stat.remove(day)) {
        throw Exception(
          'Can not remove record from Set<HoursInDay> in day "${date.day}"',
        );
      }
    }
  }
}
