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
  /// Whether the user already has any training
  bool _hasTraining = false;

  /// Whether the user desires future training
  bool _hasDesiredTraining = false;

  /// The subcategory for the existing training selected (dropdown value)
  String? _selectedExistingSubcategory;

  /// The subcategory for the desired training selected (dropdown value)
  String? _selectedFutureSubcategory;

  /// Controller for the training level text field
  final TextEditingController _obtainedTrainingLevelController = TextEditingController();

  /// Fetched from server to display existing data
  Map<String, dynamic>? _existingTrainingData;

  /// Simple animation variables
  late AnimationController _controller;
  late Animation<double> _animation;

  /// The categories with subcategories (as provided)
  final List<Map<String, dynamic>> categories = [
    {
      'name': 'التعليم والتكوين',
      'subcategories': [
        'محو الأمية',
        'اللغات الأجنبية (الفرنسية، الإنجليزية، إلخ.)',
        'الإعلامية وإدارة المكاتب',
        'تكوين المكونين',
      ],
    },
    {
      'name': 'الحرف والمهن اليدوية',
      'subcategories': [
        'النجارة',
        'صناعة الأثاث',
        'الخياطة والنسيج',
        'صناعة المجوهرات والحرف اليدوية',
        'صناعة الخزف والفخار',
        'اللحام والأعمال المعدنية',
        'الطلاء والديكور',
      ],
    },
    {
      'name': 'البناء والأشغال العامة (BTP)',
      'subcategories': [
        'البناء',
        'كهرباء المباني',
        'السباكة والصحية',
        'التبليط والتكسية',
        'إدارة ورشات البناء',
      ],
    },
    {
      'name': 'الصناعة والإنتاج',
      'subcategories': [
        'الميكانيك العامة',
        'الكهرباء الصناعية',
        'الصيانة الصناعية',
        'الصناعات الغذائية',
      ],
    },
    {
      'name': 'الخدمات والتجارة',
      'subcategories': [
        'الفندقة والمطاعم',
        'الحلاقة والتجميل',
        'البيع والتجارة',
        'النقل واللوجستيك',
        'التنظيف والصحة العامة',
      ],
    },
    {
      'name': 'الفلاحة والبيئة',
      'subcategories': [
        'الفلاحة البيولوجية',
        'البستنة وتنسيق الحدائق',
        'تربية المواشي والصيد',
        'إدارة النفايات وإعادة التدوير',
      ],
    },
    {
      'name': 'التكنولوجيا والرقمنة',
      'subcategories': [
        'تطوير الويب',
        'الأمن السيبراني',
        'التسويق الرقمي',
        'علوم البيانات والذكاء الاصطناعي',
      ],
    },
    {
      'name': 'الصحة والرفاهية',
      'subcategories': [
        'ممرض مساعد',
        'التدليك والرفاهية',
        'التغذية والحمية',
        'التوعية الصحية',
      ],
    },
  ];

  /// Build a flattened list of just subcategories
  late final List<String> subcategoryOptions;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();

    // Flatten the list to include only subcategories
    subcategoryOptions = categories
        .expand((cat) => (cat['subcategories'] as List<String>))
        .toList();

    _fetchExistingData();
  }

  @override
  void dispose() {
    _controller.dispose();
    _obtainedTrainingLevelController.dispose();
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
        _selectedExistingSubcategory = _existingTrainingData?['trainingName'];
        _obtainedTrainingLevelController.text =
            _existingTrainingData?['obtainedTrainingLevel'] ?? '';

        _hasDesiredTraining = _existingTrainingData?['hasDesiredTraining'] ?? false;
        _selectedFutureSubcategory = _existingTrainingData?['desiredTrainingName'];
      });
    }
  }

  /// Send data to the server (PUT /api/v1/users/profile/training)
  Future<void> submitStep() async {
    if (_hasDesiredTraining && _selectedFutureSubcategory == null) {
      throw Exception("الرجاء اختيار مجال التدريب المستقبلي");
    }
    if (_hasTraining && _selectedExistingSubcategory == null) {
      throw Exception("الرجاء اختيار مجال التدريب الذي حصلت عليه");
    }

    final userId = await GlobalPreferences().getUserId();
    if (userId == null) {
      throw Exception("حدث خطأ في جلب معرف المستخدم");
    }

    // Build request body with subcategory values only
    final Map<String, dynamic> trainingData = {
      "hasTraining": _hasTraining,
      "trainingName": _hasTraining ? _selectedExistingSubcategory : "",
      "obtainedTrainingLevel": _hasTraining ? _obtainedTrainingLevelController.text : "",
      "hasDesiredTraining": _hasDesiredTraining,
      "desiredTrainingName": _hasDesiredTraining ? _selectedFutureSubcategory : "",
    };

    final viewModel = Provider.of<ProfilingViewModel>(context, listen: false);
    await viewModel.uploadUserTraining(userId, trainingData);
  }

  /// Shows a bottom sheet listing the subcategory options.
  /// [forExistingTraining]: true to select for current training; false for future training.
  void _showSubcategoryOptions({required bool forExistingTraining}) {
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
            children: subcategoryOptions.map((subcat) {
              return ListTile(
                title: Text(
                  subcat,
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  setState(() {
                    if (forExistingTraining) {
                      _selectedExistingSubcategory = subcat;
                    } else {
                      _selectedFutureSubcategory = subcat;
                    }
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
              // 1) "Do you already have training outside of school?"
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

              // If user *has* training, show subcategory selection and training level field
              if (_hasTraining) ...[
                const SizedBox(height: 8),
                Text(
                  "حدد مجال التدريب الذي حصلت عليه:",
                  style: GoogleFonts.roboto(fontSize: 16),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => _showSubcategoryOptions(forExistingTraining: true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _selectedExistingSubcategory ??
                                "اختر مجال التدريب الذي حصلت عليه",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              color: _selectedExistingSubcategory == null ? Colors.grey : Colors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down, size: 24),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "أضف المستوى الذي حصلت عليه:",
                  style: GoogleFonts.roboto(fontSize: 16),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _obtainedTrainingLevelController,
                  decoration: InputDecoration(
                    filled: true,
                    border: const OutlineInputBorder(),
                    hintText: "مثلاً: مبتدئ، متوسط، متقدم",
                    hintStyle: const TextStyle(color: neutral300),
                    fillColor: primary40,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // 2) "Do you want future training?"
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

              if (_hasDesiredTraining) ...[
                const SizedBox(height: 8),
                Text(
                  "أدخل المجال الذي ترغب في التدريب عليه:",
                  style: GoogleFonts.roboto(fontSize: 16),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => _showSubcategoryOptions(forExistingTraining: false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _selectedFutureSubcategory ??
                                "اختر المجال الذي ترغب في التدريب عليه",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              color: _selectedFutureSubcategory == null ? Colors.grey : Colors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down, size: 24),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 24),
              // Insert your "Save" or "Next" button here to trigger submitStep().
              // For example:
              // ElevatedButton(
              //   onPressed: () async {
              //     try {
              //       await submitStep();
              //       // Navigate to the next page or show a success message.
              //     } catch (e) {
              //       // Handle error (display an error message, etc.)
              //     }
              //   },
              //   child: Text("Save"),
              // )
            ],
          ),
        ),
      ),
    );
  }
}
