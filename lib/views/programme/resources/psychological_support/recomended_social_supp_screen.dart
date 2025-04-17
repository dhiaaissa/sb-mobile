import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';
import 'package:sabeel/views/programme/resources/psychological_support/detail_psy_screen.dart';
import 'package:sabeel/views/programme/resources/psychological_support/soutien_psychologique_tab.dart';
import 'package:sabeel/views/survey/survey_screen.dart';

import '../../../../shared_widget/recmondedpsysuppcard.dart';

class RecomendedSocialSuppScreen extends StatefulWidget {
  final String? label;
  const RecomendedSocialSuppScreen({Key? key, this.label}) : super(key: key);

  @override
  State<RecomendedSocialSuppScreen> createState() => _RecomendedSocialSuppScreenState();
}

class _RecomendedSocialSuppScreenState extends State<RecomendedSocialSuppScreen> {
  Map<String, dynamic> queryParams = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getAllsuppWithMatch();
    });
  }

  void getAllsuppWithMatch() {
    Provider.of<SocialSupportViewModel>(context, listen: false)
        .getAllSocialSupportRecomended(queryParams)
        .then((_) {
    }).catchError((error) {
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      elevation: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                     SoutienPsychologiqueTab();
                  },
                  child: Text(
                    'عرض الكل',
                    style: AppStyles.label_style_w5_13(light_green),
                  ),
                ),
                Text(
                  widget.label!,
                  style: AppStyles.label_style_w6_16(neutral900),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8.0),
          SocialSuppList(),
        ],
      ),
    );
  }

  Widget SocialSuppList() {
    return Consumer<SocialSupportViewModel>(
      builder: (context, socialSupportVM, child) {
        final response = socialSupportVM.response;

        if (response.status == Status.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (response.status == Status.completed) {
          final supp = response.data;
          if (supp == null || supp.content.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "لا توجد عناصر الدعم الاجتماعي الموصى بها",
                      textAlign: TextAlign.center,
                    ),
                    AppButton(
                      width: MediaQuery.sizeOf(context).width,
                      height: 40,
                      padding: EdgeInsets.zero,
                      text: "اكمل المهام النفسية",
                      enableScaleAnimation: true,
                      elevation: 0,
                      color: primary500,
                      textStyle: AppStyles.label_style_w7_14(primary40),
                      shapeBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                      onTap: () {
                        // Navigate to the Survey Screen
                        SurveyScreen().launch(context);
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          return GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Display items in two columns
              crossAxisSpacing: 12.0, // Adjust the gap between cards
              mainAxisSpacing: 12.0, // Adjust the gap between rows
            ),
            itemCount: supp.content.length,
            itemBuilder: (context, index) {
              final item = supp.content[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Recmondedpsysuppcard(
                  id: item.id,
                  type: item.organizer,
                  name: item.partner?.name,
                  city: item.resourceCity,
                  description: item.description,
                ).onTap(() {
                  DetailPsy(PsyId: item.id).launch(context);
                }),
              );
            },
          );
        } else {
          return const Center(child: Text('No Data Available'));
        }
      },
    );
  }
}

