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

      if (currentUser?.location?.latitude != null && currentUser?.location?.longitude != null) {
        await GlobalPreferences().saveLat(currentUser!.location!.latitude!);
        await GlobalPreferences().saveLng(currentUser!.location!.longitude!);
      }

      final lat = await GlobalPreferences().getLat();
      final lang = await GlobalPreferences().getLng();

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
    required String gender,
    required String country,
    required LocationUserModel location, // New dynamic location parameter
  }) async {
    if (currentUser == null) return;
    _response = ApiResponse.loading();
    notifyListeners();
    try {
      final updatedUser = await userRepository.updateUserProfile(
        id: currentUser!.id,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
        address: address,
        dateOfBirth: dateOfBirth,
        gender: gender,
        country: country,
        location: location, // Pass the dynamic location details here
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
