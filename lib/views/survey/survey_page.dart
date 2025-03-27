import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/utils/size_utils.dart';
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
  const SurveyPage({Key? key, this.questions, this.surveyId, this.category}) : super(key: key);

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  int currentIndex = 0;
  int? selectedOptionIndexa = 0;
  Map<int, int> selectedAnswers = {}; // questionIndex -> optionIndex
  List<Map<String, dynamic>> selectedAnswersList = [];
  Map<String, int> selectedOptionIndices = {}; // key: questionId, value: selectedIndex
  Map<String, dynamic> requestBodyAnswers={};

  @override
  void dispose() {
    super.dispose();
  }

  Color setContainerColor(){
    switch (widget.category) {
      case "Psychology" :
        return surver_container_color;
      case "Jail_Experiment":
        return very_light_green;
      case "Goals_Aspirations":
        return light_pink;
      case "Obstacles_Vulnerabilities":
        return light_grey_color;

      default :
        return Colors.grey;
    }
  }
  Color setButtonColor(){
    switch (widget.category) {
      case "Psychology" :
        return light_apricot;
      case "Jail_Experiment":
        return light_green_container;
      case "Goals_Aspirations":
        return  light_pink_button_color;
      case  "Obstacles_Vulnerabilities":
        return primary50;
      default :
        return Colors.grey;
    }
  }
  Color setButtonTextColor(){
    switch (widget.category) {
      case "Psychology" :
        return red_color;
      case "Jail_Experiment":
        return light_green;
      case "Goals_Aspirations":
        return  red_color;
      case  "Obstacles_Vulnerabilities":
        return primary500;
      default :
        return Colors.grey;
    }
  }
  @override
  Widget build(BuildContext context) {
    final totalQuestions = widget.questions!.length;
    final currentQuestion = widget.questions![currentIndex];
    final selectedOptionIndex = selectedAnswers[currentIndex];
    print("current index $currentIndex");
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "المهام",
            style: AppStyles.label_style_w6_16(Colors.white),
          ),
          leading: currentIndex == 0
              ? IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              if (currentIndex == 0) {
                Navigator.pop(context);
              } else {
                setState(() => currentIndex--);
              }
            },
          )
              : Container(),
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

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Progress
                Text(
                  'أسئلة لتشخيص الوضعية النفسية والصحية قبل وبعد الإيداع بالسجن',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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
                    // Space between progress and text
                  ],
                ),
                const SizedBox(height: 16),
                // Question text
                Text(
                  currentQuestion.value,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                      print("value $value");
                      print("question id : ${currentQuestion.id}");
                      print(
                          "option id : ${currentQuestion.options[value!].id}");
                      setState(() {
                        selectedAnswers[currentIndex] = value!;
                        selectedOptionIndices[currentQuestion.id] = value!;
                        /*selectedAnswersList.add({
                          "questionId": currentQuestion.id,
                          "options": [currentQuestion.options[value!].id],
                        });*/
                      });
                    },
                    activeColor:  setButtonTextColor(),
                  );
                }).toList(),
                const Spacer(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: currentIndex != 0
            ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Row(
            children: [
              selectedOptionIndices.containsKey(currentQuestion.id)
                  ? AppButton(
                width: MediaQuery
                    .sizeOf(context)
                    .width / 2.4,
                height: 40,
                padding: EdgeInsets.zero,
                text: "رجوع",
                enableScaleAnimation: true,
                elevation: 0,
                color: Colors.white,
                textStyle: AppStyles.label_style_w7_14(setButtonTextColor(),),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(color:setButtonTextColor(),)),
                onTap: () {
                  setState(() {
                    currentIndex--;
                  });

                  if (currentIndex >= 0) {
                    String questionId = currentQuestion.id;
//                    print("current question id $questionId");

                    // Remove the answer for the current question from the selected answers list
                    setState(() {
                      // Remove the answer from selectedAnswersList
                      selectedAnswersList.removeWhere((answer) => answer["questionId"] == questionId);

                      // Also remove any specific tracking information related to this question
                      selectedOptionIndices.remove(questionId);
                    //  print("Selected option indices after removal: $selectedOptionIndices");

                      // If there is any specific answer for the current question, remove it
                      selectedAnswers.remove(questionId);
                    //  print("Selected answers after removal: $selectedAnswers");
                    });

                    print("Selected answers list after removal: $selectedAnswersList");
                  }
                },
              )
                  : SizedBox(),
              SizedBox(width: 12),
              AppButton(
                width: MediaQuery
                    .sizeOf(context)
                    .width / 2.4,
                height: 40,
                padding: EdgeInsets.zero,
                text: currentIndex == widget.questions!.length - 1
                    ? "حفظ"
                    : "واصل",
                enableScaleAnimation: true,
                elevation: 0,
                color:  setButtonTextColor(),
                textStyle: AppStyles.label_style_w7_14(Colors.white),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none),
                onTap: selectedOptionIndices.containsKey(currentQuestion.id)
                    ? () {
                  int selectedIndex =
                  selectedOptionIndices[currentQuestion.id]!;
                  String questionId = currentQuestion.id;
                  String optionId =
                      currentQuestion.options[selectedIndex].id;

                  selectedAnswersList.removeWhere(
                          (answer) => answer["options"] == questionId);

                  selectedAnswersList.add({
                    "questionId": questionId,
                    "options": [optionId],
                  });

                  if (currentIndex < totalQuestions - 1) {
                    setState(() {
                      currentIndex++;
                    });
                  } else {
                    // If needed immediately
                    setState(() {
                      requestBodyAnswers = {
                        "answers": selectedAnswersList,
                      };
                    });
                    print("survey completed $requestBodyAnswers");
                    submitSurvey();
                  }
                  print("selected anwers list $selectedAnswersList");
                }
                    : null,
              ),
            ],
          ),
        )
            : Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: AppButton(
            width: MediaQuery
                .sizeOf(context)
                .width,
            height: 40,
            padding: EdgeInsets.zero,
            text: "واصل",
            enableScaleAnimation: true,
            elevation: 0,
            color:  setButtonTextColor(),
            textStyle: AppStyles.label_style_w7_14(Colors.white),
            shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none),
            onTap: selectedOptionIndices.containsKey(currentQuestion.id)
                ? () {
              int selectedIndex =
              selectedOptionIndices[currentQuestion.id]!;
              String questionId = currentQuestion.id;
              String optionId =
                  currentQuestion.options[selectedIndex].id;
              onAnswerSelected(questionId,currentQuestion.options[selectedIndex].id);
            /*  selectedAnswersList.removeWhere(
                      (answer) => answer["options"] == questionId);

              selectedAnswersList.add({
                "questionId": questionId,
                "options": [optionId],
              });*/

              if (currentIndex < totalQuestions - 1) {
                print("Selected answers list: $selectedAnswersList");
                setState(() {
                  currentIndex++;
                });
              } else {
                print('Survey Complete: $selectedAnswersList');
                Navigator.pop(context);
              }

            }
                : null,
          ),
        ));
  }
  void onAnswerSelected(String questionId, String selectedOptionId) {
    setState(() {
      // Check if the answer for this question is already in the list
      var existingAnswerIndex = selectedAnswersList.indexWhere(
            (answer) => answer["questionId"] == questionId,
      );

      // If the answer exists, remove the old one and add the new one
      if (existingAnswerIndex != -1) {
        // Remove the old answer for this question
        selectedAnswersList.removeAt(existingAnswerIndex);
      }

      // Add the new answer with the selected option
      selectedAnswersList.add({
        "questionId": questionId,
        "options": [selectedOptionId],
      });

      // Update the tracking lists for selected options and answers
      //selectedOptionIndices[questionId] = selectedOptionId;
      //selectedAnswers[questionId] = selectedOptionId;
    });

  }

  void submitSurvey() {
    Provider.of<SurveyVM>(context, listen: false)
        .submitSurvey(widget.surveyId!, requestBodyAnswers)
        .then((statusCode) {
          print("response status code in ui $statusCode");

          if (statusCode == 200) {
            showAdaptiveDialog(
              context: context,
              barrierDismissible: true,
              builder: (BuildContext context) {
                return AlertDialogWithMultipleButtons(
                  alertName: "",
                  alertDescription: "يعطيك صحة كملتو لكل ",
                  leftButton: "واصل",
                  isPositiveResponse: true,
                  onTapLeftButton: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  buttonNumber: 1,
                );
              },
            );
          }
    }).catchError((error) {
      setState(() {
        // _isLoading = false;
      });
      print("Error fetching jobs: $error");
    });
  }
}