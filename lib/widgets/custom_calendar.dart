import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:work_tracker/models/calendar_events.dart';
import 'package:work_tracker/services/locale_provider.dart';
import 'package:work_tracker/services/work_stat_provider.dart';

class CustomCalendar extends StatefulWidget {
  final WorkStatProvider provider;
  final void Function(DateTime) onDateSelected;
  final void Function(DateTime) onEditDate;

  const CustomCalendar({
    super.key,
    required this.provider,
    required this.onDateSelected,
    required this.onEditDate,
  });

  @override
  State<StatefulWidget> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  late WorkStatProvider _provider;

  @override
  void initState() {
    super.initState();

    _provider = widget.provider;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LocaleProvider>(
      builder: (context, localeProvider, child) {
        final now = DateTime.now();

        return TableCalendar<CalendarEvents>(
          locale: localeProvider.locale.languageCode,
          startingDayOfWeek: StartingDayOfWeek.monday,
          availableCalendarFormats: const {CalendarFormat.month: 'Month'},
          focusedDay: now,
          firstDay: DateTime(now.year),
          lastDay: DateTime(now.year, 12, 31),
          headerStyle: const HeaderStyle(titleCentered: true),
          calendarStyle: const CalendarStyle(outsideDaysVisible: false),
          eventLoader: (date) =>
              [
                if (now.day == date.day) CalendarEvents.today,
                if (_provider.containsWorkDay(date)) CalendarEvents.workingDay,
              ].isEmpty
              ? [CalendarEvents.none]
              : [
                  if (now.day == date.day) CalendarEvents.today,
                  if (_provider.containsWorkDay(date))
                    CalendarEvents.workingDay,
                ],
          calendarBuilders: CalendarBuilders(
            markerBuilder: (context, date, events) {
              final isToday = events.contains(CalendarEvents.today);
              final isWorkDay = events.contains(CalendarEvents.workingDay);

              return Container(
                margin: const EdgeInsets.all(4.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isToday
                      ? Colors.lightBlue
                      : (isWorkDay ? Colors.lightGreen : Colors.transparent),
                  border: Border.all(
                    color: isWorkDay ? Colors.lightGreen : Colors.transparent,
                    width: 5.0,
                  ),
                ),
                child: Center(
                  child: Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              );
            },
          ),
          onDaySelected: (selectedDate, _) =>
              widget.onDateSelected(selectedDate),
          onDayLongPressed: (selectedDate, _) =>
              widget.onEditDate(selectedDate),
        );
      },
    );
  }
}
