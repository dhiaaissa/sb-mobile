import 'package:flutter/cupertino.dart';

abstract class AuthRepository {
  Future<void> loginWithCode(String code,BuildContext context);
  Future<void> linkPincodeToUser(String pinCode);
  Future<int> logout();

}
