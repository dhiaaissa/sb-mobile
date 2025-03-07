import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/shared_widget/trainingCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/views/programme/opportunity/formation/formation_details.dart';
import 'package:sabeel/views/programme/opportunity/opportunity_screen.dart';

import '../../shared_widget/formationCard.dart';
import 'opportunity/emploi/emploi_screen.dart';
import 'opportunity/emploi/job_details.dart';

class ProgrammeScreen extends StatelessWidget {
  const ProgrammeScreen({super.key});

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

  Widget jobsTab() {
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
        itemCount: 8,
        itemBuilder: (context, index) {
          return Jobcard(
            title: "نجار",
            points: "500",
            description: "3 سنين خبرة",
          ).onTap((){
            JobDetails( resourceType: "دليل ",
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
              pricing: "مجاني", services: 'a', eventType: 'a', organizer: 'aa', eventDate: 'aaaa',).launch(context);
          });
        });
  }

  Widget trainingTabs() {
    return GridView.builder(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Two items per row
          mainAxisSpacing: 20.v, // Vertical spacing between rows
          mainAxisExtent: 179.v,
          crossAxisSpacing: 12, // Horizontal spacing between items
          childAspectRatio: 0.48,
        ),
        itemCount: 8,
        itemBuilder: (context, index) {
          return FormationCard(
            title: "استبيان رضا الحرفاء",
            address: 'نابل',
            sessionTime: "10:00AM - 12:00AM",
          ).onTap((){
            FormationDetails( resourceType: "دليل ",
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
              pricing: "مجاني", services: 'a', eventType: 'a', organizer: 'aa', eventDate: 'aaaa',).launch(context);
          });
        });
  }
}
