import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/resources/directories/psy_detail_screen.dart';
import 'package:sabeel/views/programme/resources/psychological_support/detail_psy_screen.dart';

class PsyCard extends StatelessWidget {
  final String id ;
  final String? name;
  final String? address;
  final String? city;
  final String? phoneNumber;

  const PsyCard({
    Key? key,  this.name,  this.address,  this.city, this.phoneNumber, required this.id,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 170, maxHeight: 154),
      child: Container(
        decoration: BoxDecoration(
            color: pink50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: pink50
            )
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 12,right:12,top: 16,bottom: 1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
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
                city ?? '',
                style: AppStyles.label_style_w4_10(neutral300),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 10,),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    phoneNumber ?? '',
                    style: AppStyles.label_style_w4_10(neutral300),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.phone, size: 16, color: Colors.grey),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      address ?? '',
                      style: AppStyles.label_style_w4_10(neutral300),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                ],
              ),

              SizedBox(height: 16,),
              AppButton(
                width: MediaQuery.sizeOf(context).width,
                height: 40,
                padding: EdgeInsets.zero,
                text: "اقرأ المزيد",
                enableScaleAnimation: true,
                elevation: 0,
                color: pink100,
                textStyle: AppStyles.label_style_w7_14(pink500),
                shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => IncitationDetailScreen(psyId: id),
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
