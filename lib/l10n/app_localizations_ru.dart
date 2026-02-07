// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Work Tracker';

  @override
  String get tab_calendar => 'Календарь';

  @override
  String get tab_settings => 'Настройки';

  @override
  String get setting_theme_title => 'Тема';

  @override
  String get setting_theme_items_system => 'Системная';

  @override
  String get setting_theme_items_light => 'Светлая';

  @override
  String get setting_theme_items_dark => 'Тёмная';

  @override
  String get setting_language_title => 'Язык';

  @override
  String get particle_hours => 'ч.';
}
