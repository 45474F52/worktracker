import 'dart:convert';

import 'package:work_tracker/models/hours_in_day.dart';
import 'package:work_tracker/models/month_work.dart';
import 'package:work_tracker/models/year_work.dart';
import 'package:work_tracker/services/serialization/i_type_serializer.dart';

class WorkStat {
  static final serializer = _WorkStatSerializer._();

  late final Set<YearWork> _yearWork;

  WorkStat(List<YearWork> yearWork) {
    if (yearWork.isEmpty) {
      throw ArgumentError.notNull('yearWork');
    }

    _yearWork = yearWork.toSet();
  }

  factory WorkStat.empty() {
    var now = DateTime.now();

    return WorkStat([
      YearWork(now.year, [
        MonthWork(now.month, [HoursInDay(now.day, 7)]),
      ]),
    ]);
  }

  Set<YearWork> get yearWork => _yearWork;

  Map<String, dynamic> toJson() => {
    'yearWork': yearWork.map((i) => i.toJson()).toList(),
  };

  factory WorkStat.fromJson(Map<String, dynamic> json) {
    return WorkStat(
      (json['yearWork'] as List).map((i) => YearWork.fromJson(i)).toList(),
    );
  }
}

class _WorkStatSerializer implements ITypeSerializer<WorkStat> {
  _WorkStatSerializer._();

  @override
  WorkStat? deserialize(String data) => WorkStat.fromJson(jsonDecode(data));

  @override
  String serialize(WorkStat item) => jsonEncode(item.toJson());
}
