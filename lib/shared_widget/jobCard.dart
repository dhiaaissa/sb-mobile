import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/models/JobOfferModel.dart';

import '../views/programme/opportunity/emploi/job_details.dart';
class Jobcard extends StatelessWidget {
  final String title;
  final String? description;
  final String points;
  final JobOfferModel? jobDetails;

  const Jobcard({
    Key? key,
    required this.title,
    required this.points, this.description,  this.jobDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 180),
      child: Container(
        decoration: BoxDecoration(
          color: very_light_green,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: light_green_container
          )
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 4.0, horizontal: 8.0),
                decoration: BoxDecoration(
                  color: primary40,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                    ' خذ $points نقطة',
                    style: AppStyles.label_style_w7_10(light_green)
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                title,
                style: AppStyles.label_style_w6_16(light_green),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                jobDetails!.requiredDiploma!,
                style: AppStyles.label_style_w5_10(neutral600),
                maxLines: 1,
                textDirection: TextDirection.rtl,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "انضم",
                enableScaleAnimation: true,
                elevation: 0,
                color: light_green_container ,
                textStyle: AppStyles.label_style_w7_14(light_green),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none
                ),
                onTap: () {
                  JobDetails(
                    jobDetails: jobDetails!,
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
