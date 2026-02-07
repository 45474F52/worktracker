class HoursInDay {
  late final int _day;
  late final int _hours;

  HoursInDay(int day, int hours) {
    if (day < 1 || day > 31) {
      throw ArgumentError.value(
        day,
        'day',
        'Day value must be in range [1..31]',
      );
    }

    this.hours = hours;

    _day = day;
  }

  int get day => _day;

  int get hours => _hours;
  set hours(int value) {
    if (value < 0 || value > 23) {
      throw ArgumentError.value(
        value,
        'hours',
        'Hours value must be in range [0..23]',
      );
    }
    _hours = value;
  }

  Map<String, dynamic> toJson() => {'day': day, 'hours': hours};

  factory HoursInDay.fromJson(Map<String, dynamic> json) {
    return HoursInDay(json['day'], json['hours']);
  }
}
