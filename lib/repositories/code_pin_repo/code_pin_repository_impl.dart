
import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/repositories/code_pin_repo/code_pin_repository.dart';

class CodePinRepositoryImpl implements CodePinRepository {
  final NetworkApiService _apiService = NetworkApiService();

  @override
  Future<dynamic> verifyPincode(String pincode) async {
    try {
      final url = ApiEndPoints.verifyPincode(pincode);

      final response = await _apiService.post(url,null);
      debugPrint("Sending PIN to API: ${ApiEndPoints.verifyPincode}, Data: {pincode: $pincode}");
      return response;
    } catch (e) {
      debugPrint("Repository Error: ${e.toString()}");
      rethrow;
    }
  }
}
