
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:sabeel/data/local/auth_local_data_source.dart';
import 'package:sabeel/data/remote/auth_remote_data_source.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';

import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  final NetworkApiService _apiService = NetworkApiService();


  AuthRepositoryImpl({
    required this.remote,
    required this.local,
  });

  @override
  Future<void> loginWithCode(String code) async {
    final tokenData = await remote.exchangeCodeForToken(code);

    final idToken = tokenData['id_token'] as String?;
    if (idToken == null) {
      throw Exception('No id_token found in the response');
    }

    final decoded = JwtDecoder.decode(idToken);
    final userId = decoded['sub'] as String?;
    if (userId == null) {
      throw Exception('Failed to extract user ID from the token');
    }

    await local.saveUserId(userId);
  }

  @override
  Future<void> linkPincodeToUser(String pinCode) async {
    final userId = await local.getUserId();
    debugPrint("Retrieved userId: $userId");
    if (userId == null) {
      throw Exception('No user ID found in local storage');
    }
    await remote.linkPincodeToUser(pinCode, userId);
    debugPrint("PIN linking attempted with PIN: $pinCode");
  }
}
