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
  State<UpdateProfileStep> createState() => UpdateProfileStepState();
}

class UpdateProfileStepState extends State<UpdateProfileStep> {
  // Controllers for form fields
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final List<String> maritalStatuses = ["SINGLE", "MARRIED", "DIVORCED"];
  String selectedMaritalStatus = "SINGLE";
  String gender = "MALE"; // Default to Male

  List<PlaceSuggestion> suggestions = [];
  LocationUserModel? selectedLocation;

  @override
  void initState() {
    super.initState();

    // Fetch user data on widget load
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadUserData();
    });
  }

  /// Fetches and fills user data into the fields
  Future<void> _loadUserData() async {
    final userVM = context.read<UserViewModel>();
    await userVM.fetchCurrentUser();
    final user = userVM.currentUser;

    if (user != null) {
      setState(() {
        firstNameController.text = user.firstName;
        lastNameController.text = user.lastName;
        phoneController.text = user.phoneNumber ?? "";
        addressController.text = user.location?.address ?? "";
        countryController.text = user.location?.country ?? "";
        dobController.text = ""; // Add user.dateOfBirth if available
        gender =  "MALE";
        selectedMaritalStatus = "SINGLE";
        locationController.text = user.location?.city ?? "";
      });

      print("User Data Loaded: ${user.toJson()}");
    } else {
      print("Error: Failed to fetch user data.");
    }
  }

  /// Updates user profile data
  Future<void> submitStep() async {
    final userVM = context.read<UserViewModel>();

    // Ensure the user selects a valid location
    if (selectedLocation == null) {
      throw Exception("الرجاء اختيار الموقع الجغرافي من الاقتراحات");
    }

    print("Sending Profile Update Request...");

    try {
      final response = await userVM.updateProfile(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        address: addressController.text.trim(),
        dateOfBirth: dobController.text.trim(),
        maritalStatus: selectedMaritalStatus,
        gender: gender,
        country: countryController.text.trim(),
        secondaryPhoneNumber: phoneController.text.trim(),
        villageName: "Dar Chaabane",
        location: selectedLocation!,
      );


      // Refresh user data
      await _loadUserData();
    } catch (error) {
      print("Profile Update Failed: $error");
      throw Exception("تعذر تحديث الملف الشخصي");
    }
  }

  @override
  Widget build(BuildContext context) {
    final userVM = context.watch<UserViewModel>();
    final response = userVM.response;

    // Show loading spinner while fetching data
    if (response.status == Status.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (response.status == Status.error) {
      return Center(
        child: Text(
          response.message ?? "Error",
          style: const TextStyle(color: Colors.red),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "1/5",
                style: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                "Profiling (إنشاء حساب شخصي)",
                style: GoogleFonts.roboto(fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Text(
            "معلومات شخصية",
            style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          _buildTextField("الاسم", firstNameController),
          _buildTextField("اللقب", lastNameController),
          _buildTextField("العمر", dobController),
          _buildTextField("الهاتف", phoneController),
          _buildTextField("العنوان", addressController),

          // Gender selection
          Text("الجنس", style: GoogleFonts.roboto(fontWeight: FontWeight.bold)),
          Row(
            children: [
              _buildRadio("ذكر", "MALE"),
              _buildRadio("أنثى", "FEMALE"),
            ],
          ),
          const SizedBox(height: 8),

          // Marital status dropdown
          Text("الحالة الاجتماعية", style: GoogleFonts.roboto(fontWeight: FontWeight.bold)),
          DropdownButton<String>(
            isExpanded: true,
            value: selectedMaritalStatus,
            items: maritalStatuses.map((status) {
              return DropdownMenuItem<String>(
                value: status,
                child: Text(status),
              );
            }).toList(),
            onChanged: (value) => setState(() => selectedMaritalStatus = value!),
          ),
          const SizedBox(height: 16),

          // Location
          Text("الموقع الجغرافي", style: GoogleFonts.roboto(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _buildLocationField(),

          // Location suggestions
          if (suggestions.isNotEmpty)
            ...suggestions.map((suggestion) => ListTile(
              title: Text(suggestion.description),
              onTap: () async {
                final details = await userVM.getPlaceDetails(suggestion.placeId);
                if (details != null) {
                  setState(() {
                    selectedLocation = details;
                    locationController.text = suggestion.description;
                    suggestions = [];
                  });
                }
              },
            )),
        ],
      ),
    );
  }

  // Helper function to create a text field
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        style: GoogleFonts.roboto(),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade200,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  // Gender radio button builder
  Widget _buildRadio(String text, String value) {
    return Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: gender,
          onChanged: (value) => setState(() => gender = value!),
        ),
        Text(text),
      ],
    );
  }

  // Location input field
  Widget _buildLocationField() {
    return TextField(
      controller: locationController,
      decoration: InputDecoration(hintText: "اكتب اسم المدينة...", filled: true, fillColor: Colors.grey.shade200),
      onChanged: (value) async {
        if (value.trim().isNotEmpty) {
          final userVM = context.read<UserViewModel>();
          suggestions = await userVM.getPlaceSuggestions(value.trim());
          setState(() {});
        }
      },
    );
  }
}
