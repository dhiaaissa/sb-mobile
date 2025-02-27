import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/utils/size_utils.dart';

class ThirdStep extends StatefulWidget {
  const ThirdStep({super.key});

  @override
  State<ThirdStep> createState() => _ThirdStepState();
}



class _ThirdStepState extends State<ThirdStep> with SingleTickerProviderStateMixin {
  String? _selectedField;

  bool selectedValue1 = true;
  bool selectedValue2 = true;


  bool _isYesSelectedOutdoor = false;
  bool _isYesDesiredTraining = false;



  TextEditingController _inputFieldController = TextEditingController();



  late AnimationController _controller;
  late Animation<double> _animation;


  final List<String> _Fields = [
    "Niveau secondaire (7ème, baccalauréat...)",
    "Formation technique ou professionnelle",
    "Université (Licence, Master...)",
  ];



  @override
  void initState() {
    super.initState();
    _isYesSelectedOutdoor = true;
    _isYesDesiredTraining = true;
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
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
          height: 400.v, // Responsive height
          child: ListView(
            children: _Fields.map((field) {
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
                "Titile",
                style: GoogleFonts.roboto(
                  fontSize: 18.fSize,fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 24),
              Text("Titile", style: GoogleFonts.roboto(fontSize: 16)),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Radio<bool>(
                    value: false, // Represents "No"
                    groupValue: selectedValue1,
                    onChanged: (value) {
                      setState(() {
                        selectedValue1 = value!;
                        _isYesSelectedOutdoor = false;// Update the selected value
                      });
                    },
                    activeColor: neutral900,
                  ),
                  Text("لا", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                  SizedBox(width: 20.h),
                  Radio<bool>(
                    value: true,
                    groupValue: selectedValue1,
                    onChanged: (value) {
                      setState(() {
                        selectedValue1 = value!;
                        _isYesSelectedOutdoor = true;

                      });
                    },
                    activeColor: neutral900,
                  ),
                  Text("نعم", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                ],
              ),

              if (_isYesSelectedOutdoor)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextField(
                    controller: _inputFieldController,
                    decoration: InputDecoration(
                      filled: true, // Enable filling the background
                      border: OutlineInputBorder(),
                      hintText: "أدخل التفاصيل",
                      hintStyle: TextStyle(color: neutral300),
                      fillColor: primary40, // Set your desired background color

                    ),
                  ),
                ),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Radio<bool>(
                    value: false, // Represents "No"
                    groupValue: selectedValue2,
                    onChanged: (value) {
                      setState(() {
                        selectedValue2 = value!;
                        _isYesDesiredTraining = false;// Update the selected value
                      });
                    },
                    activeColor: neutral900,
                  ),
                  Text("لا", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                  SizedBox(width: 20.h),
                  Radio<bool>(
                    value: true,
                    groupValue: selectedValue2,
                    onChanged: (value) {
                      setState(() {
                        selectedValue2 = value!;
                        _isYesDesiredTraining = true;

                      });
                    },
                    activeColor: neutral900,
                  ),
                  Text("نعم", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                ],
              ),

              if (_isYesDesiredTraining)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child:  GestureDetector(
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
                          // **Selected Text / Default Placeholder**
                          Expanded(
                            child: Text(
                              _selectedField ?? "اختر المستوى التعليمي",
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
                ),


            ],
          ),
        ) ,
      ),
    );
  }
}