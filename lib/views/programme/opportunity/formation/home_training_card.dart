import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/models/trainingModels/trainingModelPaginated.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import '../../../../data/local/shared_preferences.dart';
import '../../../../data/remote/Status.dart';
import '../../../../models/trainingModels/trainingModel.dart';
import '../../../../shared_widget/formationCard.dart';
import '../../../../view_models/training/training_vm.dart';
import '../../../home_page/home_view.dart';
import '../../../profiling/profiling_steps_page.dart';
import 'formation_details.dart';
class HomeTrainingCard extends StatefulWidget {

  final String? label;
  final bool? isJobs;
  const HomeTrainingCard({super.key, this.label, this.isJobs});

  @override
  State<HomeTrainingCard> createState() => _HomeTrainingCardState();
}

class _HomeTrainingCardState extends State<HomeTrainingCard> {

  Map<String,dynamic> queryParams= {};
  bool matchWithCurrentLocation = true;
  @override
  void initState() {
    super.initState();
    setQueryParamsAndGetTrainings();
  }

  void setQueryParamsAndGetTrainings(){
    if (GlobalPreferences().getLng() == null  ||GlobalPreferences().getLat() == null){
      matchWithCurrentLocation = false;
      queryParams = {
        "matchWithCurrentLocation" : matchWithCurrentLocation,
        "distanceInKm" : 5,
        "limit" :5,
        "page" : 0,
      };
    }
    else {
      queryParams = {
        "currentLatitude" : GlobalPreferences().getLat(),
        "currentLongitude" : GlobalPreferences().getLng(),
        "matchWithCurrentLocation" : matchWithCurrentLocation,
        "distanceInKm" : 5,
        "limit" :5,
        "page" : 0,
      };
    }
    getAllTrainingsWithMatch();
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
                    HomePage(index: 1,).launch(context,isNewTask: true);
                  },
                  child:  Text(
                    'عرض الكل',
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
           trainingList()
        ],
      ),
    );
  }

  void getAllTrainingsWithMatch() {
    Provider.of<TrainingVM>(context, listen: false)
        .getTrainingOffersWithMatch(queryParams)
        .then((response) {
    }).catchError((error) {});
  }
  Widget trainingList() {
    return Consumer<TrainingVM>(builder: (context, trainingVM, child) {
      final response = trainingVM.trainingListWithMatchResponse;
      if (response.status == Status.loading) {
        return Center(child: CircularProgressIndicator());
      } else if (response.status == Status.completed) {
       TrainingModelPaginated trainingList = response.data!;
       if (trainingList.isEmpty!)  {
         return Center(child: Padding(
           padding: const EdgeInsets.symmetric(horizontal: 10),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.center,
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text("مفمش دورة تكوينية قريبة بحذاك تحب تبدل لموقع متاعك؟",textAlign: TextAlign.center,),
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
            itemCount: trainingList.content!.length,
            itemBuilder: (context, index) {
              return FormationCard(
                  title: trainingList.content![index].training!.title ?? "",
                  address: trainingList.content![index].training!.location?.city! ?? "",
                  sessionTime:trainingList.content![index].training!.startDate!,
                  trainingDetails:trainingList.content![index]
              ).onTap(() {
                print(trainingList.content![index].training!.id);
                FormationDetails(trainingDetails: trainingList.content![index],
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
