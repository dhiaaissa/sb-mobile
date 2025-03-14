abstract class AuthRepository {
  Future<void> loginWithCode(String code);

  Future<void> linkPincodeToUser(String pinCode);
  Future<int> logout();
}
