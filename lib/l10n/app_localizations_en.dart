// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Work Tracker';

  @override
  String get tab_calendar => 'Calendar';

  @override
  String get tab_settings => 'Settings';

  @override
  String get setting_theme_title => 'Theme';

  @override
  String get setting_theme_items_system => 'System';

  @override
  String get setting_theme_items_light => 'Light';

  @override
  String get setting_theme_items_dark => 'Dark';

  @override
  String get setting_language_title => 'Language';

  @override
  String get particle_hours => 'h.';
}
