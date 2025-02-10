import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:sabeel/data/services/keycloak_auth_service.dart';

class AuthRepository {
  final KeycloakAuthService _keycloakAuthService;

  AuthRepository({KeycloakAuthService? keycloakAuthService})
      : _keycloakAuthService = keycloakAuthService ?? KeycloakAuthService();

  Future<TokenResponse> loginWithCode(String code) async {
    // Here you could do additional checks or logic before/after
    final tokenResponse = await _keycloakAuthService.exchangeCodeForToken(code);

    // Optionally store token in SecureStorage, or keep it in memory
    // e.g. await secureStorage.write(key: 'access_token', value: tokenResponse.accessToken);

    return tokenResponse;
  }

// If you want to handle user info or other logic, add more methods.
}
