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

class SecondStepState extends State<SecondStep>
    with SingleTickerProviderStateMixin {
  // The *Arabic* label the user chose for the main level.
  String? _selectedLevelAr;

  // The *Arabic* label the user chose for the diploma (if any).
  String? _selectedDiplomaAr;

  Map<String, dynamic>? _existingEducationData;

  late AnimationController _controller;
  late Animation<double> _animation;

  // -------------------------------------------------------------------------
  // A) ARABIC LABELS FOR THE USER
  // -------------------------------------------------------------------------
  final List<String> _mainLevelsAr = [
    "بدون دراسة",
    "تعليم أساسي (مستوى ابتدائي)",
    "تعليم ثانوي (سنة 7، بكالوريا...)",
    "تعليم جامعي",
    "تكوين مهني",
  ];

  /// Diplomas in Arabic for the user. Only for levels that need them.
  final Map<String, List<String>> _diplomaOptionsAr = {
    "تعليم جامعي": [
      "بدون شهادة",
      "تقني سامي",
      "ماستر",
      "مهندس",
      "دكتوراه",
    ],
    "تكوين مهني": [
      "CAP",
      "BTP",
      "BTS",
    ],
  };

  // -------------------------------------------------------------------------
  // B) MAPPINGS: ARABIC → SERVER KEYS, and SERVER KEYS → ARABIC
  //    So we can display Arabic but still store the original keys.
  // -------------------------------------------------------------------------

  /// Arabic → Server
  final Map<String, String> _levelToServer = {
    "بدون دراسة": "Aucune scolarisation",
    "تعليم أساسي (مستوى ابتدائي)": "Éducation de base (niveau primaire)",
    "تعليم ثانوي (سنة 7، بكالوريا...)":
    "Éducation secondaire (7ème, baccalauréat...)",
    "تعليم جامعي": "Éducation universitaire",
    "تكوين مهني": "Formation professionnelle",
  };

  final Map<String, String> _diplomaToServer = {
    "بدون شهادة": "Aucun diplôme",
    "تقني سامي": "Technicien supérieur",
    "ماستر": "Master",
    "مهندس": "Ingénieur",
    "دكتوراه": "Doctorat",
    "CAP": "CAP",
    "BTP": "BTP",
    "BTS": "BTS",
  };

  /// Server → Arabic
  /// This is the reverse of the above. We’ll use it when we fetch existing data.
  late final Map<String, String> _levelFromServer;
  late final Map<String, String> _diplomaFromServer;

  @override
  void initState() {
    super.initState();

    // Build the reverse maps for convenience:
    // e.g., "Éducation universitaire" => "تعليم جامعي"
    _levelFromServer = {
      for (var entry in _levelToServer.entries) entry.value: entry.key
    };
    _diplomaFromServer = {
      for (var entry in _diplomaToServer.entries) entry.value: entry.key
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
            _selectedLevelAr = _levelFromServer[serverLevel];
          }
          if (serverDiploma != null &&
              _diplomaFromServer.containsKey(serverDiploma)) {
            _selectedDiplomaAr = _diplomaFromServer[serverDiploma];
          }
        });
      }
    }
  }

  Future<void> submitStep() async {
    if (_selectedLevelAr == null) {
      throw Exception("الرجاء اختيار المستوى التعليمي");
    }
    final serverLevel = _levelToServer[_selectedLevelAr!];
    String? serverDiploma;
    if (_selectedDiplomaAr != null) {
      serverDiploma = _diplomaToServer[_selectedDiplomaAr!];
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
          height: 400.v, // or a fixed height if you prefer
          child: ListView.separated(
            itemCount: options.length,
            separatorBuilder: (context, index) => Divider(color: Colors.grey),
            itemBuilder: (context, index) {
              final diplomaAr = options[index];
              return ListTile(
                leading: Icon(
                  Icons.school,
                  color: Colors.indigo[400],
                ),
                title: Text(
                  diplomaAr,
                  style: GoogleFonts.roboto(fontSize: 16.fSize),
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  setState(() {
                    _selectedDiplomaAr = diplomaAr;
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
    final primaryColor = Colors.indigo[600];
    final accentColor = Colors.indigo[300];

    return FadeTransition(
      opacity: _animation,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---- Title (Arabic) ----
              Text(
                "الرجاء تحديد مستواك الدراسي",
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 24),

              // ---- Radio buttons in Arabic for the main levels ----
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
                  children: _mainLevelsAr.map((levelAr) {
                    return RadioListTile<String>(
                      title: Text(
                        levelAr,
                        style: GoogleFonts.roboto(fontSize: 15),
                      ),
                      value: levelAr,
                      groupValue: _selectedLevelAr,
                      activeColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _selectedLevelAr = value;
                          _selectedDiplomaAr = null; // reset sub‐option
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // If the user selected a level that has diplomas, show the second field in Arabic
              if (_selectedLevelAr != null &&
                  _diplomaOptionsAr.containsKey(_selectedLevelAr)) ...[
                Text(
                  "إضافة الشهادة الحاصل عليها",
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),

                // Diplomas dropdown (Arabic)
                GestureDetector(
                  onTap: () {
                    final diplomasAr = _diplomaOptionsAr[_selectedLevelAr]!;
                    _showEducationPicker(diplomasAr);
                  },
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _selectedDiplomaAr ?? "اختر الشهادة",
                            style: GoogleFonts.roboto(
                              fontSize: 15,
                              color: _selectedDiplomaAr == null
                                  ? Colors.grey
                                  : Colors.black87,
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
