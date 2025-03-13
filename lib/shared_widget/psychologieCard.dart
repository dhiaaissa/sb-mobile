import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/psychological_support/detail_psy_screen.dart';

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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: primary50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primary50),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                alignment: Alignment.topRight,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: primary40,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  ' $points ',
                  style: AppStyles.label_style_w7_10(tertiary500),
                  textAlign: TextAlign.right,
                ),
              ),
              const SizedBox(height: 8.0),
              Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: CachedNetworkImage(
                                imageUrl:
                                'https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg',
                                fit: BoxFit.cover,
                                width: 24,
                                height: 24,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              title,
                              style: AppStyles.label_style_w4_12(neutral900),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: AppStyles.label_style_w6_12(neutral900),
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          child: AppButton(
                            padding: EdgeInsets.zero,
                            text: "انضم",
                            enableScaleAnimation: true,
                            elevation: 0,
                            color: primary100,
                            textStyle: AppStyles.label_style_w7_14(primary500),
                            shapeBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(9),
                              borderSide: BorderSide.none,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailPsy(
                                    resourceType: "دليل ",
                                    name: title,
                                    points: points,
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
                      ),
                    ],
                  )

              ),
            ],
          ),
        ),
      ),
    );
  }
}