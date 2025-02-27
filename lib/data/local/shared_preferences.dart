import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';

const String prefSelectedLanguageCode = "language";

class GlobalPreferences {
  static final GlobalPreferences _instance = GlobalPreferences._internal();
  SharedPreferences? _prefs;

  factory GlobalPreferences() {
    return _instance;
  }

  GlobalPreferences._internal();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Getter for accessing SharedPreferences
  SharedPreferences? get prefs => _prefs;


  Future<Locale> setLocale(String languageCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    debugPrint("language code $languageCode");
    debugPrint("prefs selected language code $prefSelectedLanguageCode");
    await prefs.setString(prefSelectedLanguageCode, languageCode);
    return _locale(languageCode);
  }

  Future<Locale> getLocale() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String languageCode = prefs.getString(prefSelectedLanguageCode) ?? "en";
    return _locale(languageCode);
  }

  Locale _locale(String languageCode) {
    return languageCode.isNotEmpty
        ? Locale(languageCode, '')
        : const Locale('en', '');
  }

  void changeLanguage(BuildContext context, String selectedLanguageCode) async {
    var locale = await setLocale(selectedLanguageCode);
    debugPrint("locale ? $locale");
    MyApp.setLocale(context, locale);
  }

}