import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/utils/size_utils.dart';

import '../../../../shared_widget/formationCard.dart';
import '../../../../shared_widget/trainingCard.dart';
class TrainingsScreen extends StatefulWidget {

  final String? label;
  final bool? isJobs;
  const TrainingsScreen({super.key, this.label, this.isJobs});

  @override
  State<TrainingsScreen> createState() => _TrainingsScreenState();
}

class _TrainingsScreenState extends State<TrainingsScreen> {

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      elevation: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min, // Ensure it only takes needed space
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {},
                  child:  Text(
                    'شوف الكل',
                    style:AppStyles.label_style_w5_13(light_green),
                  ),
                ),
                Text(
                  widget.label!
                  ,style: AppStyles.label_style_w6_16(neutral900),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8.0),
          HorizontalList(
              itemCount: 5,
              spacing: 12.h,
              reverse: true,
              itemBuilder: (context, index) {
                return Stack(children: [
                  widget.isJobs != null ? Jobcard(title: "نجار", points:"500",description: "3 سنوات خبرة ",):
                  FormationCard(title: "استبيان رضا الحرفاء", address: 'نابل',sessionTime:"10:00AM - 12:00AM" ,).onTap(() async {}),
                ]);
              }),
        ],
      ),
    );
  }


}
