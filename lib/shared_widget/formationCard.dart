import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/models/trainingModel.dart';

import '../languages/language.dart';
import '../views/programme/opportunity/formation/formation_details.dart';

class FormationCard extends StatelessWidget {
  final String title;
  final String address;
  final String sessionTime;
  final TrainingModel? trainingDetails;

  const FormationCard({
    Key? key, required this.title, required this.address, required this.sessionTime, this.trainingDetails,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 180),
      child: Container(
        decoration: BoxDecoration(
          color: light_grey_color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: primary50
          )
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: const TextStyle(
                    color: Color(0xff667085), fontSize: 14.0),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(address,style: AppStyles.label_style_w4_10(neutral600),),
                    SizedBox(width: 4,),
                    SvgPicture.asset("assets/svg_icons/location_icon.svg",width: 13,height: 13,),
                ],
              ),
              SizedBox(height: 6,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(sessionTime,style: AppStyles.label_style_w4_10(neutral600),),
                  SizedBox(width: 4,),
                  SvgPicture.asset("assets/svg_icons/location_icon.svg",width: 13,height: 13,),
                ],
              ),
              const Spacer(),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "خذ تذكرة",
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
