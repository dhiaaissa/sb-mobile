import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../consts/colors.dart';
import '../../../consts/styles.dart';
import '../home_view.dart';

class SurveyHomeBanner extends StatelessWidget {
  const SurveyHomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return   Container(
      width: MediaQuery.sizeOf(context).width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/svg_icons/bg_survey_image.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("ساعدنا على التحسن! شارك في استطلاعنا السريع وحاول الفوز",textAlign: TextAlign.center,style: AppStyles.label_style_w6_20(Colors.white),),
          SizedBox(height: 20,),
          AppButton(
            width: MediaQuery.sizeOf(context).width,
            height: 40,
            padding: EdgeInsets.zero,
            text: "كمل المهام",
            enableScaleAnimation: true,
            elevation: 0,
            color: light_purple_color,
            textStyle: AppStyles.label_style_w7_14(primary500),
            shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none
            ),
            onTap: () {
              HomePage(index: 3,).launch(context,isNewTask: true);

            },
          ),
        ],
      ),
    );
  }
}
