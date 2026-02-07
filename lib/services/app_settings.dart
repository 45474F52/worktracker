import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:work_tracker/utils/app_locales.dart';

abstract class AppSettings {
  static final _prefs = SharedPreferencesAsync();

  static const _themeModeKey = 'wt_prefs_thememode';
  static const _localeKey = 'wt_prefs_locale';

  static late ThemeMode _themeMode;
  static late Locale _locale;

  static ThemeMode get themeMode => _themeMode;
  static Locale get locale => _locale;

  static Future<void> load() async {
    _themeMode = await getThemeMode();
    _locale = await getLocale();
  }

  static Future<ThemeMode> getThemeMode() async =>
      ThemeMode.values[await _prefs.getInt(_themeModeKey) ?? 0];
  static Future<void> setThemeMode(ThemeMode mode) async =>
      await _prefs.setInt(_themeModeKey, mode.index);

  static Future<Locale> getLocale() async {
    final localeString = await _prefs.getStringList(_localeKey);

    final language = localeString?.first;
    final country = localeString?.last;

    if (language != null && country != null) {
      return Locale(language, country.isEmpty ? null : country);
    }

    return AppLocales.defaultLocale;
  }

  static Future<void> setLocale(Locale locale) async {
    final language = locale.languageCode;
    final country = locale.countryCode ?? '';
    await _prefs.setStringList(_localeKey, [language, country]);
  }
}
