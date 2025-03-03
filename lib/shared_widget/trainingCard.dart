import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';

import '../languages/language.dart';

class TrainingCard extends StatelessWidget {
  final String title;
  final String points;

  const TrainingCard({
    Key? key,
    required this.title,
    required this.points,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 180),
      child: Container(
        decoration: BoxDecoration(
          color: light_grey_color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: light_purple_color
          )
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 4.0, horizontal: 8.0),
                decoration: BoxDecoration(
                  color: primary40,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  ' خذ $points نقطة',
                  style: AppStyles.label_style_w7_10(primary500)
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                title,
                style: const TextStyle(
                    color: Color(0xff667085), fontSize: 14.0),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 32,
                padding: EdgeInsets.zero,
                text: Languages.of(context)!.finishOneMissionText,
                enableScaleAnimation: true,
                elevation: 0,
                color: light_purple_color,
                textStyle: AppStyles.label_style_w7_14(primary500),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                  borderSide: BorderSide.none
                ),
                onTap: () {

                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
