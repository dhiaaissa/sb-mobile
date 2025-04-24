import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/psychological_support/detail_psy_screen.dart';
import 'package:sabeel/views/programme/resources/social_support/details_com_screen.dart';

class Recmondedpsysuppcard extends StatelessWidget {
  final String id;
  final String? type;
  final String? name;
  final String? city;
  final String? description;

  const Recmondedpsysuppcard({
    super.key,
    required this.id,
    this.type,
    this.name,
    this.city,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: light_grey_color, // Light background color
        borderRadius: BorderRadius.circular(20), // More rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4), // Slight shadow to give depth
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 16, bottom: 16), // Adjusted padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end, // Align all children to the right
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Push button towards bottom if card has fixed height
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space between image and text
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end, // Align text to the right
                  children: [
                    Text(
                      name ?? '',
                      style: AppStyles.label_style_w4_11(neutral900), // Larger text
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,

                    ),
                    Text(
                      city ?? "no data",
                      style: AppStyles.label_style_w4_11(neutral300),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,

                    ),
                  ],
                ),
                ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: "https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg",
                    width: 30,
                    height: 30,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),
            Text(
              description ?? '',
              style: AppStyles.label_style_w6_12(neutral900),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 12),
            AppButton(
              width: MediaQuery.sizeOf(context).width, // Full width for the button
              height: 40,
              padding: EdgeInsets.zero,
              text: "اقرأ المزيد",
              enableScaleAnimation: true,
              elevation: 0,
              color: light_purple_color, // Button background color
              textStyle: AppStyles.label_style_w7_14(primary500),
              shapeBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded button
                  borderSide: BorderSide.none
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPsy(PsyId: id),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

