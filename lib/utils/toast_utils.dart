import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../consts/colors.dart';
import '../consts/styles.dart';

class ToastUtils {
  static FToast? _fToast; // Store the FToast instance
  static OverlayEntry? _currentToast; // Store the current toast's OverlayEntry

  static void _dismissToast() {
    _currentToast?.remove(); // Remove the current toast
    _currentToast = null;
  }

  static void showToast({
    required BuildContext context,
    required String message,
    required String status,
  }) {
    if (_fToast == null) {
      _fToast = FToast();
      _fToast!.init(context);
    }

    // Dismiss any existing toast
    _dismissToast();

    // Create the toast widget with a dismiss button
    _currentToast = OverlayEntry(
      builder: (context) {
        Color backgroundColor;
        ///String iconPath;
        Color lineColor;

        switch (status) {
          case "success":
            backgroundColor = secondary100; // Light green for success
            ///iconPath = "assets/svg_icons/green_success_toast.svg";
            lineColor = secondary500; // Green tone for line color
            break;
          case "failure":
            backgroundColor = tertiary100; // Light pink for failure
            ///iconPath = "assets/svg_icons/error_toast.svg";
            lineColor = tertiary500; // Red tone for line color
            break;
          case "info":
            backgroundColor = primary50; // Light blue for info
            ///iconPath = "assets/svg_icons/info_toast.svg";
            lineColor = primary400; // Blue tone for line color
            break;
          default:
            backgroundColor = neutral300; // Default gray background
            ///iconPath = "";
            lineColor = neutral700; // Default dark gray line color
            break;
        }

        return Positioned(
          bottom: 100, // Adjust position as needed
          left: 20,
          right: 20,
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 2.0,
                          height: 50,
                          color: lineColor,
                        ),
                        const SizedBox(width: 10),
                        ///if (iconPath.isNotEmpty)
                          ///SvgPicture.asset(
                            ///iconPath,
                            ///height: 25,
                            ///width: 25,
                          ///),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            message,
                            style: AppStyles.label_style_w4_14(neutral900),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Align(
                            alignment: Alignment.topRight,
                            child: IconButton(
                              onPressed: _dismissToast,
                              icon: Icon(Icons.close, color: neutral500),
                            ))
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_currentToast!);

    // Automatically dismiss the toast after 4 seconds
    Future.delayed(const Duration(seconds: 4), _dismissToast);
  }
}
