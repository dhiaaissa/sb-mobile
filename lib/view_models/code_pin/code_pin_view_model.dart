import 'package:flutter/material.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/repositories/code_pin/code_pin_repository.dart';

class CodePinViewModel extends ChangeNotifier {
  final CodePinRepository _repository;

  CodePinViewModel(this._repository);

  ApiResponse<dynamic> _response = ApiResponse.idle();
  ApiResponse<dynamic> get response => _response;

  String? _verifiedPinCode; // Store the verified PIN
  String? get verifiedPinCode => _verifiedPinCode; // Getter to access it

  Future<void> verifyPincode(String pincode) async {
    try {
      debugPrint("Sending PIN: $pincode");

      _response = ApiResponse.loading();
      notifyListeners();

      final result = await _repository.verifyPincode(pincode);

      debugPrint("✅ Server Response: $result");
      _response = ApiResponse.completed(result);

      // Store the verified PIN code
      _verifiedPinCode = pincode;
      debugPrint("🔹 Stored Verified PIN: $_verifiedPinCode");

    } catch (e) {
      debugPrint("❌ ViewModel Error: ${e.toString()}");
      _response = ApiResponse.error("Wrong PIN, please try again");
    }
    notifyListeners();
  }
}
