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
        return light_pink;
      case "Obstacles_Vulnerabilities":
        return light_grey_color;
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
        return  light_pink_button_color;
      case  "Obstacles_Vulnerabilities":
        return primary50;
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
        return  red_color;

      case  "Obstacles_Vulnerabilities":
        return primary500;
      default :
        return Colors.grey;
    }
  }
  String setCategory(){
    switch (category) {
      case "Psychology" :
        return "علم النفس";
      case "Jail_Experiment":
        return "تجربة السجن";
      case "Goals_Aspirations":
        return "الطموحات";
      case  "Obstacles_Vulnerabilities":
        return  "العقبات";
      default :
        return "غير محدد";
    }
  }
  @override
  Widget build(BuildContext context) {
   Color bgColor  = setContainerColor();
   Color buttonColor =  setButtonColor();
   Color buttonTextColor = setButtonTextColor();
   String categoryText =setCategory();
    return  Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: bgColor,
        border: Border.all(color: buttonColor ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 20,
                  width: 63,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.white
                  ),
                  child: Center(child: Text(categoryText!,style: AppStyles.label_style_w4_10(buttonTextColor),)),
                ),
              ],
            ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(child: Text(surveyTitle!,maxLines: 2,style: AppStyles.label_style_w6_12(neutral900),)),
                          Text("${numberOfQuestions} أسئلة",style:  AppStyles.label_style_w6_10(neutral900),),

                        ],
                      ),
                    ),
                  ],
                ),
              ),
            AppButton(
              width: MediaQuery.sizeOf(context).width,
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
                SurveyPage(questions: questions,surveyId: surveyId,category: category,).launch(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
