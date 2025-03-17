
import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/place_sugg.dart';
import 'package:sabeel/models/user_model.dart';

abstract class UserRepository {
  Future<UserModel> getCurrentUser();

  Future<UserModel> updateUserProfile({
    required String id,
    required String dateOfBirth,
    required String maritalStatus,
    required String gender,
    required String secondaryPhoneNumber,
    required String villageName,
    required LocationUserModel location, // New parameter

  });


  Future<String> updateUserProfilePicture({required String filePath});

  Future<List<PlaceSuggestion>> getPlaceSuggestions(String input);
  Future<LocationUserModel?> getPlaceDetails(String placeId);

}
