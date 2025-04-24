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
            padding: const EdgeInsets.symmetric(horizontal: 16), // Adjusted padding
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
    const double cardWidth = 168.9;
    const double cardHeight = 161.0;

    return Consumer<SocialSupportViewModel>(
      builder: (context, socialSupportVM, child) {
        final response = socialSupportVM.response;

        if (response.status == Status.loading) {
          return SizedBox(
            height: cardHeight + 16,
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (response.status == Status.completed) {
          final supp = response.data;
          if (supp == null || supp.content == null || supp.content!.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20), // Added vertical padding
              ),
            );
          }

          return HorizontalList(
            spacing: 12.0,
            reverse: true,
            padding: EdgeInsets.symmetric(horizontal: 10), // Consistent padding
            itemCount: supp.content!.length,
            itemBuilder: (context, index) {
              final item = supp.content![index];
              return SizedBox(
                width: cardWidth,
                height: cardHeight,
                child: Recmondedpsysuppcard(
                  id: item.id,
                  type: item.resourceCity,
                  name: item.partner?.name,
                  city: item.resourceCity,
                  description: item.name ,
                ).onTap(() {
                  DetailPsy(PsyId: item.id).launch(context);
                }),
              );
            },
          );
        } else if (response.status == Status.error) { // Handle Error
          return SizedBox(
            height: cardHeight + 10,
            child: Center(child: Text('حدث خطأ: ${response.message}')),
          );
        } else { // Fallback
          return SizedBox(
            height: cardHeight + 16,
            child: Center(child: Text('لا توجد بيانات متاحة')),
          );
        }
      },
    );
  }}

