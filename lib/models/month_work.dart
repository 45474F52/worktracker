import 'package:work_tracker/models/hours_in_day.dart';

class MonthWork {
  late final int _month;
  late final Set<HoursInDay> _daysStat;

  MonthWork(int month, List<HoursInDay> daysStat) {
    if (month < 1 || month > 12) {
      throw ArgumentError.value(
        month,
        'month',
        'Month value must be > 0 and < 13',
      );
    }

    if (daysStat.isEmpty) {
      throw ArgumentError.notNull('daysStat');
    }

    _month = month;
    _daysStat = daysStat.toSet();
  }

  int get month => _month;
  Set<HoursInDay> get daysStat => _daysStat;

  Map<String, dynamic> toJson() => {
    'month': month,
    'daysStat': daysStat.map((i) => i.toJson()).toList(),
  };

  factory MonthWork.fromJson(Map<String, dynamic> json) {
    return MonthWork(
      json['month'],
      (json['daysStat'] as List).map((i) => HoursInDay.fromJson(i)).toList(),
    );
  }
}
