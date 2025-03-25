import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/models/surveyModel.dart';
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


  @override
  void initState() {
    super.initState();
    getAllSurveys() ;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        toolbarHeight: 1,
      ),
      body: SafeArea(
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
                      Center(
                        child: Text(
                          "المهام",
                          style: AppStyles.label_style_w6_16(neutral900),
                        ),
                      ),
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
    print(response.first.title);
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
            return Surveycard(
             surveyTitle: surveys[index].title,
              category: surveys[index].category,
              numberOfQuestions: surveys[index].questions?.length ?? 0,
              questions: surveys[index].questions,
              surveyId: surveys[index].id,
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
