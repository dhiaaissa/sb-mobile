import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';

class FifthStep extends StatefulWidget {
  const FifthStep({super.key});

  @override
  State<FifthStep> createState() => _FifthStepState();
}

class _FifthStepState extends State<FifthStep> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool checkBoxValue = false; // Define the checkbox value

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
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

              Text("اختر المستوى التعليمي", style: GoogleFonts.roboto(fontSize: 16)),
              const SizedBox(height: 12),


              Container(
                alignment: Alignment.topRight,
                decoration: BoxDecoration(
                  color: primary40, // Light background
                  borderRadius: BorderRadius.circular(10), // Rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: neutral200,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: ListTile(
                  leading: Checkbox(
                    value: checkBoxValue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    activeColor: Colors.green,
                    onChanged: (bool? newValue) {
                      setState(() {
                        checkBoxValue = newValue!;
                      });
                    },
                  ),
                  title: Text(
                    'أنا أكملت تعليمي الثانوي',
                    style: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500),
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
