import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/auth_remote_data_source.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/views/auth/logout_page.dart';
import '../../data/remote/ApiEndPoints.dart';
import '../../data/remote/network/BaseApiService.dart';
import '../../view_models/user/user_view_model.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  final BaseApiService _apiService = NetworkApiService();
  final ApiEndPoints _apiEndPoints = ApiEndPoints();


  AuthRepositoryImpl({
    required this.remote,
  });

  @override

  Future<void> loginWithCode(String code,BuildContext context) async {
    final tokenData = await remote.exchangeCodeForToken(code);
    log("Token data: $tokenData");
    String idToken = tokenData['id_token'];
    String accessToken = tokenData['access_token'];
    GlobalPreferences().saveToken(accessToken);
    GlobalPreferences().saveIdToken(idToken);
    GlobalPreferences().saveRefreshToken(tokenData['refresh_token']);
    print("Tok: $idToken");
    if (idToken == null) {
      throw Exception('No id_token found in the response');
    }

    final decoded = JwtDecoder.decode(idToken);
    final userId = decoded['sub'] as String?;
    if (userId == null) {
      throw Exception('Failed to extract user ID from the token');
    }

    // Save the user ID using GlobalPreferences.
    await GlobalPreferences().saveUserId(userId);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userVM = context.read<UserViewModel>();
      userVM.fetchCurrentUser().then((_) {
      }).catchError((error) {
        debugPrint("Error fetching user: $error");
      });
    });

    debugPrint("User ID saved via GlobalPreferences: $userId");
  }

  @override
  Future<void> linkPincodeToUser(String pinCode) async {
    // Retrieve the user ID from GlobalPreferences.
    final userId = await GlobalPreferences().getUserId();
    debugPrint("Retrieved userId: $userId");

    if (userId == null) {
      throw Exception('No user ID found in local storage');
    }

    // Call the remote method to link the PIN code.
    await remote.linkPincodeToUser(pinCode, userId);
    debugPrint("PIN linking attempted with PIN: $pinCode");
  }


  @override
  Future<int> logout() async {
    try {
      final url = dotenv.env['KEYCLOAK_BASE_URL']!+ApiEndPoints.logout();

      Map<String,dynamic> queryParams = {
          "client_id" : dotenv.env['CLIENT_ID'],
          "id_token_hint" :GlobalPreferences().getIdToken(),
      };
      final response = await _apiService.get(url,queryParams: queryParams);
      return 200;
    }catch(e) {
      print(e);
      return 500;
    }
  }
}
