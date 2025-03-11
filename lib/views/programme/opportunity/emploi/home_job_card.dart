import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/jobOffers/job_offer_vm.dart';
import '../../../../data/remote/Status.dart';
import '../../../../models/trainingModel.dart';
import '../../../../shared_widget/formationCard.dart';
import '../../../../view_models/training/training_vm.dart';
import '../formation/formation_details.dart';
import 'job_details.dart';
class EmploiCard extends StatefulWidget {

  final String? label;
  const EmploiCard({super.key, this.label});

  @override
  State<EmploiCard> createState() => _EmploiCardState();
}

class _EmploiCardState extends State<EmploiCard> {

  @override
  void initState() {
    super.initState();
    getAllJobsWithMatch();
  }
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
          jobList(),
        ],
      ),
    );
  }

  void getAllJobsWithMatch() {
    Provider.of<JobOfferVM>(context, listen: false)
        .getJobOffersWithMatch()
        .then((response) {
    }).catchError((error) {});
  }
  Widget jobList() {
    return Consumer<JobOfferVM>(builder: (context, jobOfferVM, child) {
      final response = jobOfferVM.jobOfferResponseWithMatch;
      if (response.status == Status.loading) {
        return Center(child: CircularProgressIndicator());
      } else if (response.status == Status.completed) {
        List<JobOfferModel> jobs = response.data!;
        return HorizontalList(
            spacing: 12.h,
            reverse: true,
            itemCount: jobs.length,
            itemBuilder: (context, index) {
              return Jobcard(
                title: jobs[index].title!,
                points: jobs[index].score!.toString(),
                description: jobs[index].description!,
                jobDetails: jobs[index],
              ).onTap(() {
                print(jobs[index].id);
                JobDetails(
                  jobDetails: jobs[index],
                ).launch(context);
              });
            });
      }
      else {
        return Center(child: Text('No Data Available'));
      }
    });
  }
}
