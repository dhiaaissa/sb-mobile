import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/utils/size_utils.dart';

import '../../../languages/language.dart';
import '../../../shared_widget/trainingCard.dart';
import '../../daily_check_in/daily_check_in_screen.dart';
import '../../programme/opportunity/formation/home_training_card.dart';

class MissionWidget extends StatefulWidget {
  const MissionWidget({super.key});

  @override
  State<MissionWidget> createState() => _MissionWidgetState();
}

class _MissionWidgetState extends State<MissionWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: primary500,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Ensure it only takes needed space
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  Languages.of(context)!.finishMissionsText,
                  style: AppStyles.label_style_w6_20(primary40),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            HorizontalList(
                itemCount: 5,
                spacing: 8.h,
                reverse: true,
                itemBuilder: (context, index) {
                  return Stack(children: [
                    TrainingCard(title: "استبيان رضا الحرفاء",points: "500",).onTap(() async {}),
                  ]);
                }),
            const SizedBox(height: 20),
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("عنا موارد تعاونك بش تلقى خدمة.",style: AppStyles.label_style_w6_18(primary40),),
                  SizedBox(height: 10,),
                  AppButton(
                    width: 85,
                    height: 40,
                    padding: EdgeInsets.zero,
                    text: "شوف الكل",
                    enableScaleAnimation: true,
                    elevation: 0,
                    color: light_purple_color,
                    textStyle: AppStyles.label_style_w7_14(primary500),
                    shapeBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: BorderSide.none
                    ),
                    onTap: () {

                    },
                  ),


                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
