import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/utils/size_utils.dart';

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
/// first step inputs text
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController locationController = TextEditingController();


  /// second step input text

  final TextEditingController technicalskills = TextEditingController();
  final TextEditingController generalskills = TextEditingController();
  final TextEditingController certificatesordiplomas = TextEditingController();
  final TextEditingController language = TextEditingController();
  final TextEditingController locationController2 = TextEditingController();


  /// third step input text

  final TextEditingController prisonexperience = TextEditingController();
  final TextEditingController workexperience = TextEditingController();

  /// fourth step input text
  final TextEditingController autre = TextEditingController();


  bool get isFirstStep => currentStep == 0;
  bool get isLastStep => currentStep == steps.length - 1;

  List<Widget> get steps => [
    _buildStep1(),
    _buildStep2(),
    _buildStep3(),
    _buildStep4(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (isFirstStep) {
              Navigator.pop(context); // Exit the form if on the first step
            } else {
              setState(() => currentStep -= 1); // Go to the previous step
            }
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.h),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProgressBar(),
              SizedBox(height: 16.v),
              Text(
                "بدايتك الجديدة تبدأ من هنا.",
                style: GoogleFonts.almarai(fontSize: 16.fSize, color: primaryColor),
              ),
              SizedBox(height: 24.v),
              Expanded(
                child: SingleChildScrollView(
                  child: steps[currentStep], // Prevent overflow issues
                ),
              ),
              _buildContinueButton(),
              SizedBox(height: 20.v),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: (currentStep + 1) / steps.length,
          backgroundColor: Colors.grey[300],
          color: primaryColor,
        ),
        SizedBox(height: 8.v),
        Text("${currentStep + 1}/${steps.length}",
            style: GoogleFonts.almarai(fontSize: 14.fSize, color: Colors.black)),
      ],
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "معلومات شخصية",
          style: GoogleFonts.roboto(fontSize: 18.fSize, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16.v),
        _buildTextField("الاسم واللقب", nameController),
        _buildTextField("العمر", ageController),
        _buildTextField("الإيميل", emailController),
        SizedBox(height: 16.v),
        Text("الجنس", style: GoogleFonts.almarai(fontSize: 16.fSize)),
        Row(
          children: [
            Radio(
              value: 'male',
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value.toString();
                });
              },
              activeColor: primaryColor,
            ),
            Text("رجل", style: GoogleFonts.almarai(fontSize: 16.fSize)),
            SizedBox(width: 20.h),
            Radio(
              value: 'female',
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value.toString();
                });
              },
              activeColor: primaryColor,
            ),
            Text("مرأ", style: GoogleFonts.almarai(fontSize: 16.fSize)),
          ],
        ),
        _buildDropdown("الحالة الاجتماعية", [
          const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
          const DropdownMenuItem(child: Text("أعزب") , value: "Single"),

        ], (value){
          setState(() {

          });
        }),
        _buildTextField("الموقع الجغرافي", locationController),
      ],
    );
  }


  Widget _buildStep2 (){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("المهارات والمؤهلات",
          style: GoogleFonts.roboto(
                  fontSize: 18.fSize,
                  fontWeight: FontWeight.bold,
        ),),
        SizedBox(height: 16.v,),

        _buildTextField("المهارات التقنية",technicalskills),
        _buildTextField("المهارات العامة",generalskills),
        _buildTextField("الشهادات أو الديبلومات",certificatesordiplomas),
        _buildTextField("اللغات اللي تحكيهم",language),
        _buildDropdown("قدرات التعلم", [
    const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
    const DropdownMenuItem(child: Text("أعزب") , value: "Single"),

    ], (value){
    setState(() {

    });
    }),
        _buildDropdown("الحالة الاجتماعية", [
    const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
    const DropdownMenuItem(child: Text("أعزب") , value: "Single"),

    ], (value){
    setState(() {

    });
    }),
        _buildTextField("الموقع الجغرافي",locationController2),
      ],
    );
  }

  Widget _buildStep3(){
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("الحاجات اللي خدمتها قبل",
        style: GoogleFonts.roboto(
          fontSize: 18.fSize,
          fontWeight: FontWeight.bold
        ),),
        SizedBox(height: 16.v,),
        _buildTextField("خاصة في الحبس", prisonexperience),

        _buildDropdown("الحالة الاجتماعية", [
          const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
          const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
        ], (value){
          setState(() {
/// save it in a variable if need it
          });
        }),
        _buildTextField("الخبرات المهنية", workexperience),
      ],
    );
  }


  Widget _buildStep4 (){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("العواقب والمشاكل",
          style: GoogleFonts.roboto(
            fontSize: 18.fSize,
            fontWeight: FontWeight.bold
          ) ,),

        SizedBox(height: 16.v,),

        _buildDropdown("الصعوبات اللي ممكن تواجهها", [
          const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
          const DropdownMenuItem(child: Text("أعزب") , value: "Single"),
        ], (value){
          setState(() {
            /// save it in a variable if need it
          });
        }),

        _buildTextField("خاصة في الحبس", autre),


      ],
    );
  }




  Widget _buildTextField(String hintText, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.v),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.roboto(color: Colors.grey),
          filled: true,
          fillColor: textFieldColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String hintText, List<DropdownMenuItem<String>> items, ValueChanged<String?> onChanged) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.v),
      child: SizedBox(
        height: 50.v, // Same height as input fields
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: textFieldColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300), // Matching input fields
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              hint: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: Text(hintText, style: GoogleFonts.almarai(color: Colors.grey)),
              ),
              isExpanded: true, // Ensure it fills the container
              items: items,
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              dropdownColor: Colors.white,
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildContinueButton() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              padding: EdgeInsets.symmetric(vertical: 16.v),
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
              style: GoogleFonts.roboto(fontSize: 18.fSize, color: Colors.white),
            ),
          ),
        ),

        if (currentStep > 0) SizedBox(width: 12.h),

        if (currentStep > 0)
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: buttonColor),
                padding: EdgeInsets.symmetric(vertical: 16.v),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                setState(() {
                  currentStep -= 1; // Go back one step
                });
              },
              child: Text(
                "رجوع",
                style: GoogleFonts.roboto(fontSize: 18.fSize, color: buttonColor),
              ),
            ),
          ),



      ],
    );
  }



  void _finishForm() {
    final name = nameController.text;
    final age = ageController.text;
    final email = emailController.text;
    final location = locationController.text;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تم!'),
        content: Text('الاسم: $name\nالعمر: $age\nالإيميل: $email\nالموقع: $location'),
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
