import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<Map<String, dynamic>> exchangeCodeForToken(String code) async {
    final keycloakBaseUrl = dotenv.env['KEYCLOAK_BASE_URL']!;
    final clientId = dotenv.env['CLIENT_ID']!;
    final redirectUri = dotenv.env['REDIRECT_URI']!;

    final tokenUrl = '$keycloakBaseUrl/realms/Sabeel/protocol/openid-connect/token';

    final response = await dio.post(
      tokenUrl,
      data: {
        'grant_type': 'authorization_code',
        'code': code,
        'client_id': clientId,
        'redirect_uri': redirectUri,
      },
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );

    return response.data as Map<String, dynamic>;
  }

  Future<void> linkPincodeToUser(String pinCode, String userId) async {
    final baseUrl = dotenv.env['BASE_URL'];
    final linkUrl = "$baseUrl/codes/link/$pinCode/$userId";
    debugPrint("Linking PIN: Calling URL: $linkUrl");

    try {
      Response response = await dio.post(linkUrl);
      debugPrint("Link PIN API Response: ${response.data}");
      // Optionally, check if the response is as expected:
      if (response.statusCode != 200) {
        debugPrint("Link PIN failed: ${response.statusCode} ${response.data}");
        throw Exception("Failed to link PIN");
      }
    } catch (e) {
      debugPrint("API Error during PIN linking at $linkUrl: ${e.toString()}");
      rethrow;
    }
  }
}
