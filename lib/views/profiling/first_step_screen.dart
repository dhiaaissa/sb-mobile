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
  // Controllers for user fields
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController  = TextEditingController();
  final TextEditingController phoneController     = TextEditingController();
  final TextEditingController addressController   = TextEditingController();
  final TextEditingController dobController       = TextEditingController();
  final TextEditingController countryController   = TextEditingController();

  // For marital status (الحالة الاجتماعية), we’ll use a dropdown.
  final List<String> maritalStatuses = ["SINGLE", "MARRIED", "DIVORCED"];
  String selectedMaritalStatus = "SINGLE";

  // For gender (الجنس)
  String gender = "MALE"; // "MALE" or "FEMALE"

  // Location autocomplete
  final TextEditingController locationController = TextEditingController();
  List<PlaceSuggestion> suggestions = [];
  LocationUserModel? selectedLocation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userVM = context.read<UserViewModel>();
      userVM.fetchCurrentUser().then((_) {
        final user = userVM.currentUser;
        if (user != null) {
          setState(() {
            firstNameController.text = user.firstName;
            lastNameController.text  = user.lastName;
            phoneController.text     = user.phoneNumber ?? "";
            addressController.text   = user.location?.address ?? "";
            countryController.text   = user.location?.country ?? "";
            dobController.text       = "";
            gender = "MALE";
            // location field prefill
            locationController.text  = user.location?.city ?? "";
          });
        }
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

    // If loading, show spinner
    if (response.status == Status.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    // If error, show error text
    if (response.status == Status.error) {
      return Center(
        child: Text(
          response.message ?? "Error",
          style: const TextStyle(color: Colors.red),
        ),
      );
    }
    // If data is loaded, show form
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step indicator at the top
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "1/5",
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Profiling (إنشاء حساب شخصي)",
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Title
          Text(
            "معلومات شخصية",
            style: GoogleFonts.roboto(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // First Name + Last Name
          _buildTextField("الاسم", firstNameController),
          _buildTextField("اللقب", lastNameController),
          _buildTextField("العمر", dobController), // or DatePicker if you prefer
          _buildTextField("الهاتف", phoneController),
          // Possibly an email field or address if needed
          _buildTextField("العنوان", addressController),

          // Gender
          Text(
            "الجنس",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              Radio<String>(
                value: "MALE",
                groupValue: gender,
                onChanged: (value) => setState(() => gender = value!),
              ),
              const Text("ذكر"),
              Radio<String>(
                value: "FEMALE",
                groupValue: gender,
                onChanged: (value) => setState(() => gender = value!),
              ),
              const Text("أنثى"),
            ],
          ),
          const SizedBox(height: 8),

          // Marital Status Dropdown
          Text(
            "الحالة الاجتماعية",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
          ),
          DropdownButton<String>(
            isExpanded: true,
            value: selectedMaritalStatus,
            items: maritalStatuses.map((status) {
              return DropdownMenuItem<String>(
                value: status,
                child: Text(status),
              );
            }).toList(),
            onChanged: (value) {
              setState(() => selectedMaritalStatus = value!);
            },
          ),
          const SizedBox(height: 16),

          // Location (autocomplete)
          Text(
            "الموقع الجغرافي",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildLocationField(),

          // Show suggestions if any
          if (suggestions.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: suggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = suggestions[index];
                  return ListTile(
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
                  );
                },
              ),
            ),
          const SizedBox(height: 16),

          // Continue / Update button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                // Validate required fields, e.g. check if selectedLocation != null
                if (selectedLocation == null) {
                  _showDialog(context, "تنبيه", "الرجاء اختيار الموقع الجغرافي");
                  return;
                }

                // Attempt to update
                try {
                  await userVM.updateProfile(
                    firstName: firstNameController.text,
                    lastName: lastNameController.text,
                    phoneNumber: phoneController.text,
                    address: addressController.text,
                    dateOfBirth: dobController.text,
                    maritalStatus: selectedMaritalStatus,
                    gender: gender,
                    country: countryController.text,
                    secondaryPhoneNumber: phoneController.text,
                    villageName: "Dar Chaabane", // Or from user input
                    location: selectedLocation!,
                  );
                  _showDialog(context, "تم بنجاح", "تم تحديث حسابك الشخصي بنجاح!");
                } catch (e) {
                  _showDialog(context, "خطأ", "حدث خطأ أثناء التحديث: $e");
                }
              },
              child: const Text("واصل"),
            ),
          ),
        ],
      ),
    );
  }

  // A text field for everything except location
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        style: GoogleFonts.roboto(),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.roboto(),
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // A specialized text field for location that triggers autocomplete on text change
  Widget _buildLocationField() {
    return TextField(
      controller: locationController,
      style: GoogleFonts.roboto(),
      decoration: InputDecoration(
        hintText: "اكتب اسم المدينة...",
        hintStyle: GoogleFonts.roboto(),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) async {
        if (value.trim().length > 1) {
          final userVM = context.read<UserViewModel>();
          final result = await userVM.getPlaceSuggestions(value.trim());
          setState(() {
            suggestions = result;
          });
        } else {
          setState(() {
            suggestions = [];
          });
        }
      },
    );
  }

  // Simple helper to show an alert dialog
  void _showDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title, style: GoogleFonts.roboto()),
        content: Text(message, style: GoogleFonts.roboto()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("حسناً"),
          ),
        ],
      ),
    );
  }
}
