// ignore_for_file: file_names

import 'package:flutter/cupertino.dart';
import 'package:sabeel/languages/language_ar.dart';
import 'language.dart';
import 'language_fr.dart';

class AppLocalizationsDelegate extends LocalizationsDelegate<Languages> {

  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'fr'].contains(locale.languageCode);

  @override
  Future<Languages> load(Locale locale) => _load(locale);

  static Future<Languages> _load(Locale locale) async {
    switch (locale.languageCode) {
      case 'fr':
        return LanguageFr();
      default:
        return LanguageAr();
    }
  }

  @override
  bool shouldReload(LocalizationsDelegate<Languages> old) => false;
}