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
  // Although these controllers exist, only some fields are sent to the API.

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController  = TextEditingController();
  final TextEditingController phoneController     = TextEditingController();
  final TextEditingController addressController   = TextEditingController();
  final TextEditingController dobController       = TextEditingController();
  final TextEditingController countryController   = TextEditingController();
  final TextEditingController locationController  = TextEditingController();

  final List<String> maritalStatuses = ["SINGLE", "MARRIED", "DIVORCED"];
  String selectedMaritalStatus = "SINGLE";
  String gender = "MALE";

  List<PlaceSuggestion> suggestions = [];
  LocationUserModel? selectedLocation;

  @override
  void initState() {
    super.initState();
    // Load current user data to pre-fill fields
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadUserData();
    });
  }

  Future<void> _loadUserData() async {
    final userVM = context.read<UserViewModel>();
    await userVM.fetchCurrentUser();
    final user = userVM.currentUser;

    if (user != null) {
      setState(() {
        firstNameController.text = user.firstName;
        lastNameController.text  = user.lastName;
        phoneController.text     = user.phoneNumber ?? "";
        addressController.text   = user.location?.address ?? "";
        countryController.text   = user.location?.country ?? "";
        dobController.text       = user.dateOfBirth ?? "2000-01-01";
        gender                   = (user.gender ?? "MALE").toUpperCase();
        selectedMaritalStatus    = user.maritalStatus ?? "SINGLE";
        locationController.text  = user.location?.city ?? "";
      });
    }
  }

  Future<void> submitStep() async {
    final userVM = context.read<UserViewModel>();

    if (selectedLocation == null) {
      throw Exception("الرجاء اختيار الموقع الجغرافي من الاقتراحات");
    }

    try {
      // Note: Only the fields required by the API are sent.
      await userVM.updateProfile(
        dateOfBirth: dobController.text.trim(),
        maritalStatus: selectedMaritalStatus,
        gender: gender,
        secondaryPhoneNumber: phoneController.text.trim(),
        villageName: "Dar Chaabane",
        location: selectedLocation!,
      );
      await _loadUserData();
    } catch (e) {
      throw Exception("تعذر تحديث الملف الشخصي: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final userVM = context.watch<UserViewModel>();
    final apiResponse = userVM.response;

    if (apiResponse.status == Status.loading) {

      return const Center(child: CircularProgressIndicator());
    } else if (apiResponse.status == Status.error) {
      return Center(
        child: Text(apiResponse.message ?? "Error", style: const TextStyle(color: Colors.red)),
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
              Text("1/5", style: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Profiling (إنشاء حساب شخصي)", style: GoogleFonts.roboto(fontSize: 14)),
            ],
          ),
          const SizedBox(height: 16),
          Text("معلومات شخصية", style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold)),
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
          // Location field with suggestions
          Text("الموقع الجغرافي", style: GoogleFonts.roboto(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _buildLocationField(),
          if (suggestions.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 8),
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
        ],
      ),
    );
  }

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

  Widget _buildRadio(String text, String value) {
    return Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: gender,
          onChanged: (val) => setState(() => gender = val!),
        ),
        Text(text),
      ],
    );
  }

  Widget _buildLocationField() {
    return TextField(
      controller: locationController,
      style: GoogleFonts.roboto(),
      decoration: InputDecoration(
        hintText: "اكتب اسم المدينة...",
        filled: true,
        fillColor: Colors.grey.shade200,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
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
}
