import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
// Replace with your own imports for your view models and models:
import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/place_sugg.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';
import 'package:sabeel/views/profiling/fourth_step_screen.dart';
import 'package:sabeel/views/profiling/second_step_screen.dart';
import 'package:sabeel/views/profiling/third_step_screen.dart';


// Colors and constants

const Color primaryColor = Color(0xFF4D3EAE);
const Color textFieldColor = Color(0xFFF3F3F3);
const Color buttonColor = Color(0xFF2E1E68);

/// ------------------ MULTI FORM PAGE ------------------
class MultiFormPage extends StatefulWidget {
  const MultiFormPage({Key? key}) : super(key: key);

  @override
  State<MultiFormPage> createState() => _MultiFormPageState();
}

class _MultiFormPageState extends State<MultiFormPage> {
  // Track the current step
  int currentStep = 0;
  String gender = "female";
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController locationController = TextEditingController();



  final _updateProfileKey = GlobalKey<UpdateProfileStepState>();

  final _secondStepKey = GlobalKey<SecondStepState>();
   final _thirdStepKey = GlobalKey<ThirdStepState>();
  final _fourthStepKey = GlobalKey<FourthStepState>();

  // List of steps – here we only include UpdateProfileStep.
  List<Widget> get steps => [
    UpdateProfileStep(key: _updateProfileKey),
     SecondStep(key: _secondStepKey),
     ThirdStep(key: _thirdStepKey),
    FourthStep(key: _fourthStepKey),
  ];

  bool get isFirstStep => currentStep == 0;
  bool get isLastStep => currentStep == steps.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading:isFirstStep ? Container(): IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (isFirstStep) {
              Navigator.pop(context);
            } else {
              setState(() => currentStep -= 1);
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Directionality(
          textDirection: TextDirection.rtl, // Right-to-left for Arabic
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProgressBar(),
              const SizedBox(height: 16.0),
              Text(
                "بدايتك الجديدة تبدأ من هنا.",
                style: GoogleFonts.roboto(fontSize: 16.0, color: primaryColor),
              ),
              const SizedBox(height: 24.0),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      clipBehavior: Clip.none,
                      child: ConstrainedBox(
                        constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                        // Display the current step’s widget
                        child: steps[currentStep],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20.0),
              _buildContinueButton(),
              const SizedBox(height: 20.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    final progressValue = (currentStep + 1) / steps.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progressValue,
          backgroundColor: Colors.grey[300],
          color: primaryColor,
        ),
        const SizedBox(height: 8.0),
        Text(
          "${currentStep + 1}/${steps.length}",
          style: GoogleFonts.almarai(fontSize: 14.0, color: Colors.black),
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () async {
              try {
                // Trigger submission logic for the current step
                if (currentStep == 0) {
                  await _updateProfileKey.currentState?.submitStep();
                }
                 else if (currentStep == 1) {
                   await _secondStepKey.currentState?.submitStep();
                } else if (currentStep == 2) {
                   await _thirdStepKey.currentState?.submitStep();
                 } else if (currentStep == 3) {
                   await _fourthStepKey.currentState?.submitStep();
                 }

                // Navigate to next step (or finish)
                if (isLastStep) {
                  _finishForm();
                } else {
                  setState(() => currentStep += 1);
                }
              } catch (e) {
                // Show any errors (for example, field validation errors)
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: Text(
              isLastStep ? "إكمال" : "واصل",
              style: GoogleFonts.roboto(fontSize: 18.0, color: Colors.white),
            ),
          ),
        ),
        if (!isFirstStep) const SizedBox(width: 12.0),
        if (!isFirstStep)
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: buttonColor),
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                setState(() => currentStep -= 1);
              },
              child: Text(
                "رجوع",
                style: GoogleFonts.roboto(fontSize: 18.0, color: buttonColor),
              ),
            ),
          ),
      ],
    );
  }


  void _finishForm() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تم!'),
        content: const Text('شكراً لاكتمال المعلومات.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }
}

class UpdateProfileStep extends StatefulWidget {
  const UpdateProfileStep({Key? key}) : super(key: key);

  @override
  State<UpdateProfileStep> createState() => UpdateProfileStepState();
}

class UpdateProfileStepState extends State<UpdateProfileStep> {
  // Controllers for various text fields
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController  = TextEditingController();
  final TextEditingController phoneController     = TextEditingController();
  final TextEditingController addressController   = TextEditingController();
  final TextEditingController dobController       = TextEditingController();
  final TextEditingController countryController   = TextEditingController();

  final List<String> maritalStatuses = ["SINGLE", "MARRIED", "DIVORCED"];
  String selectedMaritalStatus = "SINGLE";
  String gender = "MALE";

  final TextEditingController locationController = TextEditingController();
  List<PlaceSuggestion> suggestions = [];
  LocationUserModel? selectedLocation;

  @override
  void initState() {
    super.initState();
    // Fetch current user data after the first frame to pre-fill fields.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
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
          dobController.text       = "";
          gender = "MALE";
          selectedMaritalStatus = "SINGLE";
          locationController.text  = user.location?.city ?? "";
        });
      }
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

  Future<void> submitStep() async {
    final userVM = context.read<UserViewModel>();

    print("🚀 Sending Profile Update Request...");

    // Ensure the user has selected a location
    if (selectedLocation == null) {
      print("❌ Error: No location selected.");
      throw Exception("الرجاء اختيار الموقع الجغرافي من الاقتراحات");
    }

    try {
      final response = await userVM.updateProfile(
        firstName: firstNameController.text.trim().isEmpty ? " " : firstNameController.text.trim(),
        lastName: lastNameController.text.trim().isEmpty ? " " : lastNameController.text.trim(),
        phoneNumber: phoneController.text.trim().isEmpty ? " " : phoneController.text.trim(),
        address: addressController.text.trim().isEmpty ? " " : addressController.text.trim(),
        dateOfBirth: dobController.text.trim().isEmpty ? "2000-01-01" : dobController.text.trim(),
        maritalStatus: selectedMaritalStatus,
        gender: gender,
        country: countryController.text.trim().isEmpty ? " " : countryController.text.trim(),
        secondaryPhoneNumber: phoneController.text.trim(),
        villageName: "Dar Chaabane",
        location: selectedLocation!, // Now we are sure it's not null
      );


      // Refresh user data
      await userVM.fetchCurrentUser();
    } catch (error) {
      print("❌ Profile Update Failed: $error");
      throw Exception("تعذر تحديث الملف الشخصي");
    }
  }



  @override
  Widget build(BuildContext context) {
    final userVM = context.watch<UserViewModel>();
    final response = userVM.response;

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
          // Step indicator (for example, "1/5")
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
          Text(
            "معلومات شخصية",
            style: GoogleFonts.roboto(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _buildTextField("الاسم", firstNameController),
          _buildTextField("اللقب", lastNameController),
          _buildTextField("العمر", dobController),
          _buildTextField("الهاتف", phoneController),
          _buildTextField("العنوان", addressController),
          // Gender selection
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
          // Marital status dropdown
          Text(
            "الحالة الاجتماعية",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
          ),
          DropdownButton<String>(
            isExpanded: true,
            value: selectedMaritalStatus,
            items: maritalStatuses
                .map((status) => DropdownMenuItem<String>(
              value: status,
              child: Text(status),
            ))
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedMaritalStatus = value!;
              });
            },
          ),
          const SizedBox(height: 16),
          // Location field with suggestions
          Text(
            "الموقع الجغرافي",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildLocationField(),
          // Display suggestions (if any)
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
                      // When a suggestion is tapped, fetch detailed location info.
                      final details =
                      await userVM.getPlaceDetails(suggestion.placeId);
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

  // A helper method to build a text field with extra padding.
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
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // A helper method to build the location field.
  Widget _buildLocationField() {
    return TextField(
      controller: locationController,
      style: GoogleFonts.roboto(),
      decoration: InputDecoration(
        hintText: "اكتب اسم المدينة...",
        hintStyle: GoogleFonts.roboto(),
        filled: true,
        fillColor: Colors.grey.shade200,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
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
}
