import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import '../../../../data/remote/Status.dart';
import '../../../../models/trainingModel.dart';
import '../../../../shared_widget/formationCard.dart';
import '../../../../view_models/training/training_vm.dart';
import 'formation_details.dart';
class HomeTrainingCard extends StatefulWidget {

  final String? label;
  final bool? isJobs;
  const HomeTrainingCard({super.key, this.label, this.isJobs});

  @override
  State<HomeTrainingCard> createState() => _HomeTrainingCardState();
}

class _HomeTrainingCardState extends State<HomeTrainingCard> {

  @override
  void initState() {
    super.initState();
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
           trainingList()
        ],
      ),
    );
  }

  void getAllTrainingsWithMatch() {
    Provider.of<TrainingVM>(context, listen: false)
        .getTrainingOffersWithMatch()
        .then((response) {
    }).catchError((error) {});
  }
  Widget trainingList() {
    return Consumer<TrainingVM>(builder: (context, trainingVM, child) {
      final response = trainingVM.trainingListWithMatchResponse;
      if (response.status == Status.loading) {
        return Center(child: CircularProgressIndicator());
      } else if (response.status == Status.completed) {
        List<TrainingModel> trainingList = response.data!;
        return HorizontalList(
            spacing: 12.h,
            reverse: true,
            itemCount: trainingList.length,
            itemBuilder: (context, index) {
              return FormationCard(
                  title: trainingList[index].title ?? "",
                  address: trainingList[index].location?.city! ?? "",
                  sessionTime: trainingList[index].startDate!,
                  trainingDetails: trainingList[index]
              ).onTap(() {
                print(trainingList[index].id);
                FormationDetails(trainingDetails: trainingList[index],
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
