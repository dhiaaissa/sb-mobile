import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/views/home_page/home_view.dart';
import 'package:sabeel/views/profiling/profiling_page.dart';
import 'package:sabeel/views/survey/circle_quiz_screen.dart';

import '../../consts/styles.dart';
import '../../models/questionModel.dart';
import '../../shared_widget/alert_dialog.dart';
import '../../view_models/survey/survey_vm.dart';

class SurveyPage extends StatefulWidget {
  final List<QuestionModel>? questions;
  final String? surveyId;
  final String? category;

  const SurveyPage({
    Key? key,
    this.questions,
    this.surveyId,
    this.category,
  }) : super(key: key);

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  int currentIndex = 0;
  int? selectedOptionIndexa = 0;
  Map<int, int> selectedAnswers = {}; // questionIndex -> optionIndex
  List<Map<String, dynamic>> selectedAnswersList = [];
  Map<String, int> selectedOptionIndices = {}; // key: questionId, value: selectedIndex
  Map<String, dynamic> requestBodyAnswers = {};

  // Show a confirmation dialog when user tries to pop (back button or swipe)
  Future<bool> _onWillPop() async {
    final shouldLeave = await showAdaptiveDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialogWithMultipleButtons(
          alertName: "",
          alertDescription: "هل أنت متأكد من مغادرة الصفحة؟ سوف تفقد تقدمك.", // Arabic message
          leftButton: "لا", // "No"
          rightButton: "نعم", // "Yes"
          isPositiveResponse: false,
          buttonNumber: 2,
          onTapLeftButton: () {
            Navigator.pop(context, false);
          },
          onTapRightButton: () {
            Navigator.pop(context, true);
          },
        );
      },
    );
    return shouldLeave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final totalQuestions = widget.questions!.length;
    final currentQuestion = widget.questions![currentIndex];
    final selectedOptionIndex = selectedAnswers[currentIndex];

    return WillPopScope(
      onWillPop: _onWillPop, // This handles swipe and system back button
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "المهام",
            style: AppStyles.label_style_w6_16(Colors.white),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () async {
              // When pressing the back button, ask for confirmation
              bool shouldPop = await _onWillPop();
              if (shouldPop) {
                Navigator.pop(context);
              }
            },
          ),
          flexibleSpace: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  "assets/svg_icons/header.png",
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),

        // **************************
        // The key fix for RenderFlex overflow:
        // Wrap your main Column with SingleChildScrollView.
        // **************************
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title / description
                Text(
                  'أسئلة لتشخيص الوضعية النفسية والصحية قبل وبعد الإيداع بالسجن',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),

                // Progress bar
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '${currentIndex + 1}/$totalQuestions',
                      style: AppStyles.label_style_w6_16(neutral900),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (currentIndex + 1) / totalQuestions,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(999),
                        backgroundColor: setContainerColor(),
                        color: setButtonTextColor(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Current question text
                Text(
                  currentQuestion.value,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 20),

                // Options
                ...currentQuestion.options.map((option) {
                  int optionIndex = currentQuestion.options.indexOf(option);
                  return RadioListTile<int>(
                    title: Text(option.value, textAlign: TextAlign.right),
                    value: optionIndex,
                    groupValue: selectedOptionIndex,
                    onChanged: (value) {
                      setState(() {
                        selectedAnswers[currentIndex] = value!;
                        selectedOptionIndices[currentQuestion.id] = value;
                      });
                    },
                    activeColor: setButtonTextColor(),
                  );
                }).toList(),

                // Remove or replace Spacer to avoid forcing the Column to fill
                // all remaining space. This helps in making content scrollable
                // and preventing overflow.
                // const Spacer(),
              ],
            ),
          ),
        ),

        // Bottom navigation bar
        bottomNavigationBar: _buildBottomNavigationBar(context, currentQuestion, totalQuestions),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context, QuestionModel currentQuestion, int totalQuestions) {
    // If it's not the first question, show 2 buttons (Back + Next/Save).
    // Otherwise, show only one button (Next).
    if (currentIndex != 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          children: [
            // Back button
            selectedOptionIndices.containsKey(currentQuestion.id)
                ? AppButton(
              width: MediaQuery.sizeOf(context).width / 2.4,
              height: 40,
              padding: EdgeInsets.zero,
              text: "رجوع",
              enableScaleAnimation: true,
              elevation: 0,
              color: Colors.white,
              textStyle: AppStyles.label_style_w7_14(
                setButtonTextColor(),
              ),
              shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide(color: setButtonTextColor()),
              ),
              onTap: () {
                setState(() {
                  currentIndex--;
                });
                if (currentIndex >= 0) {
                  String questionId = currentQuestion.id;
                  setState(() {
                    selectedAnswersList.removeWhere(
                          (answer) => answer["questionId"] == questionId,
                    );
                    selectedOptionIndices.remove(questionId);
                    selectedAnswers.remove(questionId);
                  });
                }
              },
            )
                : const SizedBox(),

            const SizedBox(width: 12),

            // Next/Save button
            AppButton(
              width: MediaQuery.sizeOf(context).width / 2.4,
              height: 40,
              padding: EdgeInsets.zero,
              text: currentIndex == widget.questions!.length - 1 ? "حفظ" : "واصل",
              enableScaleAnimation: true,
              elevation: 0,
              color: setButtonTextColor(),
              textStyle: AppStyles.label_style_w7_14(Colors.white),
              shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none,
              ),
              onTap: selectedOptionIndices.containsKey(currentQuestion.id)
                  ? () {
                int selectedIndex = selectedOptionIndices[currentQuestion.id]!;
                String questionId = currentQuestion.id;
                String optionId = currentQuestion.options[selectedIndex].id;

                // Remove any old entry for the current question to avoid duplicates
                selectedAnswersList.removeWhere(
                      (answer) => answer["questionId"] == questionId,
                );

                // Add the new selection
                selectedAnswersList.add({
                  "questionId": questionId,
                  "options": [optionId],
                });

                // Move to the next question or submit
                if (currentIndex < totalQuestions - 1) {
                  setState(() {
                    currentIndex++;
                  });
                } else {
                  setState(() {
                    requestBodyAnswers = {
                      "answers": selectedAnswersList,
                    };
                  });
                  submitSurvey();
                }
              }
                  : null,
            ),
          ],
        ),
      );
    } else {
      // If it is the first question, show a single "واصل" button
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: AppButton(
          width: MediaQuery.sizeOf(context).width,
          height: 40,
          padding: EdgeInsets.zero,
          text: "واصل",
          enableScaleAnimation: true,
          elevation: 0,
          color: setButtonTextColor(),
          textStyle: AppStyles.label_style_w7_14(Colors.white),
          shapeBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(9),
            borderSide: BorderSide.none,
          ),
          onTap: selectedOptionIndices.containsKey(currentQuestion.id)
              ? () {
            int selectedIndex = selectedOptionIndices[currentQuestion.id]!;
            String questionId = currentQuestion.id;
            String optionId = currentQuestion.options[selectedIndex].id;

            onAnswerSelected(questionId, optionId);

            if (currentIndex < totalQuestions - 1) {
              setState(() {
                currentIndex++;
              });
            } else {
              // If there's only 1 question in total, we can handle completion here
              debugPrint('Survey Complete: $selectedAnswersList');
              Navigator.pop(context);
            }
          }
              : null,
        ),
      );
    }
  }

  void onAnswerSelected(String questionId, String selectedOptionId) {
    setState(() {
      var existingAnswerIndex = selectedAnswersList.indexWhere(
            (answer) => answer["questionId"] == questionId,
      );
      if (existingAnswerIndex != -1) {
        selectedAnswersList.removeAt(existingAnswerIndex);
      }
      selectedAnswersList.add({
        "questionId": questionId,
        "options": [selectedOptionId],
      });
    });
  }

  void submitSurvey() {
    Provider.of<SurveyVM>(context, listen: false)
        .submitSurvey(widget.surveyId!, requestBodyAnswers)
        .then((statusCode) {
      if (statusCode == 200) {
        showAdaptiveDialog(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext context) {
            return AlertDialogWithMultipleButtons(
              alertName: "",
              alertDescription: "يعطيك صحة كملتو لكل",
              leftButton: "واصل",
              isPositiveResponse: true,
              onTapLeftButton: () {
                HomePage(index: 3,).launch(context,isNewTask: true);
              },
              buttonNumber: 1,
            );
          },
        );
      }
    }).catchError((error) {
      debugPrint("Error submitting survey: $error");
    });
  }

  // Example methods for setting colors based on category
  Color setContainerColor() {
    switch (widget.category) {
      case "Psychology":
        return surver_container_color;
      case "Jail_Experiment":
        return very_light_green;
      case "Goals_Aspirations":
        return light_pink;
      case "Obstacles_Vulnerabilities":
        return light_grey_color;
      default:
        return Colors.grey;
    }
  }

  Color setButtonColor() {
    switch (widget.category) {
      case "Psychology":
        return light_apricot;
      case "Jail_Experiment":
        return light_green_container;
      case "Goals_Aspirations":
        return light_pink_button_color;
      case "Obstacles_Vulnerabilities":
        return primary50;
      default:
        return Colors.grey;
    }
  }

  Color setButtonTextColor() {
    switch (widget.category) {
      case "Psychology":
        return red_color;
      case "Jail_Experiment":
        return light_green;
      case "Goals_Aspirations":
        return red_color;
      case "Obstacles_Vulnerabilities":
        return primary500;
      default:
        return Colors.grey;
    }
  }
}
