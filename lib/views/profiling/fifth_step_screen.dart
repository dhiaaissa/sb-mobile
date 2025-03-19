import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';

class FifthStep extends StatefulWidget {
  const FifthStep({Key? key}) : super(key: key);

  @override
  State<FifthStep> createState() => FifthStepState();
}

class FifthStepState extends State<FifthStep> {
  bool constraintCustody = false;
  bool constraintFamilySupport = false;
  bool constraintNone = false;
  bool constraintOther = false;
  final TextEditingController constraintOtherController = TextEditingController();

  bool availabilityMorning = false;
  bool availabilityNoon = false;
  bool availabilityEvening = false;
  bool availabilityOther = false;
  final TextEditingController availabilityOtherController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final userVM = context.read<UserViewModel>();
      final profilingVM = context.read<ProfilingViewModel>();

      final userId = userVM.currentUser?.id;
      if (userId == null) return;

      await profilingVM.fetchUserConstraints(userId);

      if (profilingVM.response.status == Status.completed) {
        final data = profilingVM.response.data;
        if (data != null && data is Map<String, dynamic>) {
          final constraintsType = data["constraintsType"] as String?;
          final availabilityType = data["availabilityType"] as String?;
          if (constraintsType != null) {
            setState(() {
              switch (constraintsType) {
                case "حضانة الأطفال":
                  constraintCustody = true;
                  break;
                case "دعم الأسرة":
                  constraintFamilySupport = true;
                  break;
                case "لا توجد قيود":
                  constraintNone = true;
                  break;
                default:
                  constraintOther = true;
                  constraintOtherController.text = constraintsType;
                  break;
              }
            });
          }
          if (availabilityType != null) {
            setState(() {
              switch (availabilityType) {
                case "متاح من 8 صباحاً حتى 12 ظهراً":
                  availabilityMorning = true;
                  break;
                case "متاح من 12 ظهراً حتى 4 عصراً":
                  availabilityNoon = true;
                  break;
                case "متاح من 4 عصراً حتى 8 مساءً":
                  availabilityEvening = true;
                  break;
                default:
                  availabilityOther = true;
                  availabilityOtherController.text = availabilityType;
                  break;
              }
            });
          }
        }
      }
    });
  }

  Future<void> submitStep() async {
    final userVM = context.read<UserViewModel>();
    final profilingVM = context.read<ProfilingViewModel>();

    final userId = userVM.currentUser?.id;
    if (userId == null) {
      throw Exception("معرّف المستخدم غير موجود");
    }

    String finalConstraints = "";
    if (constraintCustody) {
      finalConstraints = "حضانة الأطفال";
    } else if (constraintFamilySupport) {
      finalConstraints = "دعم الأسرة";
    } else if (constraintNone) {
      finalConstraints = "لا توجد قيود";
    } else if (constraintOther) {
      finalConstraints = constraintOtherController.text.trim();
    }

    String finalAvailability = "";
    if (availabilityMorning) {
      finalAvailability = "متاح من 8 صباحاً حتى 12 ظهراً";
    } else if (availabilityNoon) {
      finalAvailability = "متاح من 12 ظهراً حتى 4 عصراً";
    } else if (availabilityEvening) {
      finalAvailability = "متاح من 4 عصراً حتى 8 مساءً";
    } else if (availabilityOther) {
      finalAvailability = availabilityOtherController.text.trim();
    }

    final payload = {
      "constraintsType": finalConstraints,
      "availabilityType": finalAvailability,
    };

    try {
      await profilingVM.uploadUserConstraints(userId, payload);
      if (profilingVM.response.status == Status.error) {
        throw Exception(profilingVM.response.message);
      }
    } catch (e) {
      rethrow;
    }
  }

  /// A custom-styled option tile for better UI/UX.
  Widget _buildOptionTile({
    required String label,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: value ? Colors.green.shade100 : Colors.grey.shade200,
      ),
      child: CheckboxListTile(
        title: Text(label,
            style: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500)),
        value: value,
        onChanged: onChanged,
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: Colors.green,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }

  /// Logic for single selection for constraints.
  void _selectConstraint(String selected) {
    setState(() {
      constraintCustody = false;
      constraintFamilySupport = false;
      constraintNone = false;
      constraintOther = false;
      constraintOtherController.clear();

      switch (selected) {
        case "custody":
          constraintCustody = true;
          break;
        case "family":
          constraintFamilySupport = true;
          break;
        case "none":
          constraintNone = true;
          break;
        case "other":
          constraintOther = true;
          break;
      }
    });
  }

  /// Logic for single selection for availability.
  void _selectAvailability(String selected) {
    setState(() {
      availabilityMorning = false;
      availabilityNoon = false;
      availabilityEvening = false;
      availabilityOther = false;
      availabilityOtherController.clear();

      switch (selected) {
        case "morning":
          availabilityMorning = true;
          break;
        case "noon":
          availabilityNoon = true;
          break;
        case "evening":
          availabilityEvening = true;
          break;
        case "other":
          availabilityOther = true;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "بيانات القيود والتوفر",
            style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          // Constraints Section
          Text("ما هي القيود التي تواجهك؟",
              style: GoogleFonts.roboto(fontSize: 16)),
          const SizedBox(height: 8),
          _buildOptionTile(
            label: "حضانة الأطفال",
            value: constraintCustody,
            onChanged: (val) => _selectConstraint("custody"),
          ),
          _buildOptionTile(
            label: "دعم الأسرة",
            value: constraintFamilySupport,
            onChanged: (val) => _selectConstraint("family"),
          ),
          _buildOptionTile(
            label: "لا توجد قيود",
            value: constraintNone,
            onChanged: (val) => _selectConstraint("none"),
          ),
          _buildOptionTile(
            label: "أخرى",
            value: constraintOther,
            onChanged: (val) => _selectConstraint("other"),
          ),
          if (constraintOther)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextField(
                controller: constraintOtherController,
                decoration: InputDecoration(
                  labelText: "اكتب هنا...",
                  filled: true,
                  fillColor: primary40,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 24),
          // Availability Section
          Text("ما هو وقت التوفر لديك؟",
              style: GoogleFonts.roboto(fontSize: 16)),
          const SizedBox(height: 8),
          _buildOptionTile(
            label: "متاح من 8 صباحاً حتى 12 ظهراً",
            value: availabilityMorning,
            onChanged: (val) => _selectAvailability("morning"),
          ),
          _buildOptionTile(
            label: "متاح من 12 ظهراً حتى 4 عصراً",
            value: availabilityNoon,
            onChanged: (val) => _selectAvailability("noon"),
          ),
          _buildOptionTile(
            label: "متاح من 4 عصراً حتى 8 مساءً",
            value: availabilityEvening,
            onChanged: (val) => _selectAvailability("evening"),
          ),
          _buildOptionTile(
            label: "أخرى",
            value: availabilityOther,
            onChanged: (val) => _selectAvailability("other"),
          ),
          if (availabilityOther)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextField(
                controller: availabilityOtherController,
                decoration: InputDecoration(
                  labelText: "اكتب هنا...",
                  filled: true,
                  fillColor: primary40,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
