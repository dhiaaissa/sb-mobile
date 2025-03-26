import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/psychological_support/detail_psy_screen.dart';

class Psychologiecard extends StatelessWidget {
  final String id;
  final String? type;
  final String? name;
  final String? city;
  final String? description;
  Psychologiecard({
    super.key,
    this.type,
    this.name,
    this.city,
    this.description,
    required this.id,
  });

  String handleTargetType() {
    switch (type) {
      case "X-DETENU":
        return "سجين سابق";
      default:
        return "غير محدد";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: light_grey_color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primary50)),
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 16, bottom: 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
              decoration: BoxDecoration(
                color: primary40,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(handleTargetType() ?? '',
                  style: AppStyles.label_style_w4_10(tertiary500)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    name ?? "",
                    style: AppStyles.label_style_w4_10(neutral900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Icon(
                  Icons.person,
                  size: 20,
                ),
              ],
            ),
            Text(
              city ?? "غير محدد",
              style: AppStyles.label_style_w4_10(neutral300),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              description ?? "no data",
              style: AppStyles.label_style_w6_12(neutral900),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(
              height: 16,
            ),
            AppButton(
              width: MediaQuery.sizeOf(context).width,
              height: 40,
              padding: EdgeInsets.zero,
              text: "اقرأ المزيد",
              enableScaleAnimation: true,
              elevation: 0,
              color: light_purple_color,
              textStyle: AppStyles.label_style_w7_14(primary500),
              shapeBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(9),
                  borderSide: BorderSide.none),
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
