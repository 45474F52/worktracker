import 'package:flutter/material.dart';
import 'package:work_tracker/services/app_settings.dart';
import 'package:work_tracker/utils/app_locales.dart';

class LocaleProvider with ChangeNotifier {
  Locale _locale = AppSettings.locale;

  Locale get locale => _locale;

  set locale(Locale value) {
    if (AppLocales.all.contains(value)) {
      _locale = value;
      AppSettings.setLocale(value);
      notifyListeners();
    }
  }
}
