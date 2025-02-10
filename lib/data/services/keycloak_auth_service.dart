import 'package:flutter_appauth/flutter_appauth.dart';

class KeycloakAuthService {
  final FlutterAppAuth _appAuth = FlutterAppAuth();

  // Typically these values would come from your config or environment
  static const _clientId = 'sabeel_mobile';
  static const _redirectUri = 'com.sample.flutter:/oauth2redirect';
  static const _host = '192.168.1.12';

  late final AuthorizationServiceConfiguration _serviceConfig;
  late final String _authUrl;
  late final String _tokenUrl;

  KeycloakAuthService() {
    const basePath = 'realms/Sabeel/protocol/openid-connect';
    _authUrl = 'http://$_host:8082/$basePath/auth';
    _tokenUrl = 'http://$_host:8082/$basePath/token';

    _serviceConfig = AuthorizationServiceConfiguration(
      authorizationEndpoint: _authUrl,
      tokenEndpoint: _tokenUrl,
    );
  }

  /// Exchange an auth code for tokens
  Future<TokenResponse> exchangeCodeForToken(String code) async {
    final response = await _appAuth.token(
      TokenRequest(
        _clientId,
        _redirectUri,
        authorizationCode: code,
        serviceConfiguration: _serviceConfig,
        allowInsecureConnections: true,  // for local HTTP dev only
      ),
    );

    if (response == null) {
      throw Exception('Token exchange failed');
    }
    return response;
  }

// Optionally, you can add:
// - A method to build the authorization URL
// - Methods to refresh tokens, revoke tokens, etc.
}
