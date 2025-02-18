import 'dart:convert'; // Import for decoding JWT
import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/views/home_page/home_view.dart';
import 'package:dio/dio.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FlutterAppAuth _appAuth = const FlutterAppAuth();
  final Dio _dio = Dio();
  bool _isLoading = false;

  static const _clientId = 'sabeel-mobile-app';
  static const _redirectUri = 'com.sample.flutter:/oauth2redirect';
  static const _host = '192.168.1.248';

  late final AuthorizationServiceConfiguration _serviceConfig;
  late final String _authUrl;
  late final String _tokenUrl;

  @override
  void initState() {
    super.initState();
    _initializeAuthConfig();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleLogin();
    });
  }

  void _initializeAuthConfig() {
    const basePath = 'realms/Sabeel/protocol/openid-connect';
    _authUrl = 'http://$_host:8082/$basePath/auth';
    _tokenUrl = 'http://$_host:8082/$basePath/token';

    _serviceConfig = AuthorizationServiceConfiguration(
      authorizationEndpoint: _authUrl,
      tokenEndpoint: _tokenUrl,
    );
  }

  Future<void> _handleLogin() async {
    try {
      setState(() => _isLoading = true);

      // 1) Get Authorization Code
      final authCode = await _performAuthorization();

      // 2) Exchange Authorization Code for Access Token
      final token = await _exchangeCodeForToken(authCode);

      // 3) Decode JWT to Extract User ID
      final userId = _extractUserIdFromToken(token.idToken);

      if (userId == null) {
        throw Exception("Failed to extract user ID from token.");
      }

      // 4) Retrieve Verified PIN Code from ViewModel
      final pinCodeViewModel = Provider.of<CodePinViewModel>(context, listen: false);
      final verifiedPinCode = pinCodeViewModel.verifiedPinCode;

      // 5) If User ID & PIN Code Exist, Link Them
      if (verifiedPinCode != null) {
        await _linkPincodeToUser(verifiedPinCode, userId);
      }

      // 6) Navigate to HomePage after linking
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }
    } catch (e) {
      _showErrorDialog(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<String> _performAuthorization() async {
    final fullAuthUrl = Uri.parse(_authUrl).replace(queryParameters: {
      'client_id': _clientId,
      'redirect_uri': _redirectUri,
      'response_type': 'code',
      'scope': 'openid profile email',
      'prompt': 'login',
    }).toString();

    String? authCode;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _AuthWebView(
          authUrl: fullAuthUrl,
          redirectUri: _redirectUri,
          onCodeReceived: (code) => authCode = code,
        ),
      ),
    );
    return authCode ?? (throw Exception('Authorization failed'));
  }

  Future<TokenResponse> _exchangeCodeForToken(String code) async {
    final response = await _appAuth.token(
      TokenRequest(
        _clientId,
        _redirectUri,
        authorizationCode: code,
        serviceConfiguration: _serviceConfig,
        allowInsecureConnections: true,
      ),
    );

    if (response == null) {
      throw Exception('Token exchange failed');
    }

    return response;
  }

  /// **🔹 Decode JWT and Extract User ID (sub)**
  String? _extractUserIdFromToken(String? idToken) {
    if (idToken == null) return null;

    try {
      final parts = idToken.split('.');
      if (parts.length != 3) {
        throw Exception("Invalid ID token format.");
      }

      final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      final decodedJson = jsonDecode(payload);

      return decodedJson['sub'];
    } catch (e) {
      debugPrint(" Error decoding token: ${e.toString()}");
      return null;
    }
  }

  Future<void> _linkPincodeToUser(String pinCode, String userId) async {
    try {
      final response = await _dio.post(
        "http://10.0.2.2:8081/api/v1/codes/link/$pinCode/$userId",
      );
      debugPrint(" PIN linked successfully: ${response.data}");
    } catch (e) {
      debugPrint(" Error linking PIN: ${e.toString()}");
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Authentication Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _handleLogin(); // Retry login
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : const Text('Initializing login...'),
      ),
    );
  }
}

// **🔹 Embedded WebView for Keycloak Authentication**
class _AuthWebView extends StatelessWidget {
  final String authUrl;
  final String redirectUri;
  final Function(String) onCodeReceived;

  const _AuthWebView({
    Key? key,
    required this.authUrl,
    required this.redirectUri,
    required this.onCodeReceived,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(authUrl)),
        onLoadStart: (controller, url) async {
          final currentUrl = url?.toString() ?? '';

          if (currentUrl.startsWith(redirectUri)) {
            final uri = Uri.parse(currentUrl);
            final code = uri.queryParameters['code'];

            if (code != null) {
              // 🔹 Delay before processing to allow Keycloak to finalize registration
              await Future.delayed(const Duration(seconds: 2));
              onCodeReceived(code);
            }
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}
