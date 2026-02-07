import 'package:work_tracker/models/month_work.dart';

class YearWork {
  static const int availableStartYear = 2026;

  late final int _year;
  late final Set<MonthWork> _monthWork;

  YearWork(int year, List<MonthWork> monthWork) {
    var currentYear = DateTime.now().year;

    if (year < availableStartYear || year > currentYear) {
      throw ArgumentError.value(
        year,
        'year',
        'Year value must be in range [$availableStartYear..$currentYear]',
      );
    }

    if (monthWork.isEmpty) {
      throw ArgumentError.notNull('monthWork');
    }

    _year = year;
    _monthWork = monthWork.toSet();
  }

  int get year => _year;
  Set<MonthWork> get monthWork => _monthWork;

  Map<String, dynamic> toJson() => {
    'year': year,
    'monthWork': monthWork.map((i) => i.toJson()).toList(),
  };

  factory YearWork.fromJson(Map<String, dynamic> json) {
    return YearWork(
      json['year'],
      (json['monthWork'] as List).map((i) => MonthWork.fromJson(i)).toList(),
    );
  }
}
