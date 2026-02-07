import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:work_tracker/services/locale_provider.dart';
import 'package:work_tracker/services/theme_provider.dart';
import 'package:work_tracker/utils/app_locales.dart';
import 'package:work_tracker/utils/locale_extensions.dart';
import 'package:work_tracker/utils/strings.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Consumer2<LocaleProvider, ThemeProvider>(
      builder: (context, localeProvider, themeProvider, child) {
        final strings = Strings.of(context);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.tab_settings,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              ListTile(
                title: Text(strings.setting_theme_title),
                trailing: DropdownButton(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  value: themeProvider.theme,
                  underline: Container(
                    height: 2,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onChanged: (ThemeMode? newValue) {
                    themeProvider.theme = newValue!;
                  },
                  items: [
                    DropdownMenuItem(
                      value: ThemeMode.system,
                      child: Text(strings.setting_theme_items_system),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.light,
                      child: Text(strings.setting_theme_items_light),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.dark,
                      child: Text(strings.setting_theme_items_dark),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              ListTile(
                title: Text(strings.setting_language_title),
                trailing: DropdownButton(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  value: localeProvider.locale,
                  underline: Container(
                    height: 2,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onChanged: (Locale? newValue) {
                    localeProvider.locale = newValue!;
                  },
                  items: AppLocales.all.map((Locale value) {
                    return DropdownMenuItem(
                      value: value,
                      child: Text(value.languageName),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
