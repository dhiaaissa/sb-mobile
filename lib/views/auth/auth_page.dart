import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:sabeel/views/home_page/home_view.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FlutterAppAuth _appAuth = FlutterAppAuth();
  bool _isLoading = false;

  // Configuration constants
  static const _clientId = 'sabeel_mobile';
  static const _redirectUri = 'com.sample.flutter:/oauth2redirect';
  static const _host = '192.168.1.12'; // adjust if needed

  late final AuthorizationServiceConfiguration _serviceConfig;
  late final String _authUrl;
  late final String _tokenUrl;

  @override
  void initState() {
    super.initState();
    _initializeAuthConfig();

    // Auto-start login so user doesn't have to tap any button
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

      // 1) Show WebView to get authorization code
      final authCode = await _performAuthorization();

      // 2) Exchange code for tokens
      final token = await _exchangeCodeForToken(authCode);

      // 3) Navigate to HomePage if successful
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
        allowInsecureConnections: true, // for HTTP dev environment
      ),
    );

    if (response == null) {
      throw Exception('Token exchange failed');
    }
    return response;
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
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // We remove the ability to go back by:
    // 1) Using pushReplacement from QRScanner
    // 2) Hiding the back arrow in the AppBar
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // hides the back arrow
        title: const Text('Login'),
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : const Text('Initializing login...'),
      ),
    );
  }
}

// Keep the embedded InAppWebView as is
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
        title: const Text('Authenticate'),
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(authUrl)),
        onLoadStart: (controller, url) async {
          final currentUrl = url?.toString() ?? '';
          if (currentUrl.startsWith(redirectUri)) {
            final uri = Uri.parse(currentUrl);
            final code = uri.queryParameters['code'];
            if (code != null) {
              onCodeReceived(code);
            }
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}
