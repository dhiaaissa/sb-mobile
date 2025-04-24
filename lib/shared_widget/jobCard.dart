import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/models/jobModels/JobOfferModel.dart';

import '../models/jobModels/jobOfferContentModel.dart';
import '../views/programme/opportunity/emploi/job_details.dart';
class Jobcard extends StatelessWidget {
  final String title;
  final String? description;
  final String points;
  final JobOfferContentModel? jobDetails;

  const Jobcard({
    Key? key,
    required this.title,
    required this.points, this.description,  this.jobDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 165),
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
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 4.0, horizontal: 8.0),
                  decoration: BoxDecoration(
                    color: primary40,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                      '% نسبة المطابقة:${jobDetails!.matchingScore!}',
                      style: AppStyles.label_style_w7_10(light_green)
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    jobDetails!.jobOffer.partner!.contactName!,
                    style: AppStyles.label_style_w4_10(neutral900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(width: 4,),
                  Icon(Icons.person,size: 20,),
                ],
              ),
              Text(
                  jobDetails!.jobOffer.location!.address!,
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
              SizedBox(height: 4,),
              Expanded(
                child:
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "اقرأ المزيد",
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
