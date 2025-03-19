import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';

import '../consts/styles.dart';
import '../models/questionModel.dart';
import '../views/survey/survey_page.dart';

class Surveycard extends StatelessWidget {
  final String? surveyTitle;
  final int? numberOfQuestions;
  final String? category;
  final String? surveyId;
  final List<QuestionModel>? questions;

  const Surveycard({super.key, this.surveyTitle, this.numberOfQuestions, this.category, this.questions, this.surveyId});


  Color setContainerColor(){
    switch (category) {
      case "Psychology" :
          return surver_container_color;
      case "Jail_Experiment":
        return very_light_green;
      case "Goals_Aspirations":
        return light_purple_color;
      case "Obstacles_Vulnerabilities":
        return light_pink;

      default :
        return Colors.grey;
    }
  }
  Color setButtonColor(){
    switch (category) {
      case "Psychology" :
        return light_apricot;
      case "Jail_Experiment":
        return light_green_container;
      case "Goals_Aspirations":
        return primary50;
      case  "Obstacles_Vulnerabilities":
       return  light_pink_button_color;
      default :
        return Colors.grey;
    }
  }
  Color setButtonTextColor(){
    switch (category) {
      case "Psychology" :
        return red_color;
      case "Jail_Experiment":
        return light_green;
      case "Goals_Aspirations":
        return primary500;
      case  "Obstacles_Vulnerabilities":
        return  red_color;
      default :
        return Colors.grey;
    }
  }
  @override
  Widget build(BuildContext context) {
   Color bgColor  = setContainerColor();
   Color buttonColor =  setButtonColor();
   Color buttonTextColor = setButtonTextColor();
    return  Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: bgColor,
        border: Border.all(color: light_apricot )
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(child: Text(surveyTitle!,style: AppStyles.label_style_w6_12(neutral900),)),
                          Text("${numberOfQuestions} أسئلة",style:  AppStyles.label_style_w6_10(neutral900),),
                        ],
                      ),
                    ),
                    AppButton(
                      width: 100,
                      height: 40,
                      padding: EdgeInsets.zero,
                      text:"ابدأ المهمة",
                      enableScaleAnimation: true,
                      elevation: 0,
                      color: buttonColor,
                      textStyle: AppStyles.label_style_w7_14(buttonTextColor),
                      shapeBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(9),
                        borderSide: BorderSide.none
                      ),
                      onTap: () {
                        SurveyPage(questions: questions,surveyId: surveyId,).launch(context);
                      },
                    ),
                  ],
                ),
              ),

          ],
        ),
      ),
    );
  }
}
