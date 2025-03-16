import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/place_sugg.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';

class UpdateProfileStep extends StatefulWidget {
  const UpdateProfileStep({Key? key}) : super(key: key);

  @override
  State<UpdateProfileStep> createState() => _UpdateProfileStepState();
}

class _UpdateProfileStepState extends State<UpdateProfileStep> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController  = TextEditingController();
  final TextEditingController phoneController     = TextEditingController();
  final TextEditingController addressController   = TextEditingController();
  final TextEditingController dobController       = TextEditingController();
  final TextEditingController countryController   = TextEditingController();

  // New controller for location autocomplete input
  final TextEditingController locationController = TextEditingController();

  // List of suggestions returned by getPlaceSuggestions
  List<PlaceSuggestion> suggestions = [];
  // The complete location details retrieved via getPlaceDetails
  LocationUserModel? selectedLocation;

  String gender = "MALE";

  @override
  void initState() {
    super.initState();
    // Fetch current user and prepopulate fields if available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userVM = context.read<UserViewModel>();
      userVM.fetchCurrentUser().then((_) {
        final user = userVM.currentUser;
        if (user != null) {
          setState(() {
            firstNameController.text = user.firstName;
            lastNameController.text  = user.lastName;
            phoneController.text     = user.phoneNumber ?? "";
            // Optionally prepopulate address and country
            addressController.text   = user.location?.address ?? "";
            countryController.text   = user.location?.country ?? "";
            gender =  "MALE";
            // Optionally, prepopulate the location input with the city name
            locationController.text  = user.location?.city ?? "";
          });
        }
      }).catchError((error) {
        debugPrint("Error fetching user: $error");
      });
    });
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    dobController.dispose();
    countryController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userVM = context.watch<UserViewModel>();
    final response = userVM.response;

    if (response.status == Status.loading) {
      return const Center(child: CircularProgressIndicator());
    } else if (response.status == Status.error) {
      return Center(
        child: Text(
          response.message ?? "Error",
          style: const TextStyle(color: Colors.red),
        ),
      );
    } else if (response.status == Status.completed) {
      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Display profile picture if available
              if (userVM.currentUser?.profilePicture != null)
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(userVM.currentUser!.profilePicture!),
                )
              else
                const CircleAvatar(
                  radius: 50,
                  child: Icon(Icons.person),
                ),
              const SizedBox(height: 16),
              _buildTextField("First Name", firstNameController),
              _buildTextField("Last Name", lastNameController),
              _buildTextField("Phone Number", phoneController),
              _buildTextField("Address", addressController),
              _buildTextField("Date of Birth (YYYY-MM-DD)", dobController),
              _buildTextField("Country", countryController),
              Row(
                children: [
                  Radio<String>(
                    value: "MALE",
                    groupValue: gender,
                    onChanged: (value) => setState(() => gender = value!),
                  ),
                  const Text("Male"),
                  Radio<String>(
                    value: "FEMALE",
                    groupValue: gender,
                    onChanged: (value) => setState(() => gender = value!),
                  ),
                  const Text("Female"),
                ],
              ),
              const SizedBox(height: 16),
              // New location autocomplete field
              _buildTextField("Location", locationController),
              // Display suggestions if available
              if (suggestions.isNotEmpty)
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: suggestions.length,
                  itemBuilder: (context, index) {
                    final suggestion = suggestions[index];
                    return ListTile(
                      title: Text(suggestion.description),
                      onTap: () async {
                        // When a suggestion is tapped, fetch complete location details.
                        final details = await userVM.getPlaceDetails(suggestion.placeId);
                        if (details != null) {
                          setState(() {
                            selectedLocation = details;
                            // Update the input field with the suggestion description.
                            locationController.text = suggestion.description;
                            // Clear suggestions list.
                            suggestions = [];
                          });
                        }
                      },
                    );
                  },
                ),
              const SizedBox(height: 16),
              // Button to trigger search for location suggestions.
              ElevatedButton(
                onPressed: () async {
                  if (locationController.text.trim().length > 1) {
                    final result = await userVM.getPlaceSuggestions(locationController.text.trim());
                    setState(() {
                      suggestions = result;
                    });
                  } else {
                    setState(() {
                      suggestions = [];
                    });
                  }
                },
                child: const Text("Search Location"),
              ),
              const SizedBox(height: 16),
              // Update Profile button which passes the dynamic location details.
              ElevatedButton(
                onPressed: () {
                  if (selectedLocation != null) {
                    userVM.updateProfile(
                      firstName: firstNameController.text,
                      lastName: lastNameController.text,
                      phoneNumber: phoneController.text,
                      address: addressController.text,
                      dateOfBirth: dobController.text,
                      gender: gender,
                      country: countryController.text,
                      location: selectedLocation!, // dynamic location details from getPlaceDetails
                    );
                  } else {
                    debugPrint("No location selected");
                  }
                },
                child: const Text("Update Profile"),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  final fakeFilePath = "/path/to/new/profile.jpg";
                  userVM.updateProfilePicture(fakeFilePath);
                },
                child: const Text("Update Profile Picture"),
              ),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.roboto(),
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
