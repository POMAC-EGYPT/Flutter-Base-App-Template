import 'package:flutter/widgets.dart';

abstract class LocalizationUtil {
  static const String path = 'assets/translations';

  static const Locale fallbackLocale = Locale('en', 'US');

  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];
}
