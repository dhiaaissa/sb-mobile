import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/auth_remote_data_source.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';

import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  final NetworkApiService _apiService = NetworkApiService();


  AuthRepositoryImpl({
    required this.remote,
  });

  @override
  Future<void> loginWithCode(String code) async {
    final tokenData = await remote.exchangeCodeForToken(code);
    debugPrint("code keycloak : $tokenData");
    String idToken = tokenData['id_token'];
    GlobalPreferences().saveToken(idToken);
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
}
