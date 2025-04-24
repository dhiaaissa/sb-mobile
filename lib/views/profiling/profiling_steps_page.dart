import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'dart:math' as math;
import 'package:sabeel/models/locationModel.dart';
import 'package:sabeel/models/place_sugg.dart';
import 'package:sabeel/shared_widget/app_bar.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';
import 'package:sabeel/views/home_page/home_view.dart';
import 'package:sabeel/views/profiling/fifth_step_screen.dart';
import 'package:sabeel/views/profiling/fourth_step_screen.dart';
import 'package:sabeel/views/profiling/second_step_screen.dart';
import 'package:sabeel/views/profiling/third_step_screen.dart';

import '../home_page/home_view.dart';


// Colors and constants

const Color primaryColor = Color(0xFF4D3EAE);
const Color textFieldColor = Color(0xFFF3F3F3);
const Color buttonColor = Color(0xFF2E1E68);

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
  final _fifthStepKey = GlobalKey<FifthStepState>(); // <-- Add this

  // List of steps – UpdateProfileStep is the first.
  List<Widget> get steps => [
    UpdateProfileStep(key: _updateProfileKey),
    SecondStep(key: _secondStepKey),
    ThirdStep(key: _thirdStepKey),
    FourthStep(key: _fourthStepKey),
    FifthStep(key: _fifthStepKey),

  ];

  bool get isFirstStep => currentStep == 0;
  bool get isLastStep => currentStep == steps.length - 1;

  @override
  Widget build(BuildContext context) {
    return SabeelScaffold(
      showTopBar: false,
      showDrawer: false,
      useBackgroundImage: true,
      headerTitle: isFirstStep ? null : "الملف الشخصي",
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              if (isFirstStep)
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(math.pi),
                      child: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                    onPressed: () {
                      HomePage(index: 1).launch(context, isNewTask: true);
                    },
                  ),
                ),

              /// Progress Bar
              _buildProgressBar(),

              const SizedBox(height: 16),
              Text(
                "بدايتك الجديدة تبدأ من هنا.",
                style: GoogleFonts.roboto(fontSize: 16.0, color: primaryColor),
              ),
              const SizedBox(height: 24.0),

              Expanded(
                child: SingleChildScrollView(
                  child: steps[currentStep],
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
                } else if (currentStep == 1) {
                  await _secondStepKey.currentState?.submitStep();
                } else if (currentStep == 2) {
                  await _thirdStepKey.currentState?.submitStep();
                } else if (currentStep == 3) {
                  await _fourthStepKey.currentState?.submitStep();
                } else if (currentStep == 4) {
                  await _fifthStepKey.currentState?.submitStep();
                }

                if (isLastStep) {
                  _finishForm();
                } else {
                  setState(() => currentStep += 1);
                }
              } catch (e) {
                // Show any errors (e.g., field validation errors)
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
        if (!isFirstStep) ...[
          const SizedBox(width: 12.0),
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
        if (currentStep >= 2) ...[
          const SizedBox(width: 12.0),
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
                if (isLastStep) {
                  _finishForm();
                } else {
                  setState(() => currentStep += 1);
                }
              },
              child: Text(
                "تخطي",
                style: GoogleFonts.roboto(fontSize: 18.0, color: buttonColor),
              ),
            ),
          ),
        ],
      ],
    );
  }




  void _finishForm() async {
    await GlobalPreferences().saveIsProfileCompleted(true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث الملف الشخصي بنجاح')),
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => HomePage(key: UniqueKey())),
          (Route<dynamic> route) => false,
    );
  }


}

class UpdateProfileStep extends StatefulWidget {
  const UpdateProfileStep({Key? key}) : super(key: key);

  @override
  State<UpdateProfileStep> createState() => UpdateProfileStepState();
}

class UpdateProfileStepState extends State<UpdateProfileStep> {
  // UI controllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController  = TextEditingController();
  final TextEditingController phoneController     = TextEditingController();
  final TextEditingController addressController   = TextEditingController();
  final TextEditingController dobController       = TextEditingController();
  final TextEditingController countryController   = TextEditingController();
  final TextEditingController locationController  = TextEditingController();

  // For dropdown selection – these fields are relevant to the API payload.
  final List<String> maritalStatuses = ["SINGLE", "MARRIED", "DIVORCED"];
  String selectedMaritalStatus = "SINGLE";
  String gender = "MALE";

  List<PlaceSuggestion> suggestions = [];
  LocationUserModel? selectedLocation;

  // New: Holds the file for the selected profile image
  File? _profileImageFile;

  @override
  void initState() {
    super.initState();
    // Pre-fill fields with current user data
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
          dobController.text       = user.dateOfBirth ?? "2000-01-01";
          gender                   = (user.gender ?? "MALE").toUpperCase();
          locationController.text  = user.location?.city ?? "";
          selectedLocation         = user.location;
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

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImageFile = File(pickedFile.path);
      });
      // Call the view model to update the profile picture
      await context.read<UserViewModel>().updateProfilePicture(pickedFile.path);
    }
  }

  Future<void> submitStep() async {
    final userVM = context.read<UserViewModel>();

    if (selectedLocation == null) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('تنبيه'),
          content: const Text(
              'لم تقم بتحديد الموقع الجغرافي. هل تريد المتابعة بدون تحديد الموقع؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('متابعة'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    } else {
      final currentCity = selectedLocation!.city ?? '';
      if (locationController.text.isNotEmpty &&
          locationController.text.trim() != currentCity.trim()) {
        final confirmChange = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('تغيير الموقع'),
            content: Text(
              'موقعك الحالي هو "$currentCity". هل تريد تغييره إلى "${locationController.text}"؟',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('لا'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('نعم'),
              ),
            ],
          ),
        );
        if (confirmChange != true) {
          locationController.text = currentCity;
          return;
        }
      }
    }

    try {
      await userVM.updateProfile(
        dateOfBirth: dobController.text.trim(),
        firstName: firstNameController.text,
        gender: gender,
        phoneNumber: phoneController.text.trim(),
        lastName: lastNameController.text,
        location: selectedLocation!,
      );
      await userVM.fetchCurrentUser();
    } catch (error) {
      throw Exception("تعذر تحديث الملف الشخصي: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    final userVM = context.watch<UserViewModel>();
    final response = userVM.response;
    // Get the current profile picture URL if available.
    String? profilePictureUrl = userVM.currentUser?.profilePicture;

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

    Widget profileImageWidget = GestureDetector(
      onTap: _pickImage,
      child: CircleAvatar(
        radius: 50,
        backgroundImage: _profileImageFile != null
            ? FileImage(_profileImageFile!)
            : (profilePictureUrl != null && profilePictureUrl != "null"
            ? NetworkImage(profilePictureUrl) as ImageProvider
            : const AssetImage('assets/logo.png')),
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Display the profile image at the top (centered)
          Center(child: profileImageWidget),
          const SizedBox(height: 16),
          Text(
            "معلومات شخصية",
            style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildTextField("الاسم", firstNameController, ""),
          _buildTextField("اللقب", lastNameController, ""),
          _buildTextField("العمر", dobController, ""),
          _buildTextField("الهاتف", phoneController, ""),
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
          const SizedBox(height: 16),
          Text(
            "الموقع الجغرافي",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildLocationField(),
          // Display suggestions if available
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

  Widget _buildTextField(
      String label, TextEditingController controller, String hintText) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.v),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hintText,
          hintStyle: GoogleFonts.roboto(color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFFF3F3F3),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // Helper method to build the location input field.
  Widget _buildLocationField() {
    return TextField(
      controller: locationController,
      style: GoogleFonts.roboto(),
      decoration: InputDecoration(
        hintText: "اكتب اسم المدينة...",
        hintStyle: GoogleFonts.roboto(),
        filled: true,
        fillColor: Colors.grey.shade200,
        contentPadding:
        const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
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
