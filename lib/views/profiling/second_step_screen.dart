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

class SecondStepState extends State<SecondStep> with SingleTickerProviderStateMixin {
  // Selected keys (matching Angular values)
  String? _selectedLevel;
  String? _selectedDiploma;

  Map<String, dynamic>? _existingEducationData;

  late AnimationController _controller;
  late Animation<double> _animation;

  // The list of level keys; these are the same as used in your Angular form.
  final List<String> _mainLevels = [
    "none",
    "primary",
    "secondary",
    "higher",
    "formation",
  ];

  // Display names (you can replace these with a translation function if needed)
  final Map<String, String> _mainLevelsDisplay = {
    "none": "بدون دراسة",
    "primary": "تعليم أساسي (مستوى ابتدائي)",
    "secondary": "تعليم ثانوي (سنة 7، بكالوريا...)",
    "higher": "تعليم جامعي",
    "formation": "تكوين مهني",
  };

  // Diploma options for levels which require them.
  final Map<String, List<String>> _diplomaOptions = {
    "higher": [
      "بدون شهادة",
      "تقني سامي",
      "ماستر",
      "مهندس",
      "دكتوراه",
    ],
    "formation": [
      "CAP",
      "BTP",
      "BTS",
    ],
  };

  // Updated mapping: use the same keys as your web app so that when submitting the education level,
  // the values are exactly: "none", "primary", "secondary", "higher", "formation".
  final Map<String, String> _levelToServer = {
    "none": "none",
    "primary": "primary",
    "secondary": "secondary",
    "higher": "higher",
    "formation": "formation",
  };

  // Mapping for diplomas remains the same as your Angular configuration:
  // “بدون شهادة” -> "NONE", “تقني سامي” -> "BACHELOR", etc.
  final Map<String, String> _diplomaToServer = {
    "بدون شهادة": "NONE",
    "تقني سامي": "BACHELOR",
    "ماستر": "MASTERS",
    "مهندس": "ENGINEERING",
    "دكتوراه": "PHD",
    "CAP": "CAP",
    "BTP": "BTP",
    "BTS": "BTS",
  };

  // Reverse mapping to convert server data back to your internal key.
  late final Map<String, String> _levelFromServer;
  late final Map<String, String> _diplomaFromServer;

  @override
  void initState() {
    super.initState();

    // Build reverse maps for convenience.
    _levelFromServer = {
      for (var entry in _levelToServer.entries) entry.value: entry.key,
    };
    _diplomaFromServer = {
      for (var entry in _diplomaToServer.entries) entry.value: entry.key,
    };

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
          final serverLevel = _existingEducationData?['levelOfEducation'];
          final serverDiploma = _existingEducationData?['typeOfEducation'];

          if (serverLevel != null && _levelFromServer.containsKey(serverLevel)) {
            _selectedLevel = _levelFromServer[serverLevel];
          }
          if (serverDiploma != null && _diplomaFromServer.containsKey(serverDiploma)) {
            _selectedDiploma = _diplomaFromServer[serverDiploma];
          }
        });
      }
    }
  }

  Future<void> submitStep() async {
    if (_selectedLevel == null) {
      throw Exception("الرجاء اختيار المستوى التعليمي");
    }
    // Use the same key values as the web app.
    final serverLevel = _levelToServer[_selectedLevel!];
    String? serverDiploma;
    if (_selectedDiploma != null) {
      serverDiploma = _diplomaToServer[_selectedDiploma!];
    }
    String? userId = await GlobalPreferences().getUserId();
    if (userId == null) {
      throw Exception("حدث خطأ في جلب معرف المستخدم");
    }
    final Map<String, dynamic> educationData = {
      "levelOfEducation": serverLevel,
      "typeOfEducation": serverDiploma,
    };
    final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
    await viewModel.uploadEducationLevel(userId, educationData);
  }

  void _showEducationPicker(List<String> options) {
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
          child: ListView.separated(
            itemCount: options.length,
            separatorBuilder: (context, index) => Divider(color: Colors.grey),
            itemBuilder: (context, index) {
              final diploma = options[index];
              return ListTile(
                leading: Icon(
                  Icons.school,
                  color: Colors.indigo[400],
                ),
                title: Text(
                  diploma,
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  setState(() {
                    _selectedDiploma = diploma;
                  });
                  Navigator.pop(context);
                },
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final localPrimaryColor = Colors.indigo[600];
    final accentColor = Colors.indigo[300];

    return FadeTransition(
      opacity: _animation,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                "الرجاء تحديد مستواك الدراسي",
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: localPrimaryColor,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "المستوى الدراسي",
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 1,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: _mainLevels.map((levelKey) {
                    return RadioListTile<String>(
                      title: Text(
                        _mainLevelsDisplay[levelKey]!,
                        style: GoogleFonts.roboto(fontSize: 15),
                      ),
                      value: levelKey,
                      groupValue: _selectedLevel,
                      activeColor: localPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _selectedLevel = value;
                          _selectedDiploma = null; // Reset diploma on level change
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              // If level requires a diploma, show the diploma picker.
              if (_selectedLevel != null && _diplomaOptions.containsKey(_selectedLevel)) ...[
                Text(
                  "إضافة الشهادة الحاصل عليها",
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {
                    final diplomas = _diplomaOptions[_selectedLevel]!;
                    _showEducationPicker(diplomas);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _selectedDiploma ?? "اختر الشهادة",
                            style: GoogleFonts.roboto(
                              fontSize: 15,
                              color: _selectedDiploma == null ? Colors.grey : Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(
                          Icons.arrow_drop_down,
                          size: 24,
                          color: accentColor,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
