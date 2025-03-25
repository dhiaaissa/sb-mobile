import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/views/programme/resources/directories/combinedpsy_screen.dart';


import '../../../consts/colors.dart';
import '../../../consts/styles.dart';

class PsyHomeCard extends StatelessWidget {
  const PsyHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: MediaQuery.sizeOf(context).width,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: light_pink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10), // to give space below the images
              Text(
                "ابحث عن أخصائي نفسي بالقرب منك",
                style: AppStyles.label_style_w6_18(neutral900),
              ),
              const SizedBox(height: 16),
              Text(
                "استشر دليلنا للمهنيين في الصحة النفسية",
                textAlign: TextAlign.right,
                style: AppStyles.label_style_w5_12(neutral900),
              ),
              const SizedBox(height: 10),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "الوصول إلى الدليل",
                enableScaleAnimation: true,
                elevation: 0,
                color: light_pink_button_color,
                textStyle: AppStyles.label_style_w6_18(red_color),
                shapeBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(9),
                  borderSide: BorderSide.none,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CombinedPsyScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        // Top-left flower
        Positioned(
          top: 20,
          left: 0,
          child: Image.asset(
            'assets/svg_icons/red_flower.png',
            width: 60,
            height: 60,
          ),
        ),
        // Top-right flower
        Positioned(
          top: 12,
          right: 5,
          child: Image.asset(
            'assets/svg_icons/yellow_flower.png',
            width: 40,
            height: 40,
          ),
        ),
      ],
    );
  }
}
