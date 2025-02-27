import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/utils/size_utils.dart';

class FourthStep extends StatefulWidget {
  const FourthStep({Key? key}) : super(key: key);

  @override
  _FourthStepState createState() => _FourthStepState();
}

class _FourthStepState extends State<FourthStep> {
  String? _selectedSecteur;
  bool selectedValue = false;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isYesSelected = false;
  TextEditingController _inputFieldController = TextEditingController();

  // Categories and Fields
  final Map<String, List<String>> _secteurs = {
    "التعليم و التكوين": [
      "محو الأمية",
      "اللغات الأجنبية (الفرنسية، الإنجليزية، إلخ.)",
      "المعلوماتية و البرمجيات المكتبية",
      "تكوين المكونين",
    ],
    "الحرف و المهن اليدوية": [
      "النجارة",
      "فن صناعة الأثاث",
      "الخياطة و النسيج",
      "صناعة الحلي و الحرف اليدوية",
      "الخزف و الفخار",
      "اللحام و الحدادة",
      "الطلاء و الديكور",
    ],
    "البناء و الأشغال العمومية": [
      "البناء",
      "كهرباء المباني",
      "السباكة و الصرف الصحي",
      "تركيب البلاط و التغطية",
      "إدارة ورش البناء",
    ],
    "الصناعة و الإنتاج": [
      "الميكانيك العامة",
      "الكهرباء الصناعية",
      "الصيانة الصناعية",
      "الصناعات الغذائية",
    ],
    "الخدمات و التجارة": [
      "الفندقة و المطاعم",
      "الحلاقة و التجميل",
      "المبيعات و التجارة",
      "النقل و اللوجستيك",
      "التنظيف و النظافة",
    ],
    "التكنولوجيا و الرقمية": [
      "تطوير الويب",
      "الأمن السيبراني",
      "التسويق الرقمي",
      "علوم البيانات و الذكاء الاصطناعي",
    ],
    "الصحة و الرفاهية": [
      "مساعد صحي",
      "التدليك و الرفاهية",
      "التغذية و الحمية",
      "التربية الصحية",
    ],
  };

  // **Show Bottom Sheet for Category Selection**
  void _showCategoryPicker() {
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
            children: _secteurs.entries.map((entry) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // **Category Title**
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.v),
                    child: Text(
                      entry.key, // Category Name
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        fontSize: 18.fSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  // **Category Fields**
                  ...entry.value.map((secteur) {
                    return ListTile(
                      title: Text(
                        secteur,
                        style: GoogleFonts.roboto(fontSize: 16.fSize),
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        setState(() {
                          _selectedSecteur = secteur;
                        });
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ],
              );
            }).toList(),
          ),
        );
      },
    );
  }

  // **Select Date**
  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    DateTime initialDate = DateTime.now();
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: isStartDate ? _startDate ?? initialDate : _endDate ?? initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (selectedDate != null) {
      setState(() {
        if (isStartDate) {
          _startDate = selectedDate;
        } else {
          _endDate = selectedDate;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "في أي مجال عملت؟",
            style: GoogleFonts.roboto(fontSize: 16.fSize),
          ),
          SizedBox(height: 8.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Radio<bool>(
                value: false, // Represents "No"
                groupValue: selectedValue,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value!; // Update the selected value
                  });
                },
                activeColor: neutral900,
              ),
              Text("لا", style: GoogleFonts.roboto(fontSize: 16.fSize)),
              SizedBox(width: 20.h),
              Radio<bool>(
                value: true, // Represents "Yes"
                groupValue: selectedValue,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value!; // Update the selected value
                  });
                },
                activeColor: neutral900,
              ),
              Text("نعم", style: GoogleFonts.roboto(fontSize: 16.fSize)),
            ],
          ),

          // **Question Title**
          Text(
            "في أي مجال عملت؟",
            style: GoogleFonts.roboto(fontSize: 16.fSize),
          ),
          SizedBox(height: 8.v),

          GestureDetector(
            onTap: _showCategoryPicker,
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
                      _selectedSecteur ?? "اختر مجالا",
                      style: GoogleFonts.roboto(
                        fontSize: 16.fSize,
                        color: _selectedSecteur == null ? Colors.grey : Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, size: 24.h),
                ],
              ),
            ),
          ),

          // **Start Date Picker**
          SizedBox(height: 16.h),
          Text("تاريخ البدء", style: GoogleFonts.roboto(fontSize: 16.fSize)),
          GestureDetector(
            onTap: () => _selectDate(context, true),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8.h),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _startDate == null ? "اختر تاريخ البدء" : "${_startDate!.toLocal()}".split(' ')[0],
                    style: GoogleFonts.roboto(fontSize: 16.fSize),
                  ),
                  Icon(Icons.calendar_today, size: 24.h),
                ],
              ),
            ),
          ),

          // **End Date Picker**
          SizedBox(height: 16.h),
          Text("تاريخ الانتهاء", style: GoogleFonts.roboto(fontSize: 16.fSize)),
          GestureDetector(
            onTap: () => _selectDate(context, false),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8.h),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _endDate == null ? "اختر تاريخ الانتهاء" : "${_endDate!.toLocal()}".split(' ')[0],
                    style: GoogleFonts.roboto(fontSize: 16.fSize),
                  ),
                  Icon(Icons.calendar_today, size: 24.h),
                ],
              ),
            ),
          ),

          // **Radio Button for Input Field**
          SizedBox(height: 10.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Radio<bool>(
                value: false, // Represents "No"
                groupValue: _isYesSelected,
                onChanged: (value) {
                  setState(() {
                    _isYesSelected = value!;
                  });
                },
                activeColor: neutral900,
              ),
              Text("لا", style: GoogleFonts.roboto(fontSize: 16.fSize)),
              SizedBox(width: 20.h),
              Radio<bool>(
                value: true, // Represents "Yes"
                groupValue: _isYesSelected,
                onChanged: (value) {
                  setState(() {
                    _isYesSelected = value!;
                  });
                },
                activeColor: neutral900,
              ),
              Text("نعم", style: GoogleFonts.roboto(fontSize: 16.fSize)),
            ],
          ),

          // **Input Field if Yes is selected**
          if (_isYesSelected)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: TextField(
                controller: _inputFieldController,
                decoration: InputDecoration(
                  filled: true,
                  border: OutlineInputBorder(),
                  hintText: "أدخل التفاصيل",
                  hintStyle: TextStyle(color: neutral300),
                  fillColor: primary40,

                ),
              ),
            ),
        ],
      ),
    );
  }
}
