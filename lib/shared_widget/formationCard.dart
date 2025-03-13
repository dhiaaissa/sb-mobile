import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/models/trainingModels/trainingContentModel.dart';

import '../languages/language.dart';
import '../models/trainingModels/trainingModel.dart';
import '../views/programme/opportunity/formation/formation_details.dart';

class FormationCard extends StatelessWidget {
  final String title;
  final String address;
  final String sessionTime;
  final TrainingContent? trainingDetails;

  const FormationCard({
    Key? key, required this.title, required this.address, required this.sessionTime, this.trainingDetails,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 154),
      child: Container(
        decoration: BoxDecoration(
          color: light_grey_color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: primary50
          )
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 12,right:12,top: 16,bottom: 1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    trainingDetails!.training!.partner!.contactName!,
                  style: AppStyles.label_style_w4_10(neutral900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(width: 4,),
                  Icon(Icons.person,size: 20,),
                ],
              ),
              Text(
                address,
                style: AppStyles.label_style_w4_10(neutral300),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8,),
              Text(
                title,
                style: AppStyles.label_style_w6_12(neutral900),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 16,),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "اقرأ المزيد",
                enableScaleAnimation: true,
                elevation: 0,
                color: light_purple_color,
                textStyle: AppStyles.label_style_w7_14(primary500),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none
                ),
                onTap: () {
                  FormationDetails(trainingDetails: trainingDetails!,
                  ).launch(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
