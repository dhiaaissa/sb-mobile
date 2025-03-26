import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sabeel/view_models/auth/auth_view_model.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import '../../data/local/shared_preferences.dart';
import '../home_page/home_view.dart';
import 'auth_page.dart';

class LogoutPage extends StatelessWidget {
  const LogoutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context, listen: false);

    final keycloakBaseUrl = dotenv.env['KEYCLOAK_BASE_URL']!;
    final clientId = dotenv.env['CLIENT_ID']!;

    final logoutUrl = Uri.parse(
      '$keycloakBaseUrl/realms/Sabeel/protocol/openid-connect/logout',
    ).replace(queryParameters: {
      'client_id': clientId,
    }).toString();

    debugPrint("logout URL: $logoutUrl");

    return Scaffold(
      appBar: AppBar(title: const Text('خروج')),
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri(logoutUrl)),
            shouldOverrideUrlLoading: (controller, navAction) async {
              final url = navAction.request.url?.toString() ?? '';
              debugPrint("Navigating to URL: $url");
              return NavigationActionPolicy.ALLOW;
            },
            onUpdateVisitedHistory: (controller, url, isReload) {
              debugPrint("Visited URL: ${url.toString()}");
              if (url.toString().contains(
                  "https://idm.insparkconnect.com/realms/Sabeel/protocol/openid-connect/logout/logout-confirm?client_id=sabeel-mobile-app")) {
                GlobalPreferences().clearPrefs();
                LoginScreen().launch(context, isNewTask: true);
              }
            },
            onLoadStop: (controller, url) {
              debugPrint("Final Redirected URL: ${url.toString()}");
            },
          ),
          if (authViewModel.isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
