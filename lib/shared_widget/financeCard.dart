import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/financial_support/details_finance_screen.dart';

class Financecard extends StatelessWidget {
  final String id;
  final String? type;
  final String? name;
  final String? city;
  final String? description;

  const Financecard({
    super.key,
    required this.id,
    this.type,
    this.name,
    this.city,
    this.description,
  });

  String setServiceType(String resource){
    switch(resource){
      case "SCHLOARSHIP":
        return "منحة دراسية";
      case "MICROCREDIT":
        return "التمويل الصغير";
      case "DONATION":
        return  "هبة";
      default:
        return "غير محدد";

    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: tertiary50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tertiary50),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, top: 16, bottom: 1),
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
                  setServiceType(type!) ?? '',
                  style: AppStyles.label_style_w4_10(tertiary500)
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    name ?? '',
                    style: AppStyles.label_style_w4_10(neutral900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.person, size: 20),
              ],
            ),
            Text(
              city ?? "no data",
              style: AppStyles.label_style_w4_10(neutral300),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              description ?? "no data",
              style: AppStyles.label_style_w6_12(neutral900),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            AppButton(
              width: MediaQuery.sizeOf(context).width,
              height: 40,
              padding: EdgeInsets.zero,
              text: "اقرأ المزيد",
              enableScaleAnimation: true,
              elevation: 0,
              color: tertiary200,
              textStyle: AppStyles.label_style_w7_14(tertiary500),
              shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none,
              ),
              onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsFinance(financialId: id),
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
