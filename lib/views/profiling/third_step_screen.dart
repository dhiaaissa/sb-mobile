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
  const ThirdStep({super.key});

  @override
  State<ThirdStep> createState() => _ThirdStepState();
}

class _ThirdStepState extends State<ThirdStep> with SingleTickerProviderStateMixin {
  String? _selectedField;
  Map<String, dynamic>? _existingTrainingData;

  bool _hasTraining = true;
  bool _hasDesiredTraining = true;

  TextEditingController _trainingNameController = TextEditingController();

  late AnimationController _controller;
  late Animation<double> _animation;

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

  void  _fetchExistingData() async {
    String? userId = await GlobalPreferences().getUserId();
    if (userId != null) {
      final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
      await viewModel.fetchUserTraining(userId);

      if (viewModel.response.status == Status.completed) {
        setState(() {
          _existingTrainingData = viewModel.response.data;
          _hasTraining = _existingTrainingData?['hasTraining'] ?? false;
          _trainingNameController.text = _existingTrainingData?['trainingName'] ?? '';
          _hasDesiredTraining = _existingTrainingData?['hasDesiredTraining'] ?? false;
          _selectedField = _existingTrainingData?['desiredTrainingName'];
        });
      }
    }
  }

  void _submitTrainingData() async {
    if (_hasDesiredTraining && _selectedField == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("الرجاء اختيار مجال التدريب"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    String? userId = await GlobalPreferences().getUserId();
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("حدث خطأ في جلب معرف المستخدم"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Map<String, dynamic> trainingData = {
      "hasTraining": _hasTraining,
      "trainingName": _hasTraining ? _trainingNameController.text : "",
      "hasDesiredTraining": _hasDesiredTraining,
      "desiredTrainingName": _hasDesiredTraining ? _selectedField : "",
    };

    await Provider.of<ProfilingViewModel>(context, listen: false)
        .uploadUserTraining(userId, trainingData);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم تحديث البيانات بنجاح"),
        backgroundColor: Colors.green,
      ),
    );
  }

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
                  setState(() {
                    _selectedField = field;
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
                Languages.of(context)!.TrainingtitleText1,
                style: GoogleFonts.roboto(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Text( Languages.of(context)!.TrainingtitleText2, style: GoogleFonts.roboto(fontSize: 16)),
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
                  Text(Languages.of(context)!.No, style: GoogleFonts.roboto(fontSize: 16.fSize)),
                  SizedBox(width: 20.h),
                  Radio<bool>(
                    value: true,
                    groupValue: _hasTraining,
                    onChanged: (value) {
                      setState(() => _hasTraining = value!);
                    },
                    activeColor: neutral900,
                  ),
                  Text( Languages.of(context)!.Yes, style: GoogleFonts.roboto(fontSize: 16.fSize)),
                ],
              ),

              if (_hasTraining)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextField(
                    controller: _trainingNameController,
                    decoration: InputDecoration(
                      filled: true,
                      border: OutlineInputBorder(),
                      hintText: Languages.of(context)!.TraininghintText1,
                      hintStyle: TextStyle(color: neutral300),
                      fillColor: primary40,
                    ),
                  ),
                ),


              Text(Languages.of(context)!.TrainingtitleText3, style: GoogleFonts.roboto(fontSize: 16)),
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
                  Text(Languages.of(context)!.No, style: GoogleFonts.roboto(fontSize: 16.fSize)),
                  SizedBox(width: 20.h),
                  Radio<bool>(
                    value: true,
                    groupValue: _hasDesiredTraining,
                    onChanged: (value) {
                      setState(() => _hasDesiredTraining = value!);
                    },
                    activeColor: neutral900,
                  ),
                  Text(Languages.of(context)!.Yes, style: GoogleFonts.roboto(fontSize: 16.fSize)),
                ],
              ),

              if (_hasDesiredTraining)
                GestureDetector(
                  onTap: _showFields,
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
                            _selectedField ?? Languages.of(context)!.TraininghintText2,
                            style: GoogleFonts.roboto(
                              fontSize: 16.fSize,
                              color: _selectedField == null ? Colors.grey : Colors.black,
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

              // Submit button
              ElevatedButton(
                onPressed: _submitTrainingData,
                child: Text("Mettre à jour", style: GoogleFonts.roboto(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
