import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/views/profiling/fifth_step_screen.dart';
import 'package:sabeel/views/profiling/first_step_screen.dart';
import 'package:sabeel/views/profiling/second_step_screen.dart';
import 'package:sabeel/views/profiling/third_step_screen.dart';
import 'package:sabeel/views/profiling/fourth_step_screen.dart';



const Color primaryColor = Color(0xFF4D3EAE);
const Color textFieldColor = Color(0xFFF3F3F3);
const Color buttonColor = Color(0xFF2E1E68);

class MultiFormPage extends StatefulWidget {
  const MultiFormPage({Key? key}) : super(key: key);

  @override
  State<MultiFormPage> createState() => _MultiFormPageState();
}

class _MultiFormPageState extends State<MultiFormPage> {
  int currentStep = 0;
  String gender = "female";
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController locationController = TextEditingController();



  bool get isFirstStep => currentStep == 0;
  bool get isLastStep => currentStep == steps.length - 1;

  List<Widget> get steps => [
    const UpdateProfileStep(),
    const SecondStep(),
    const ThirdStep(),
    const FourthStep(),
    const FifthStep(),
  ];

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
          textDirection: TextDirection.rtl,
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
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        // We show the current step's widget here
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
        // Continue / Next
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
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
              isLastStep ? "إكمال" : "واصل",
              style: GoogleFonts.roboto(fontSize: 18.0, color: Colors.white),
            ),
          ),
        ),

        // "رجوع" button if not the first step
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
    // This is called when the user is on the last step and presses "إكمال".
    // You can do final submission logic here or show a "done" dialog.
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
