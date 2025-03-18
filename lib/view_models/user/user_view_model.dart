import 'package:flutter/material.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/user_model.dart';
import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/place_sugg.dart';

import 'package:sabeel/repositories/user_repo/user_repository_impl.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository userRepository;
  UserModel? currentUser;

  ApiResponse<dynamic> _response = ApiResponse.loading();
  ApiResponse<dynamic> get response => _response;

  UserViewModel(this.userRepository);

  Future<void> fetchCurrentUser() async {
    _response = ApiResponse.loading();
    notifyListeners();
    try {
      currentUser = await userRepository.getCurrentUser();
      debugPrint(" lat: ${currentUser?.location?.lat}, lng: ${currentUser?.location?.lng}");
      if (currentUser?.location?.lat != null && currentUser?.location?.lng != null) {
        await GlobalPreferences().saveLat(currentUser!.location!.lat!);
        await GlobalPreferences().saveLng(currentUser!.location!.lng!);
      }
      await GlobalPreferences().saveName(currentUser!.firstName);
      await GlobalPreferences().saveFullName(currentUser!.fullName! );
      await GlobalPreferences().saveUserEmail(currentUser!.email!);
      await GlobalPreferences().saveProfilePicture(currentUser!.profilePicture ?? "null");
      _response = ApiResponse.completed(currentUser);
    } catch (e) {
      _response = ApiResponse.error("WRONG DATA");
    } finally {
      notifyListeners();
    }
  }

  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String address,
    required String dateOfBirth,
    required String maritalStatus,
    required String gender,
    required String country,
    required String secondaryPhoneNumber,
    required String villageName,
    required LocationUserModel location, // dynamic location parameter
  }) async {
    if (currentUser == null) return;
    _response = ApiResponse.loading();
    notifyListeners();
    try {
      final updatedUser = await userRepository.updateUserProfile(
        id: currentUser!.id,
        dateOfBirth: dateOfBirth,
        maritalStatus: maritalStatus,
        gender: gender,
        secondaryPhoneNumber: secondaryPhoneNumber,
        villageName: villageName,
        location: location,
      );
      currentUser = updatedUser;

      debugPrint("current user view model $currentUser ");
      _response = ApiResponse.completed(currentUser);


    } catch (e) {
      _response = ApiResponse.error("WRONG DATA");
    } finally {
      notifyListeners();
    }
  }

  Future<void> updateProfilePicture(String filePath) async {
    _response = ApiResponse.loading();
    notifyListeners();
    try {
      final newUrl = await userRepository.updateUserProfilePicture(filePath: filePath);
      if (currentUser != null) {
        currentUser = currentUser!.copyWith(profilePicture: newUrl);
      }
      _response = ApiResponse.completed(newUrl);
    } catch (e) {
      _response = ApiResponse.error("WRONG DATA");
    } finally {
      notifyListeners();
    }
  }

  // New methods to handle the location autocomplete APIs

  /// Fetches a list of place suggestions based on user input.
  Future<List<PlaceSuggestion>> getPlaceSuggestions(String input) async {
    return await userRepository.getPlaceSuggestions(input);
  }

  /// Fetches complete location details based on the place ID.
  Future<LocationUserModel?> getPlaceDetails(String placeId) async {
    return await userRepository.getPlaceDetails(placeId);
  }
}
