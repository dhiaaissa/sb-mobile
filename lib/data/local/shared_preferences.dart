import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';

const String prefSelectedLanguageCode = "language";
const String _keyUserId = "USER_ID";
const String _keyToken = "USER_TOKEN";
const String _keyLat = "USER_LAT";
const String _keyLng = "USER_LNG";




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
  /// stores the user id
  Future<void> saveUserId(String userId) async {
    await _prefs?.setString(_keyUserId, userId);
  }

  Future<void> saveLat(double lat) async {
    await _prefs?.setDouble(_keyLat, lat);
  }

  Future<void> saveLng(double lng) async {
    await _prefs?.setDouble(_keyLng, lng);
  }

  double? getLat()  {
    SharedPreferences? prefs = GlobalPreferences().prefs;
    return prefs!.getDouble(_keyLat)!;
  }
  /// Retrieves the stored longitude
  double? getLng()  {
    SharedPreferences? prefs = GlobalPreferences().prefs;
    return prefs!.getDouble(_keyLng)!;
  }
  String? getFullName() {
    SharedPreferences? prefs = GlobalPreferences().prefs;
    return prefs?.getString('fullName');
  }


  /// retrieves the stored user id
  /// String? userId = await GlobalPreferences().getUserId();
  Future<String?> getUserId() async {
    return _prefs?.getString(_keyUserId);
  }

  /// clears the stored user id logout
  Future<void> clearUserId() async {
    await _prefs?.remove(_keyUserId);
  }

  /// stores the user token
  Future<void> saveToken(String token) async {
    await _prefs?.setString(_keyToken, token);
  }

  /// retrieves the stored token
  Future<String?> getToken() async {
    return _prefs?.getString(_keyToken);
  }

  /// clears the stored token
  Future<void> clearToken() async {
    await _prefs?.remove(_keyToken);
  }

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