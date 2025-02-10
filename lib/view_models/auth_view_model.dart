import 'package:flutter/foundation.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:sabeel/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AuthViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  Future<TokenResponse?> exchangeCodeForTokens(String code) async {
    try {
      _isLoading = true;
      notifyListeners();

      final tokens = await _authRepository.loginWithCode(code);
      return tokens;
    } catch (e) {

      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
