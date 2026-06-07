import 'package:flutter/material.dart';

class AppLocale {
  static final ValueNotifier<Locale> currentLocale =
  ValueNotifier(const Locale('en'));

  static const Map<String, Locale> locales = {
    'English': Locale('en'),
    "O'zbek": Locale('uz'),
    'Русский': Locale('ru'),
  };

  static void changeLocale(String language) {
    final locale = locales[language];
    if (locale != null) {
      currentLocale.value = locale;
    }
  }
}