import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';
import 'package:sabeel/utils/size_utils.dart';

class SecondStep extends StatefulWidget {
  const SecondStep({Key? key}) : super(key: key);

  @override
  State<SecondStep> createState() => SecondStepState();
}

class SecondStepState extends State<SecondStep>
    with SingleTickerProviderStateMixin {
  String? _selectedLevel;
  String? _selectedType;

  Map<String, dynamic>? _existingEducationData;

  late AnimationController _controller;
  late Animation<double> _animation;

  final List<String> _educationLevels = [
    "Niveau secondaire (7ème, baccalauréat...)",
    "Formation technique ou professionnelle",
    "Université (Licence, Master...)",
  ];

  final List<String> _educationTypes = [
    "Baccalauréat",
    "Diplôme professionnel",
    "Licence",
    "Master",
    "Doctorat",
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
    _fetchExistingData();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _fetchExistingData() async {
    String? userId = await GlobalPreferences().getUserId();
    if (userId != null) {
      final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
      await viewModel.fetchEducationData(userId);

      if (viewModel.response.status == Status.completed) {
        setState(() {
          _existingEducationData = viewModel.response.data;
          _selectedLevel = _existingEducationData?['levelOfEducation'];
          _selectedType = _existingEducationData?['typeOfEducation'];
        });
      }
    }
  }

  // ------------------ MAIN SUBMISSION METHOD ------------------
  Future<void> submitStep() async {
    // Validate
    if (_selectedLevel == null || _selectedType == null) {
      throw Exception("الرجاء اختيار المستوى التعليمي ونوع التعليم");
    }

    String? userId = await GlobalPreferences().getUserId();
    if (userId == null) {
      throw Exception("حدث خطأ في جلب معرف المستخدم");
    }

    Map<String, dynamic> educationData = {
      "levelOfEducation": _selectedLevel,
      "typeOfEducation": _selectedType,
    };

    final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
    await viewModel.uploadEducationLevel(userId, educationData);
  }
  // -----------------------------------------------------------

  void _showLevelPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.h)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16.h),
          height: 400.v,
          child: ListView(
            children: _educationLevels.map((level) {
              return ListTile(
                title: Text(
                  level,
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  setState(() {
                    _selectedLevel = level;
                  });
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showEducationPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.h)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16.h),
          height: 400.v,
          child: ListView(
            children: _educationTypes.map((type) {
              return ListTile(
                title: Text(
                  type,
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  setState(() {
                    _selectedType = type;
                  });
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "الرجاء إدخال معلومات المستوى التعليمي",
                style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              // LEVEL OF EDUCATION
              Text("اختر المستوى التعليمي", style: GoogleFonts.roboto(fontSize: 16)),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _showLevelPicker,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _selectedLevel ?? "اختر المستوى التعليمي",
                          style: GoogleFonts.roboto(
                            fontSize: 16.fSize,
                            color: _selectedLevel == null ? Colors.grey : Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, size: 24.h),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // TYPE OF EDUCATION
              Text("نوع التعليم", style: GoogleFonts.roboto(fontSize: 16)),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _showEducationPicker,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _selectedType ?? "اختر نوع التعليم",
                          style: GoogleFonts.roboto(
                            fontSize: 16.fSize,
                            color: _selectedType == null ? Colors.grey : Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, size: 24.h),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // The local "update" button is removed. The parent now calls submitStep().
            ],
          ),
        ),
      ),
    );
  }
}
