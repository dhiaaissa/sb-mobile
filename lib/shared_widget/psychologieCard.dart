import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/soutien_psychologique/detail_psy_screen.dart';

class Psychologiecard extends StatelessWidget {
  final String title;
  final String points;
  final String address;
  final String description;
  const Psychologiecard({
    super.key,
    required this.title,
    required this.address,
    required this.description,
    required this.points
  });



  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 160, maxHeight: 180),
      child: Container(
        decoration: BoxDecoration(
          color: tertiary50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: tertiary50),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Points container
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: primary40,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  ' خذ $points نقطة',
                  style: AppStyles.label_style_w7_10(light_green),
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                title,
                style: AppStyles.label_style_w6_16(light_green),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              Text(
                description,
                style: AppStyles.label_style_w5_14(light_green),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              Text(
                address,
                style: AppStyles.label_style_w5_14(light_green),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),


              Expanded(
                child: AppButton(
                  width: double.infinity,
                  padding: EdgeInsets.zero,
                  text: "انضم",
                  enableScaleAnimation: true,
                  elevation: 0,
                  color: light_green_container,
                  textStyle: AppStyles.label_style_w7_14(light_green),
                  shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPsy(
                          resourceType: "دليل PSY",
                          name: title,
                          description: description,
                          target: "الشباب والعائلات",
                          accessMethod: "بموعد مسبق",
                          contact: "123456789",
                          address: address,
                          region: "نابل",
                          phone: "987654321",
                          email: "contact@example.com",
                          specialty: "علاج سلوكي معرفي",
                          pricing: "مجاني",
                        ),
                      ),
                    );
                  },

                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}