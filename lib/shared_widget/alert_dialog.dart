import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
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

  const AlertDialogWithMultipleButtons({
    required this.alertName,
    this.onTapRightButton,
    this.leftButton,
    this.alertDescription,
    required this.buttonNumber,
    this.rightButton,
    super.key,
    this.onTapLeftButton,
    this.isPositiveResponse,
    this.isNeutralAction,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return isNeutralAction == true
        ? neutralAdaptiveDialog(context)
        : Dialog(
      backgroundColor: Colors.white,
      alignment: Alignment.center,
      // Avoid zero inset padding so there's space on smaller screens
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      surfaceTintColor: Colors.white,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              // Constrain the dialog to 90% of screen height so it can scroll
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth,
                maxHeight: constraints.maxHeight * 0.9,
              ),
              child: IntrinsicHeight(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Top spacing / content
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.v),
                      child: Column(
                        children: [
                          // Top icon + title
                          if (!(isPositiveResponse ?? false)) ...[
                            Container(
                              height: 88.v,
                              width: 88.v,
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
                                ),
                              ),
                            ),
                            SizedBox(height: 20.v),
                            Text(
                              "إشعار تحذير",
                              style: AppStyles.label_style_w6_12(CupertinoColors.black),
                            ),
                          ] else ...[
                            Container(
                              height: 88.v,
                              width: 88.v,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color.fromRGBO(232, 255, 233, 0.5),
                                    const Color(0xFFE8FFE9).withOpacity(0.5),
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
                            SizedBox(height: 20.v),
                            Text(
                              "إشعار النجاح",
                              style: AppStyles.label_style_w6_12(CupertinoColors.black),
                            ),
                          ],
                          const SizedBox(height: 20),

                          // Description
                          if ((alertDescription ?? '').isNotEmpty) ...[
                            const SizedBox(height: 16),
                            Text(
                              alertDescription!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Buttons
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.v),
                      child: Column(
                        children: [
                          AppButton(
                            text: leftButton,
                            textColor: (isPositiveResponse ?? false)
                                ? Colors.black
                                : Colors.white,
                            width: MediaQuery.sizeOf(context).width,
                            height: 50.v,
                            padding: EdgeInsets.zero,
                            enableScaleAnimation: true,
                            elevation: 0,
                            color: (isPositiveResponse ?? false)
                                ? Colors.white
                                : Colors.red,
                            onTap: () {
                              if (onTapLeftButton != null) {
                                onTapLeftButton!();
                              } else {
                                Navigator.pop(context);
                              }
                            },
                            shapeBorder: OutlineInputBorder(
                              borderSide: (isPositiveResponse ?? false)
                                  ? const BorderSide(color: grey)
                                  : BorderSide.none,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          if (buttonNumber != 1) ...[
                            const SizedBox(height: 10),
                            AppButton(
                              text: rightButton,
                              textColor: CupertinoColors.black,
                              width: MediaQuery.sizeOf(context).width,
                              height: 50.v,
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
                                borderSide: BorderSide(
                                  color: neutral900
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// If isNeutralAction == true, show a different style
  Widget neutralAdaptiveDialog(BuildContext context) {
    return AlertDialog(
      alignment: Alignment.center,
      surfaceTintColor: Colors.white,
      contentPadding: EdgeInsets.zero,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      content: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth,
                maxHeight: constraints.maxHeight * 0.9,
              ),
              child: IntrinsicHeight(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title / description
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.v),
                      child: Column(
                        children: [
                          if (alertName != null && alertName!.isNotEmpty)
                            Text(
                              alertName!,
                              textAlign: TextAlign.center,
                              style: AppStyles.label_style_w6_12(Colors.black),
                            ),
                          if ((alertDescription ?? '').isNotEmpty) const SizedBox(height: 16),
                          if ((alertDescription ?? '').isNotEmpty)
                            RichText(
                              textAlign: TextAlign.center,
                              text: _buildDescriptionSpan(),
                            ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Buttons
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.v),
                      child: Column(
                        children: [
                          if (buttonNumber != 1)
                            AppButton(
                              text: rightButton,
                              textColor: Colors.white,
                              textStyle: AppStyles.label_style_w6_12(Colors.black),
                              width: double.infinity,
                              height: 50.v,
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
                          if (buttonNumber != 1) const SizedBox(height: 10),
                          AppButton(
                            text: leftButton,
                            textColor: Colors.black,
                            textStyle: AppStyles.label_style_w6_12(Colors.black),
                            width: double.infinity,
                            height: 50.v,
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
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper method for description text with optional email highlighting
  TextSpan _buildDescriptionSpan() {
    if ((alertDescription ?? '').isEmpty) {
      return const TextSpan(text: '');
    }

    final text = alertDescription!;
    final emailRegex = RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b');
    if (!emailRegex.hasMatch(text)) {
      // Just normal text
      return TextSpan(
        text: text,
        style: AppStyles.label_style_w4_14(Colors.black),
      );
    }

    // If there's an email, highlight it
    final match = emailRegex.firstMatch(text)!;
    final email = match.group(0)!;
    final parts = text.split(email);
    return TextSpan(
      children: [
        if (parts.isNotEmpty && parts[0].isNotEmpty)
          TextSpan(
            text: parts[0],
            style: AppStyles.label_style_w4_14(Colors.black),
          ),
        TextSpan(
          text: email,
          style: AppStyles.label_style_w6_12(Colors.black),
        ),
        if (parts.length > 1 && parts[1].isNotEmpty)
          TextSpan(
            text: parts[1],
            style: AppStyles.label_style_w4_14(Colors.black),
          ),
      ],
    );
  }
}
