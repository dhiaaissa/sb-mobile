import 'package:flutter/material.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/shared_widget/app_bar.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/views/programme/resources/financial_support/soutien_financier_tab.dart';
import 'package:sabeel/views/programme/resources/psychological_support/soutien_psychologique_tab.dart';
import 'package:sabeel/views/programme/resources/social_support/combinedcom_screen.dart';
import 'package:sabeel/views/programme/resources/social_support/communication_tab.dart';
import 'package:sabeel/views/programme/resources/social_support/facility_tab.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  @override
  Widget build(BuildContext context) {
    return SabeelScaffold(
      showTopBar: false,
      showDrawer: false,
      useBackgroundImage: true,
      headerTitle: "الموارد",
      child: SafeArea(
        child: DefaultTabController(
          length: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              TabBar(
                indicatorColor: light_green,
                labelColor: light_green,
                unselectedLabelColor: neutral900,
                indicatorSize: TabBarIndicatorSize.tab,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                labelStyle: AppStyles.label_style_w4_14(light_green),
                unselectedLabelStyle: AppStyles.label_style_w4_14(neutral100),
                tabs: const [
                  Tab(text: 'الفعاليات'),
                  Tab(text: 'إجتماعية'),
                  Tab(text: 'مالية'),
                  Tab(text: 'نفسية'),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32.v, horizontal: 20.h),
                  child: TabBarView(
                    children: const [
                      FacilityTab(),
                      CommunicationTab(),
                      SoutienFinancierTab(),
                      SoutienPsychologiqueTab(),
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
}
