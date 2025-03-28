import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/models/surveyModel.dart';
import 'package:sabeel/shared_widget/app_bar.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/survey/survey_vm.dart';
import 'package:sabeel/views/survey/survey_page.dart';
import 'package:screenshot/screenshot.dart';

import '../../consts/colors.dart';
import '../../consts/styles.dart';
import '../../data/remote/Status.dart';
import '../../shared_widget/surveyCard.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {

  Map<String,dynamic> surveyStatus = {};

  @override
  void initState() {
    super.initState();
    getAllSurveys() ;
    getAllSurveysStatus();
  }
  @override
  Widget build(BuildContext context) {
    return SabeelScaffold(
      showTopBar: false,
      showDrawer: false,
      useBackgroundImage: true,
      headerTitle: "المهام",
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 26,
                      ),
                      Text(
                        "كمل المهام و اربح نقاط",
                        style: AppStyles.label_style_w5_13(primary500),
                      ),
                      SizedBox(
                        height: 32,
                      ),
                    ],
                  ),
                ),
                SliverFillRemaining(
                  child: surveyList(), // Your survey list widget will be scrollable here
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void getAllSurveys() {
    Provider.of<SurveyVM>(context, listen: false)
        .getAllSurveys()
        .then((response) {
    }).catchError((error) {
      setState(() {
       // _isLoading = false;
      });
      print("Error fetching surveys: $error");
    });
  }
  void getAllSurveysStatus() {
    Provider.of<SurveyVM>(context, listen: false)
        .getAllSurveyStatus()
        .then((response) {

      for (var item in response) {
        if (item.status != null && item.survey != null && item.survey!.id != null) {
          surveyStatus[item.survey!.id!] = item.status!;
        }
      }

      print("Survey Status Map: $surveyStatus");
    }).catchError((error) {
      setState(() {
        // _isLoading = false;
      });
      print("Error fetching surveys: $error");
    });
  }
  Widget surveyList() {
    return Consumer<SurveyVM>(builder: (context, surveryVM, child) {
      final response = surveryVM.surveyListResponse;

      if (response.status == Status.loading) {
        return ShimmerWidget();
      } else if (response.status == Status.completed) {
        List<SurveyModel> surveys = response.data!;
        return GridView.builder(
          shrinkWrap: true,
          physics: AlwaysScrollableScrollPhysics(),  // GridView will be scrollable independently
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 20.v,
            mainAxisExtent: 150,
            crossAxisSpacing: 12,
            childAspectRatio: 0.48,
          ),
          itemCount: surveys.length,
          itemBuilder: (context, index) {
            String? surveyId = surveys[index].id;
            bool isCompleted = surveyStatus[surveyId] == "DONE";
            return Surveycard(
             surveyTitle: surveys[index].title,
              category: surveys[index].category,
              numberOfQuestions: surveys[index].questions?.length ?? 0,
              questions: surveys[index].questions,
              surveyId: surveys[index].id,
              isSurveyCompleted: isCompleted,
            ).onTap((){
              SurveyPage(questions: surveys[index].questions,surveyId: surveys[index].id,category: surveys[index].category,).launch(context);
            });
          },
        );
      } else {
        return Center(child: Text('No Data Available'));
      }
    });
  }

}
