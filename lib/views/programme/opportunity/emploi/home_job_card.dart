import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/jobOffers/job_offer_vm.dart';
import '../../../../data/remote/Status.dart';
import '../../../../models/jobModels/jobOfferModelPaginated.dart';
import '../../../../shared_widget/formationCard.dart';
import '../../../../view_models/training/training_vm.dart';
import '../../../home_page/home_view.dart';
import '../../../profiling/profiling_page.dart';
import '../formation/formation_details.dart';
import 'job_details.dart';
class EmploiCard extends StatefulWidget {

  final String? label;
  const EmploiCard({super.key, this.label});

  @override
  State<EmploiCard> createState() => _EmploiCardState();
}

class _EmploiCardState extends State<EmploiCard> {

  Map<String,dynamic> queryParams= {};
  bool matchWithCurrentLocation = true;

  @override
  void initState() {
    super.initState();
    print(GlobalPreferences().getUserEmail());
    print(GlobalPreferences().getProfilePicture());

    setQueryParamsAndGetJobs();
  }

  void setQueryParamsAndGetJobs(){
    if (GlobalPreferences().getLng() == null  ||GlobalPreferences().getLat() == null){
      matchWithCurrentLocation = false;
      queryParams = {
        "matchWithCurrentLocation" : matchWithCurrentLocation,
        "distanceInKm" : 50,
        "limit" :5,
        "page" : 0,
      };
    }
    else {
      queryParams = {
        "currentLatitude" : GlobalPreferences().getLat(),
        "currentLongitude" : GlobalPreferences().getLng(),
        "matchWithCurrentLocation" : matchWithCurrentLocation,
        "distanceInKm" : 50,
        "limit" :5,
        "page" : 0,
      };
    }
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
                  onTap: () {
                    HomePage(index: 1,tabBarIndex: 1,).launch(context,isNewTask: true);
                  },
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
        .getJobOffersWithMatch(queryParams)
        .then((response) {
    }).catchError((error) {});
  }
  Widget jobList() {
    return Consumer<JobOfferVM>(builder: (context, jobOfferVM, child) {
      final response = jobOfferVM.jobOfferResponseWithMatch;
      if (response.status == Status.loading) {
        return Center(child: CircularProgressIndicator());
      } else if (response.status == Status.completed) {
        JobOfferPaginationModel jobs = response.data!;
        if (jobs.isEmpty!)  {
          return Center(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("مفاميش دورة تكوينية قريبة بحذاك تحب تبدل الموقع متاعك؟",textAlign: TextAlign.center,),
                AppButton(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  padding: EdgeInsets.zero,
                  text:"بدل موقعك",
                  enableScaleAnimation: true,
                  elevation: 0,
                  color: primary500,
                  textStyle: AppStyles.label_style_w7_14(primary40),
                  shapeBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9)
                  ),
                  onTap: () {
                    MultiFormPage().launch(context);


                  },
                ),
              ],
            ),
          ));
        }
        return HorizontalList(
            spacing: 12.h,
            reverse: true,
            itemCount: jobs.content!.length,
            itemBuilder: (context, index) {
              return Jobcard(
                title:  jobs.content![index].jobOffer.title!,
                points:  jobs.content![index].jobOffer.score!.toString(),
                description:  jobs.content![index].jobOffer.description!,
                jobDetails:  jobs.content![index],
              ).onTap(() {
                print( jobs.content![index].jobOffer.id);
                JobDetails(
                  jobDetails:   jobs.content![index],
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
