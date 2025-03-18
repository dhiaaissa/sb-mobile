
import 'package:flutter/cupertino.dart';

import 'package:flutter/foundation.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/repositories/auth_repo/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository authRepository;

  ApiResponse<dynamic> _response = ApiResponse.loading();
  ApiResponse<dynamic> get response => _response;

  AuthViewModel({required this.authRepository});

  bool get isLoading => _response.status == Status.idle;
  String? get errorMessage => _response.status == Status.error ? _response.message : null;
  bool get isCompleted => _response.status == Status.completed;


  Future<void> login(String code,BuildContext context) async {
    try {
      _response = ApiResponse.loading();
      notifyListeners();
      await authRepository.loginWithCode(code,context);


      _response = ApiResponse.completed("Login success");
    } catch (e) {
      debugPrint("ViewModel Error: ${e.toString()}");
      _response = ApiResponse.error("Login failed: ${e.toString()}");
    } finally {
      notifyListeners();
    }
  }

  Future<void> linkPin(String pinCode) async {
    try {
      _response = ApiResponse.loading();
      notifyListeners();

      await authRepository.linkPincodeToUser(pinCode);
      _response = ApiResponse.completed("PIN linked successfully");
    } catch (e) {
      debugPrint("ViewModel Error (linkPin): ${e.toString()}");
      _response = ApiResponse.error("Linking PIN failed: ${e.toString()}");
    } finally {
      notifyListeners();
    }
  }

  Future<int> logout() async {
    try {
      int statusCode =  await authRepository.logout();
      notifyListeners();
      return statusCode;
    }catch(e){
      print(e);
      return 500;
    }

  }

}
