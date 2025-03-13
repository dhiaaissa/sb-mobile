
import 'package:sabeel/models/user_model.dart';

abstract class UserRepository {
  Future<UserModel> getCurrentUser();

  Future<UserModel> updateUserProfile({
    required String id,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String address,
    required String dateOfBirth,
    required String gender,
    required String country,
  });


  Future<String> updateUserProfilePicture({required String filePath});
}
