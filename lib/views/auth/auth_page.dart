import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sabeel/view_models/auth/auth_view_model.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/views/profiling/profiling_steps_page.dart'; // This is your multi-step form page
import '../../data/local/shared_preferences.dart';
import '../home_page/home_view.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
    final codePinViewModel = Provider.of<CodePinViewModel>(context, listen: false);

    final keycloakBaseUrl = dotenv.env['KEYCLOAK_BASE_URL']!;
    final clientId = dotenv.env['CLIENT_ID']!;
    final redirectUri = dotenv.env['REDIRECT_URI']!;

    final authUrl = Uri.parse(
      '$keycloakBaseUrl/realms/Sabeel/protocol/openid-connect/auth',
    ).replace(queryParameters: {
      'client_id': clientId,
      'redirect_uri': redirectUri,
      'response_type': 'code',
      'scope': 'openid profile email',
      'prompt': 'login',
    }).toString();

    debugPrint("Auth URL: $authUrl");

    return Scaffold(
      appBar: AppBar(title: const Text('دخول')),
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri(authUrl)),
            shouldOverrideUrlLoading: (controller, navAction) async {
              final url = navAction.request.url?.toString() ?? '';
              debugPrint("Navigating to URL: $url");
              if (url.startsWith(redirectUri)) {
                final code = Uri.parse(url).queryParameters['code'];
                debugPrint("Authorization code received: $code");
                if (code != null) {
                  await authViewModel.login(code, context);

                  if (authViewModel.errorMessage == null) {
                    final verifiedPin = codePinViewModel.verifiedPinCode;
                    if (verifiedPin != null) {
                      await authViewModel.linkPin(verifiedPin);
                      GlobalPreferences().saveIsQrScanned(true);
                      debugPrint("Linked verified PIN: $verifiedPin");
                    } else {
                      debugPrint("No verified PIN found!");
                    }


                    bool isProfileCompleted =  GlobalPreferences().getIsProfileCompleted() ?? false;
                      debugPrint('profilleee : $isProfileCompleted');
                    if (!isProfileCompleted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const MultiFormPage()),
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomePage()),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login failed: ${authViewModel.errorMessage}'),
                      ),
                    );
                  }
                }
                return NavigationActionPolicy.CANCEL;
              }
              return NavigationActionPolicy.ALLOW;
            },
          ),
          if (authViewModel.isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
