import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/AppExceptions.dart';
import 'package:sabeel/data/remote/network/BaseApiService.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/place_sugg.dart';
import 'package:sabeel/models/user_model.dart';
import 'package:sabeel/repositories/user_repo/user_repository_impl.dart';


class UserRepositoryImpl implements UserRepository {
  final BaseApiService _apiService = NetworkApiService();

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final url = ApiEndPoints.getCurrentUser();
      final token = await GlobalPreferences().getToken();

      final response = await _apiService.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },

      );
      return UserModel.fromJson(response);
    } on FetchDataException catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel> updateUserProfile({
    required String id,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String address,
    required String dateOfBirth,
    required String gender,
    required String country,
    required LocationUserModel location,
  }) async {
    try {
      final url = ApiEndPoints.updateUserProfile();
      final token = await GlobalPreferences().getToken();
      debugPrint("token for user update $token");

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      };

      final body = {
        "id": id,
        "firstName": firstName,
        "lastName": lastName,
        "phoneNumber": phoneNumber,
        "address": address,
        "dateOfBirth": dateOfBirth,
        "gender": gender,
        "country": country,
        // Include the location as a nested object:
        "location": {
          "address": location.address,
          "city": location.city,
          "state": location.state,
          "country": location.country,
          "latitude": location.latitude,
          "longitude": location.longitude,
        }
      };

      final response = await _apiService.patch(url, body, headers: headers);
      debugPrint("user update response $response ");
      return UserModel.fromJson(response);
    } on FetchDataException catch (e) {
      rethrow;
    }
  }


  @override
  Future<String> updateUserProfilePicture({required String filePath}) async {
    try {
      final url = ApiEndPoints.updateProfilePicture();
      final headers = <String, String>{};


      final file = await MultipartFile.fromFile(filePath, filename: "profile.jpg");
      final formData = FormData.fromMap({
        "file": file,
      });

      final response = await _apiService.put(url, formData, headers: headers);
      return response["url"] ?? "";
    } on FetchDataException catch (e) {
      rethrow;
    }
  }

  @override
  Future<LocationUserModel?> getPlaceDetails(String placeId) async {
    final url = ApiEndPoints.getPlaceDetails();
    final token = await GlobalPreferences().getToken();
    final headers = {"Authorization": "Bearer $token"};
    final response = await _apiService.get(
      url,
      queryParams: {"placeId": placeId},
      headers: headers,
    );
    if (response != null && response["location"] != null) {
      return LocationUserModel.fromJson(response["location"]);
    }
    return null;
  }

  @override
  Future<List<PlaceSuggestion>> getPlaceSuggestions(String input) async {
    final url = ApiEndPoints.getPlaceSuggestions();
    final token = await GlobalPreferences().getToken();
    final headers = {"Authorization": "Bearer $token"};
    final response = await _apiService.get(
      url,
      queryParams: {"input": input},
      headers: headers,
    );
    // Expecting a List response
    if (response is List) {
      return response
          .map((json) => PlaceSuggestion.fromJson(json))
          .toList();
    }
    return [];
  }


}
