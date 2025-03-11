import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/profiling/profiling_view_model.dart';

class FourthStep extends StatefulWidget {
  const FourthStep({Key? key}) : super(key: key);

  @override
  _FourthStepState createState() => _FourthStepState();
}

class _FourthStepState extends State<FourthStep> {
  String? _selectedSecteur;
  bool _hasWorkExperience = false;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _hasRelatedTraining = false; // Replaces _isYesSelected
  TextEditingController _relatedTrainingController = TextEditingController();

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

  // Show Bottom Sheet for Category Selection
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
                  // Category Title
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.v),
                    child: Text(
                      entry.key,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        fontSize: 18.fSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  // Category Fields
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

  @override
  void initState() {
    super.initState();
    _fetchExistingData();
  }

  void _fetchExistingData() async {
    String? userId = await GlobalPreferences().getUserId();
    if (userId != null) {
      final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
      await viewModel.fetchWorkexperience(userId);

      if (viewModel.response.status == Status.completed) {
        final data = viewModel.response.data;
        setState(() {
          _hasWorkExperience = data?['hasWorkExperience'] ?? false;
          _selectedSecteur = data?['workCategory'];
          _startDate = data?['startYear'] != null
              ? DateTime.parse(data['startYear'])
              : null;
          _endDate = data?['endYear'] != null
              ? DateTime.parse(data['endYear'])
              : null;
          _hasRelatedTraining = data?['hasRelatedWorkTraining'] ?? false;
          _relatedTrainingController.text = data?['relatedWorkTraining'] ?? "";
        });
      }
    }
  }

  // Submit logic (single version)
  void _submitWorkExperienceData() async {
    if (_hasWorkExperience && _selectedSecteur == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("الرجاء اختيار مجال العمل"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    String? userId = await GlobalPreferences().getUserId();
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("حدث خطأ في جلب معرف المستخدم"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Map<String, dynamic> workExperienceData = {
      "hasWorkExperience": _hasWorkExperience,
      "workCategory": _hasWorkExperience ? _selectedSecteur : null,
      "startYear": _startDate?.toIso8601String(),
      "endYear": _endDate?.toIso8601String(),
      "hasRelatedWorkTraining": _hasRelatedTraining,
      "relatedWorkTraining":
      _hasRelatedTraining ? _relatedTrainingController.text : null,
    };

    await Provider.of<ProfilingViewModel>(context, listen: false)
        .uploadWorkexperience(userId, workExperienceData);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("تم تحديث البيانات بنجاح"),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    DateTime initialDate = DateTime.now();
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate:
      isStartDate ? (_startDate ?? initialDate) : (_endDate ?? initialDate),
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
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // First question: Do you have work experience? Yes/No
            Text(
              "هل لديك خبرة عمل سابقة؟",
              style: GoogleFonts.roboto(fontSize: 16.fSize),
            ),
            SizedBox(height: 8.v),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Radio<bool>(
                  value: false,
                  groupValue: _hasWorkExperience,
                  onChanged: (value) {
                    setState(() {
                      _hasWorkExperience = value!;
                    });
                  },
                  activeColor: neutral900,
                ),
                Text("لا", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                SizedBox(width: 20.h),
                Radio<bool>(
                  value: true,
                  groupValue: _hasWorkExperience,
                  onChanged: (value) {
                    setState(() {
                      _hasWorkExperience = value!;
                    });
                  },
                  activeColor: neutral900,
                ),
                Text("نعم", style: GoogleFonts.roboto(fontSize: 16.fSize)),
              ],
            ),

            // If user has experience, show fields
            if (_hasWorkExperience) ...[
              SizedBox(height: 16.v),
              Text(
                "في أي مجال عملت؟",
                style: GoogleFonts.roboto(fontSize: 16.fSize),
              ),
              SizedBox(height: 8.v),
              GestureDetector(
                onTap: _showCategoryPicker,
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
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
                            color: _selectedSecteur == null
                                ? Colors.grey
                                : Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, size: 24.h),
                    ],
                  ),
                ),
              ),

              // Start Date Picker
              SizedBox(height: 16.h),
              Text("تاريخ البدء", style: GoogleFonts.roboto(fontSize: 16.fSize)),
              GestureDetector(
                onTap: () => _selectDate(context, true),
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _startDate == null
                            ? "اختر تاريخ البدء"
                            : "${_startDate!.toLocal()}".split(' ')[0],
                        style: GoogleFonts.roboto(fontSize: 16.fSize),
                      ),
                      Icon(Icons.calendar_today, size: 24.h),
                    ],
                  ),
                ),
              ),

              // End Date Picker
              SizedBox(height: 16.h),
              Text("تاريخ الانتهاء",
                  style: GoogleFonts.roboto(fontSize: 16.fSize)),
              GestureDetector(
                onTap: () => _selectDate(context, false),
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 12.h, vertical: 16.v),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _endDate == null
                            ? "اختر تاريخ الانتهاء"
                            : "${_endDate!.toLocal()}".split(' ')[0],
                        style: GoogleFonts.roboto(fontSize: 16.fSize),
                      ),
                      Icon(Icons.calendar_today, size: 24.h),
                    ],
                  ),
                ),
              ),

              // Related Training? Radio
              SizedBox(height: 16.h),
              Text(
                "هل لديك تدريب مرتبط بهذا المجال؟",
                style: GoogleFonts.roboto(fontSize: 16.fSize),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Radio<bool>(
                    value: false,
                    groupValue: _hasRelatedTraining,
                    onChanged: (value) {
                      setState(() {
                        _hasRelatedTraining = value!;
                      });
                    },
                    activeColor: neutral900,
                  ),
                  Text("لا", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                  SizedBox(width: 20.h),
                  Radio<bool>(
                    value: true,
                    groupValue: _hasRelatedTraining,
                    onChanged: (value) {
                      setState(() {
                        _hasRelatedTraining = value!;
                      });
                    },
                    activeColor: neutral900,
                  ),
                  Text("نعم", style: GoogleFonts.roboto(fontSize: 16.fSize)),
                ],
              ),

              // Input field if Yes
              if (_hasRelatedTraining)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: TextField(
                    controller: _relatedTrainingController,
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

            SizedBox(height: 24.h),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitWorkExperienceData,
                child: Text(
                  "حفظ البيانات",
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
