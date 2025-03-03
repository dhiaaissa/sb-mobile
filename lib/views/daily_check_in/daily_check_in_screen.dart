import 'package:flutter/material.dart';
import 'package:flutter_flip_card/controllers/flip_card_controllers.dart';
import 'package:flutter_flip_card/flipcard/flip_card.dart';
import 'package:flutter_flip_card/modal/flip_side.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';

import '../../languages/language.dart';
import '../../utils/toast_utils.dart';
class DailyCheckInCard extends StatefulWidget {
  const DailyCheckInCard({super.key});
  @override
  State<DailyCheckInCard> createState() => _DailyCheckInCardState();
}

class _DailyCheckInCardState   extends State<DailyCheckInCard> {
  String selectedEmoji = "";
  bool flipCard = false;
  final GlobalKey<FlipCardState> cardKey = GlobalKey<FlipCardState>();
  final flipCardController = FlipCardController();
  @override
  Widget build(BuildContext context) {
    return FlipCard(
      key: cardKey,
     controller:flipCardController ,
     frontWidget: frontCard(),
      backWidget:  backCard(), rotateSide: RotateSide.bottom,
    );

  }

  Widget backCard(){
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20)
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: orangeColor,
                  border: Border.all(
                      color: yellowColor,
                      width: 3
                  )
              )
              ,child: Center(
              child: SvgPicture.asset(
                "assets/svg_icons/dollar_icon.svg",
                width: 15,
                height: 15,
              ),
            ),
            ),
            SizedBox(height: 10,),
            Text("!النقاط المكتسبة",style: AppStyles.label_style_w6_16(green_color),),
            SizedBox(height: 10,),
            Text("تحصلت على 40 نقطة",style: AppStyles.label_style_w8_22(neutral900),),
            SizedBox(height: 20,),
            Text("!بدّل نقاطك في الشراء الجاي وربح",style: AppStyles.label_style_w4_12(neutral600),),
            SizedBox(height: 20,),
            AppButton(
              width: MediaQuery.sizeOf(context).width,
              height: 40,
              padding: EdgeInsets.zero,
              text: "بدّل توة",
              enableScaleAnimation: true,
              elevation: 0,
              color: primary500,
              textStyle: AppStyles.label_style_w7_14(primary40),
              shapeBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(9)
              ),
              onTap: () {
                if (selectedEmoji != ""){
                  setState(() {
                    flipCard = true;
                  });
                }
                else {
                  ToastUtils.showToast(
                      context: context,
                      message: "اختار حاجة قبل ",
                      status: "failure"
                  );
                }

              },
            ),
          ],
        ),
      ),
    );
  }
  Widget frontCard(){
    return  Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: light_grey_color,
        borderRadius: BorderRadius.circular(20),
        /* boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            blurRadius: 10,
            spreadRadius: 3,
            offset: const Offset(0, 5),
          ),
        ],*/
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center, // Align items to center
        children: [
          Center(
            child: Column(
              children: [
                Text(Languages.of(context)!.registerDailyText,
                  style: AppStyles.label_style_w8_22(primary500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(Languages.of(context)!.getPointsText,
                  style:AppStyles.label_style_w4_12(neutral900),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _emojiWidget(Languages.of(context)!.happyText, "assets/svg_icons/happy_icon.svg",light_green ,light_green_container),
              _emojiWidget(Languages.of(context)!.neutralText,"assets/svg_icons/calm_icon.svg", primary500,purple_container_color),
              _emojiWidget(Languages.of(context)!.sadText, "assets/svg_icons/sad_icon.svg", orangeColor,light_orange),
            ],
          ),
          const SizedBox(height: 20),
          AppButton(
            width: MediaQuery.sizeOf(context).width,
            height: 40,
            padding: EdgeInsets.zero,
            text: Languages.of(context)!.markdayText,
            enableScaleAnimation: true,
            elevation: 0,
            color: primary500,
            textStyle: AppStyles.label_style_w7_14(primary40),
            shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9)
            ),
            onTap: () {
              if (selectedEmoji != ""){
               flipCardController.flipcard();
              }
              else {
                ToastUtils.showToast(
                    context: context,
                    message: "اختار حاجة قبل ",
                    status: "failure"
                );
              }

            },
          ),

        ],
      ),
    );
  }
  Widget _emojiWidget(String label,String icon, Color color,Color borderColor) {
    bool isSelected = selectedEmoji == label;
    return Container(
      height: 77,
      width: 52
      ,decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isSelected ? borderColor : Colors.transparent,
        border: Border.all(
            color: borderColor
        )
    ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(child: SvgPicture.asset(icon)),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: AppStyles.label_style_w5_12(isSelected ? primary40:neutral900)
          ),
        ],
      ),
    ).onTap((){
      setState(() {
        selectedEmoji = isSelected ? "" : label; // Toggle selection
      });
    });
  }
}


