import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/languages/language.dart';
import 'package:sabeel/shared_widget/drawer.dart';

class SabeelScaffold extends StatelessWidget {
  final Widget child;
  final bool showDrawer;
  final bool showTopBar;
  final bool useBackgroundImage;
  final bool showHeaderBackground;
  final String? headerTitle;
  final bool showBackButton;
  final VoidCallback? onBack;
  final Widget? bottomNavBar;

  const SabeelScaffold({
    Key? key,
    required this.child,
    this.showDrawer = false,
    this.showTopBar = true,
    this.useBackgroundImage = false,
    this.showHeaderBackground = true,
    this.headerTitle,
    this.showBackButton = false,
    this.onBack, this.bottomNavBar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: showDrawer ? DrawerNav() : null,
      backgroundColor: primary500,
      body: Stack(
        children: [
          if (useBackgroundImage)
            Positioned.fill(
              child: Opacity(
                opacity: 0.15,
                child: Image.asset(
                  "assets/Onboarding.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),

          Column(
            children: [
              if (showHeaderBackground)
                Container(
                  width: double.infinity,
                  padding: showTopBar
                      ? const EdgeInsets.only(top: 50, left: 20, right: 20)
                      : const EdgeInsets.symmetric(vertical: 40),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: showTopBar
                      ? _buildTopBar(context)
                      : headerTitle != null
                      ? Stack(
                    alignment: Alignment.center,
                    children: [
                      if (showBackButton)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: onBack ?? () => Navigator.of(context).pop(),
                          ),
                        ),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            headerTitle!,
                            style: AppStyles.label_style_w7_18(primary40),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  )
                      : null,
                ),

              /// Main content
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                  child: Container(
                    color: primary40,
                    child: SafeArea(
                      top: false,
                      bottom: true,
                      child: child,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: bottomNavBar,
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: orangeColor,
                    border: Border.all(color: yellowColor, width: 3),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "assets/svg_icons/dollar_icon.svg",
                      width: 15,
                      height: 15,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  Languages.of(context)!.pointsText,
                  style: AppStyles.label_style_w6_16(primary40),
                ),
              ],
            ),
            SvgPicture.asset("assets/svg_icons/menu.svg", height: 30, width: 30).onTap(() {
              Scaffold.of(context).openEndDrawer();
            }),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: Languages.of(context)!.bonjourText,
                    style: AppStyles.label_style_w5_26(primary40),
                  ),
                  TextSpan(
                    text: GlobalPreferences().getFullName() ?? "",
                    style: AppStyles.label_style_w7_26(primary40),
                  ),
                ],
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ),
      ],
    );
  }
}
