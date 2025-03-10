import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/models/trainingModel.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/shared_widget/trainingCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/jobOffers/job_offer_vm.dart';
import 'package:sabeel/view_models/training/training_vm.dart';
import 'package:sabeel/views/programme/opportunity/formation/formation_details.dart';
import 'package:sabeel/views/programme/opportunity/opportunity_screen.dart';

import '../../shared_widget/formationCard.dart';
import 'opportunity/emploi/emploi_screen.dart';
import 'opportunity/emploi/job_details.dart';

class ProgrammeScreen extends StatefulWidget {
  const ProgrammeScreen({Key? key}) : super(key: key);

  @override
  _ProgrammeScreenState createState() => _ProgrammeScreenState();
}

class _ProgrammeScreenState extends State<ProgrammeScreen> {
  @override
  void initState() {
    super.initState();
    getAllJobs();
    getAllTrainings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: DefaultTabController(
          length: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Text(
                  "فرص",
                  style: AppStyles.label_style_w6_16(neutral900),
                ),
              ),
              TabBar(
                indicatorColor: light_green,
                labelColor: light_green,
                unselectedLabelColor: neutral900,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: AppStyles.label_style_w4_14(light_green),
                unselectedLabelStyle: AppStyles.label_style_w4_14(neutral100),
                tabs: [
                  Tab(text: 'الدورة تكوينية'),
                  Tab(text: 'الوظايف'),
                ],
              ),
              Expanded(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 32.v, horizontal: 20.h),
                  child: TabBarView(
                    children: [
                      trainingTabs(),
                      jobsTab(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void getAllJobs() {
    Provider.of<JobOfferVM>(context, listen: false)
        .getJobOffers()
        .then((response) {
      print("response is $response");
    }).catchError((error) {});
  }

  void getAllTrainings() {
    Provider.of<TrainingVM>(context, listen: false)
        .getTrainingOffers()
        .then((response) {
      print("response is $response");
    }).catchError((error) {});
  }

  Widget jobsTab() {
    return Consumer<JobOfferVM>(builder: (context, jobOfferVM, child) {
      final response = jobOfferVM.jobOfferResponse;
      if (response.status == Status.loading) {
        return CircularProgressIndicator();
      } else if (response.status == Status.completed) {
        List<JobOfferModel> jobs = response.data!;
        return GridView.builder(
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Two items per row
              mainAxisSpacing: 20.v, // Vertical spacing between rows
              mainAxisExtent: 159.v,
              crossAxisSpacing: 12, // Horizontal spacing between items
              childAspectRatio: 0.48,
            ),
            itemCount: jobs.length,
            itemBuilder: (context, index) {
              return Jobcard(
                title: jobs[index].title!,
                points: jobs[index].score!.toString(),
                description: jobs[index].description!,
              ).onTap(() {
                //todo dynamic
                JobDetails(
                  resourceType: "دليل ",
                  name: "a",
                  points: "200",
                  description: "الشباب والعائلات",
                  target: "الشباب والعائلات",
                  accessMethod: "بموعد مسبق",
                  contact: "123456789",
                  address: "a",
                  region: "نابل",
                  phone: "987654321",
                  email: "contact@example.com",
                  specialty: "علاج سلوكي معرفي",
                  pricing: "مجاني",
                  services: 'a',
                  eventType: 'a',
                  organizer: 'aa',
                  eventDate: 'aaaa',
                ).launch(context);
              });
            });
      } else {
        return Center(child: Text('No Data Available'));
      }
    });
  }

  Widget trainingTabs() {
    return Consumer<TrainingVM>(builder: (context, trainingVM, child) {
      final response = trainingVM.trainingListResponse;
      if (response.status == Status.loading) {
        return CircularProgressIndicator();
      } else if (response.status == Status.completed) {
        List<TrainingModel> trainingList = response.data!;
        return GridView.builder(
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              // Two items per row
              mainAxisSpacing: 20.v,
              // Vertical spacing between rows
              mainAxisExtent: 179.v,
              crossAxisSpacing: 12,
              // Horizontal spacing between items
              childAspectRatio: 0.48,
            ),
            itemCount: trainingList.length,
            itemBuilder: (context, index) {
              return FormationCard(
                title: trainingList[index].title!,
                address: trainingList[index].location!.city!,
                sessionTime: trainingList[index].startDate!,
              ).onTap(() {
                FormationDetails(
                  resourceType: "دليل ",
                  name: "a",
                  points: "200",
                  description: "الشباب والعائلات",
                  target: "الشباب والعائلات",
                  accessMethod: "بموعد مسبق",
                  contact: "123456789",
                  address: "a",
                  region: "نابل",
                  phone: "987654321",
                  email: "contact@example.com",
                  specialty: "علاج سلوكي معرفي",
                  pricing: "مجاني",
                  services: 'a',
                  eventType: 'a',
                  organizer: 'aa',
                  eventDate: 'aaaa',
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
