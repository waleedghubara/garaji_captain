import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class GarajiLocalization {
  const GarajiLocalization._();

  static const Locale locale = Locale('ar', 'IQ');
  static const List<Locale> supportedLocales = [locale];

  static const List<LocalizationsDelegate<Object>> delegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
}
