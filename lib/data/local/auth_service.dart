import 'dart:convert';
import 'dart:developer';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class JwtToken {
  final String userId;
  final String email;
  final String name;

  JwtToken({required this.userId, required this.email, required this.name});

  factory JwtToken.fromJson(Map<String, dynamic> json) {
    return JwtToken(
      userId: json['sub'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
    );
  }
}

class AuthService {
  static const _storage = FlutterSecureStorage();

  /// Extracts JWT payload safely
  static JwtToken? extractUserFromToken(String? idToken) {
    if (idToken == null) return null;
    try {
      final parts = idToken.split('.');
      if (parts.length != 3) throw Exception("Invalid ID token format.");

      final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      final decodedJson = jsonDecode(payload);

      return JwtToken.fromJson(decodedJson);
    } catch (e) {
      log("Error decoding JWT: ${e.toString()}");
      return null;
    }
  }

  /// Saves user ID securely
  static Future<void> saveUserId(String userId) async {
    await _storage.write(key: 'user_id', value: userId);
  }

  /// Retrieves user ID securely
  static Future<String?> getUserId() async {
    return await _storage.read(key: 'user_id');
  }
}
