import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/social_support/details_com_screen.dart';

class CommunicationCard extends StatelessWidget {
  final String id;
  final String? type;
  final String? name;
  final String? city;
  final String? description;

  const CommunicationCard({
    super.key,
    required this.id,
    this.type,
    this.name,
    this.city,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 154),
      child: Container(
        decoration: BoxDecoration(
            color: very_light_green,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: light_green_container
            )
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 12,right:12,top: 16,bottom: 1),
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
                    type ?? '',
                    style: AppStyles.label_style_w4_10(light_green)
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    name ?? '',
                    style: AppStyles.label_style_w4_10(neutral900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(width: 4,),
                  Icon(Icons.person,size: 20,),
                ],
              ),
              Text(
                city ?? "no data",
                style: AppStyles.label_style_w4_10(neutral300),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8,),
              Text(
                description ?? '',
                style: AppStyles.label_style_w6_12(neutral900),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8,),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "اقرأ المزيد",
                enableScaleAnimation: true,
                elevation: 0,
                color: light_green_container,
                textStyle: AppStyles.label_style_w7_14(light_green),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsCom(ComId: id),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

