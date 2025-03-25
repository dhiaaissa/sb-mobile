import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/languages/language.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';

class ThirdStep extends StatefulWidget {
  const ThirdStep({Key? key}) : super(key: key);

  @override
  State<ThirdStep> createState() => ThirdStepState();
}

class ThirdStepState extends State<ThirdStep> with SingleTickerProviderStateMixin {
  // User training info
  bool _hasTraining = false;
  bool _hasDesiredTraining = false;

  // The training the user already has
  final TextEditingController _trainingNameController = TextEditingController();

  // The training field the user wants (if any)
  String? _selectedField;

  // Fetched from server to display existing data
  Map<String, dynamic>? _existingTrainingData;

  // Simple animation
  late AnimationController _controller;
  late Animation<double> _animation;

  // Some example fields to pick from
  final List<String> _fields = [
    "Informatique",
    "Éducation",
    "Santé",
    "Ingénierie",
    "Commerce",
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
    _trainingNameController.dispose();
    super.dispose();
  }

  /// Fetch existing user training data from the server
  Future<void> _fetchExistingData() async {
    final userId = await GlobalPreferences().getUserId();
    if (userId == null) return;

    final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
    await viewModel.fetchUserTraining(userId);

    if (viewModel.response.status == Status.completed) {
      setState(() {
        _existingTrainingData = viewModel.response.data;
        _hasTraining = _existingTrainingData?['hasTraining'] ?? false;
        _trainingNameController.text =
            _existingTrainingData?['trainingName'] ?? '';
        _hasDesiredTraining =
            _existingTrainingData?['hasDesiredTraining'] ?? false;
        _selectedField = _existingTrainingData?['desiredTrainingName'];
      });
    }
  }

  /// Send data to the server (PUT /api/v1/users/profile/training)
  Future<void> submitStep() async {
    // If user says they *want* training but never chose a field
    if (_hasDesiredTraining && _selectedField == null) {
      throw Exception("الرجاء اختيار مجال التدريب");
    }

    final userId = await GlobalPreferences().getUserId();
    if (userId == null) {
      throw Exception("حدث خطأ في جلب معرف المستخدم");
    }

    // Build request body
    final Map<String, dynamic> trainingData = {
      "hasTraining": _hasTraining,
      "trainingName": _hasTraining ? _trainingNameController.text : "",
      "hasDesiredTraining": _hasDesiredTraining,
      "desiredTrainingName": _hasDesiredTraining ? _selectedField : "",
    };

    // Perform PUT request via your ViewModel
    final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
    await viewModel.uploadUserTraining(userId, trainingData);
  }

  /// Show a bottom sheet to pick a training field
  void _showFields() {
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
            children: _fields.map((field) {
              return ListTile(
                title: Text(
                  field,
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  setState(() => _selectedField = field);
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
              // 1) "Do you already have training?"
              Text(
                Languages.of(context)!.TrainingtitleText1,
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                Languages.of(context)!.TrainingtitleText2,
                style: GoogleFonts.roboto(fontSize: 16),
              ),
              Row(
                children: [
                  Radio<bool>(
                    value: false,
                    groupValue: _hasTraining,
                    onChanged: (value) {
                      setState(() => _hasTraining = value!);
                    },
                    activeColor: neutral900,
                  ),
                  Text(
                    Languages.of(context)!.No,
                    style: GoogleFonts.roboto(fontSize: 16),
                  ),
                  const SizedBox(width: 20),
                  Radio<bool>(
                    value: true,
                    groupValue: _hasTraining,
                    onChanged: (value) {
                      setState(() => _hasTraining = value!);
                    },
                    activeColor: neutral900,
                  ),
                  Text(
                    Languages.of(context)!.Yes,
                    style: GoogleFonts.roboto(fontSize: 16),
                  ),
                ],
              ),

              // If user *does* have training, show a text field
              if (_hasTraining)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: TextField(
                    controller: _trainingNameController,
                    decoration: InputDecoration(
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: Languages.of(context)!.TraininghintText1,
                      hintStyle: const TextStyle(color: neutral300),
                      fillColor: primary40,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              // 2) "Do you want a future training?"
              Text(
                Languages.of(context)!.TrainingtitleText3,
                style: GoogleFonts.roboto(fontSize: 16),
              ),
              Row(
                children: [
                  Radio<bool>(
                    value: false,
                    groupValue: _hasDesiredTraining,
                    onChanged: (value) {
                      setState(() => _hasDesiredTraining = value!);
                    },
                    activeColor: neutral900,
                  ),
                  Text(
                    Languages.of(context)!.No,
                    style: GoogleFonts.roboto(fontSize: 16),
                  ),
                  const SizedBox(width: 20),
                  Radio<bool>(
                    value: true,
                    groupValue: _hasDesiredTraining,
                    onChanged: (value) {
                      setState(() => _hasDesiredTraining = value!);
                    },
                    activeColor: neutral900,
                  ),
                  Text(
                    Languages.of(context)!.Yes,
                    style: GoogleFonts.roboto(fontSize: 16),
                  ),
                ],
              ),

              // If user *does* want future training, show a dropdown
              if (_hasDesiredTraining)
                GestureDetector(
                  onTap: _showFields,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _selectedField ??
                                Languages.of(context)!.TraininghintText2,
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              color: _selectedField == null
                                  ? Colors.grey
                                  : Colors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down, size: 24),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 24),

              // 3) A "Submit" or "Update" button to call submitStep()
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () async {
                    try {
                      await submitStep();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Training info updated successfully!"),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Error: ${e.toString()}"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: Text(
                    "Submit",
                    style: GoogleFonts.roboto(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
