import 'package:flutter/material.dart';
import 'package:work_tracker/models/work_stat.dart';
import 'package:work_tracker/services/locale_provider.dart';
import 'package:work_tracker/services/serialization/serializer.dart';
import 'package:work_tracker/services/work_stat_provider.dart';
import 'package:work_tracker/utils/datetime_extensions.dart';
import 'package:work_tracker/utils/strings.dart';
import 'package:work_tracker/widgets/custom_calendar.dart';

class Calendar extends StatefulWidget {
  final LocaleProvider localeProvider;
  const Calendar({super.key, required this.localeProvider});

  @override
  State<StatefulWidget> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  late final _strings = Strings.of(context);
  late final Future<WorkStatProvider> _providerFuture;

  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _providerFuture = _loadProvider();
  }

  Future<WorkStatProvider> _loadProvider() async {
    final workStat = await Serializer.deserialize<WorkStat>();
    return WorkStatProvider(workStat ?? WorkStat.empty());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _providerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Text('ERROR: ${snapshot.error}');
        }

        final provider = snapshot.data!;

        return Column(
          children: [
            CustomCalendar(
              provider: provider,
              onDateSelected: _showDateInfo,
              onEditDate: (date) => _showEditDateDialog(provider, date),
            ),
            SizedBox(height: 26.0),
            Text(_extractInfo(provider, _selectedDate)),
          ],
        );
      },
    );
  }

  String _extractInfo(WorkStatProvider provider, DateTime? date) {
    if (date == null || !provider.containsWorkDay(date)) {
      return '';
    }

    var dateStr = date.formatString(
      'd MMMM, EEEE',
      widget.localeProvider.locale.languageCode,
    );
    var hours = provider.getHours(date);
    var hoursStr = '$hours ${_strings.particle_hours}';

    return '$dateStr — $hoursStr';
  }

  void _showDateInfo(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void _showEditDateDialog(WorkStatProvider provider, DateTime date) async {
    try {
      await Serializer.serialize(
        provider.workStat,
      ); // TODO: добавить Edit Dialog
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Work statistics saved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Saving work statistics error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
