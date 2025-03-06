import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/communication/details_com_screen.dart';

class CommunicationCard extends StatelessWidget {
  final String title;
  final String points;
  final String? address;
  final String description;

  const CommunicationCard({
    super.key,
    required this.title,
     this.address,
    required this.description,
    required this.points,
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
                  style: AppStyles.label_style_w7_10(tertiary500),
                ),
              ),
              const SizedBox(height: 8.0),
                 Text(
                  title,
                  style: AppStyles.label_style_w6_16(tertiary500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

               Text(
                  description,
                  style: AppStyles.label_style_w5_14(neutral800),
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
                    color: tertiary100,
                    textStyle: AppStyles.label_style_w7_14(tertiary500),
                    shapeBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: BorderSide.none,
                    ),
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context)=> DetailsCom(title: title, description: description, points: points, date: "10 جويلية 2020", location: "أريانة، تونس", time: "7:00 AM"),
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
