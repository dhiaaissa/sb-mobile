import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDataSource {
  static const _keyUserId = 'USER_ID';

  Future<void> saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserId, userId);
  }

  Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserId);
  }
}
