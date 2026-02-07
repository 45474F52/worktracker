import 'package:flutter/material.dart';
import 'package:work_tracker/screens/calendar.dart';
import 'package:work_tracker/screens/settings.dart';
import 'package:work_tracker/services/locale_provider.dart';
import 'package:work_tracker/utils/strings.dart';

final class HomeWidget extends StatefulWidget {
  final LocaleProvider localeProvider;
  const HomeWidget({super.key, required this.localeProvider});

  @override
  State<StatefulWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  @override
  Widget build(BuildContext context) {
    final strings = Strings.of(context);
    final tabs = [
      Tab(icon: Icon(Icons.calendar_month), text: strings.tab_calendar),
      Tab(icon: Icon(Icons.settings), text: strings.tab_settings),
    ];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: TabBar(
            tabs: tabs,
            overlayColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ),
        body: TabBarView(
          children: [
            Calendar(localeProvider: widget.localeProvider),
            Settings(),
          ],
        ),
      ),
    );
  }
}
