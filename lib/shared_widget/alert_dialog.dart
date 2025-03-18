import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/utils/size_utils.dart';

import '../consts/styles.dart';

class AlertDialogWithMultipleButtons extends StatelessWidget {
  final String? alertName;
  final String? alertDescription;
  final String? rightButton;
  final String? leftButton;
  final int buttonNumber;
  final Function()? onTapRightButton;
  final Function()? onTapLeftButton;
  final bool? isPositiveResponse;
  final bool? isNeutralAction;
  final double? height;
  const AlertDialogWithMultipleButtons(
      {required this.alertName,
        this.onTapRightButton,
        this.leftButton,
        this.alertDescription,
        required this.buttonNumber,
        this.rightButton,
        super.key,
        this.onTapLeftButton,
        this.isPositiveResponse,
        this.isNeutralAction, this.height});

  @override
  Widget build(BuildContext context) {
    return isNeutralAction == null
        ? Dialog(
      backgroundColor: white,
      alignment: Alignment.center,
      insetPadding: EdgeInsets.zero,
      surfaceTintColor:white,
      child: Container(
        width: MediaQuery.sizeOf(context).width*0.9,
        height:height != null ? height: 335.v,
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              !isPositiveResponse!
                  ? Column(
                children: [
                  Container(
                    height: 88.v,
                    width: 88.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color.fromRGBO(255, 232, 239, 0),
                          const Color(0xFFFFE8EF).withOpacity(0.5),
                        ],
                      ),
                    ),
                    child: Center(
                        child: SvgPicture.asset(
                          "assets/svg_icons/error_icon.svg",
                          width: 35.h,
                          height: 35.v,
                        )),
                  ),
                  SizedBox(height: 20.v,),
                  Text("إشعار تحذير",style: AppStyles.label_style_w6_12(CupertinoColors.black),),//todo localized strings
                ],
              )
                  : Column(
                children: [
                  Container(
                    height: 88.h,
                    width: 88.v,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color.fromRGBO(232, 255, 233, 0.5),
                          Color(0xFFE8FFE9).withOpacity(0.5),
                        ],
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/svg_icons/green_success_icon.svg",
                        width: 35.h,
                        height: 35.v,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.v,),
                  Text("Success Notification",style: AppStyles.label_style_w6_12(CupertinoColors.black),),
                ],
              ),

              SizedBox(
                height: 20.v,
              ),
              // isPositiveResponse! ? Text("${alertName!= null && alertName!.isNotEmpty ? alertName : "succès!"} ",):Text("Erreur!",),
              alertDescription == ""
                  ? Container()
                  : SizedBox(
                height: 16.v,
              ),
              Text(
                alertDescription!,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: isPositiveResponse!
                        ? black
                        : black,
                    fontWeight: FontWeight.w400,
                    fontSize: 14),
              ),
              SizedBox(
                height: 20.v,
              ),
              AppButton(
                text: leftButton,
                textColor:isPositiveResponse! ? black: white,
                width: MediaQuery.sizeOf(context).width,
                height: 63.v,
                padding: EdgeInsets.zero,
                enableScaleAnimation: true,
                elevation: 0,
                color: isPositiveResponse! ?white: pink,
                onTap: () {
                  if (onTapLeftButton != null) {
                    onTapLeftButton!();
                  } else {
                    Navigator.pop(context);
                  }
                },
                shapeBorder: OutlineInputBorder(
                    borderSide:isPositiveResponse! ? BorderSide(color:grey) :BorderSide.none,
                    borderRadius: BorderRadius.circular(14)),
              ),
              buttonNumber == 1 ?Container():
              SizedBox(
                height: 15.v,
              ),
              buttonNumber == 1
                  ? Container()
                  : AppButton(
                text: rightButton,
                textColor: CupertinoColors.black,
                width: MediaQuery.of(context).size.width,
                height: 63.v,
                padding: EdgeInsets.zero,
                enableScaleAnimation: true,
                elevation: 0,
                color: Colors.white,
                onTap: () {
                  if (onTapRightButton != null) {
                    onTapRightButton!();
                  } else {
                    Navigator.pop(context);
                  }
                },
                shapeBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14)),
              ),
            ],
          ),
        ),
      ) ,
    )
        : neutralAdaptiveDialog(context);
  }

  Widget neutralAdaptiveDialog(BuildContext context) {
    return AlertDialog(
      alignment: Alignment.center,
      surfaceTintColor: Colors.white,
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.h),
      content: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: Colors.white),
        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.v),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              alertName!,
              textAlign: TextAlign.center,
              style: AppStyles.label_style_w6_12(Colors.black),
            ),
            if (alertDescription!.isNotEmpty) SizedBox(height: 16.v),
            RichText(
              textAlign: TextAlign.center,
              text: alertDescription != null && alertDescription!.isNotEmpty
                  ? (RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b')
                  .hasMatch(alertDescription!)
                  ? (() {
                final emailRegex = RegExp(
                    r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b');
                final match =
                emailRegex.firstMatch(alertDescription!)!;
                final email = match.group(0)!;
                final parts = alertDescription!.split(email);
                return TextSpan(
                  children: [
                    if (parts[0].isNotEmpty)
                      TextSpan(
                        text: parts[0],
                        style: AppStyles.label_style_w4_14(
                           Colors.black),
                      ),
                    TextSpan(
                      text: email,
                      style: AppStyles.label_style_w6_12(
                         Colors.black),
                    ),
                    if (parts.length > 1 && parts[1].isNotEmpty)
                      TextSpan(
                        text: parts[1],
                        style: AppStyles.label_style_w4_14(
                            Colors.black),
                      ),
                  ],
                );
              })()
                  : TextSpan(
                text: alertDescription!,
                style: AppStyles.label_style_w4_14(
                   Colors.black),
              ))
                  : const TextSpan(
                  text:
                  ''), // Empty TextSpan for null or empty descriptions
            ),

            SizedBox(height: 20.v),

            // Buttons logic
            if (buttonNumber != 1)
              AppButton(
                text: rightButton,
                textColor: Colors.white,
                textStyle: AppStyles.label_style_w6_12(Colors.black),
                width: double.infinity, // Button takes full width
                height: 63.v,
                padding: EdgeInsets.zero,
                enableScaleAnimation: true,
                elevation: 0,
                color: Colors.black,
                onTap: () {
                  if (onTapRightButton != null) {
                    onTapRightButton!();
                  } else {
                    Navigator.pop(context);
                  }
                },
                shapeBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            SizedBox(height: 10.v),
            AppButton(
              text: leftButton,
              textColor: Colors.black,
              textStyle: AppStyles.label_style_w6_12(Colors.black),

              width: double.infinity, // Button takes full width
              height: 63.v,
              padding: EdgeInsets.zero,
              enableScaleAnimation: true,
              elevation: 0,
              color: Colors.white,
              onTap: () {
                if (onTapLeftButton != null) {
                  onTapLeftButton!();
                } else {
                  Navigator.pop(context);
                }
              },
              shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
