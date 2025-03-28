import 'package:flutter/material.dart';
import 'package:flutter_flip_card/controllers/flip_card_controllers.dart';
import 'package:flutter_flip_card/flipcard/flip_card.dart';
import 'package:flutter_flip_card/modal/flip_side.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/views/programme/programme_screen.dart';
import 'package:sabeel/views/programme/resources/resources_screen.dart';
import '../../languages/language.dart';
import '../../utils/toast_utils.dart';

class DailyCheckInCard extends StatefulWidget {
  const DailyCheckInCard({super.key});

  @override
  State<DailyCheckInCard> createState() => _DailyCheckInCardState();
}

class _DailyCheckInCardState extends State<DailyCheckInCard> {
  String selectedEmoji = "";
  bool flipCard = false;

  final GlobalKey<FlipCardState> cardKey = GlobalKey<FlipCardState>();
  final flipCardController = FlipCardController();

  @override
  Widget build(BuildContext context) {
    return FlipCard(
      key: cardKey,
      controller: flipCardController,
      frontWidget: frontCard(),
      backWidget: backCard(),
      rotateSide: RotateSide.bottom,
    );
  }

  /// The front side of the flip card.
  Widget frontCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: light_grey_color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title + subtitle
          Center(
            child: Column(
              children: [
                Text(
                  Languages.of(context)!.registerDailyText,
                  style: AppStyles.label_style_w8_22(primary500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  Languages.of(context)!.getPointsText,
                  style: AppStyles.label_style_w4_12(neutral900),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Emoji options
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _emojiWidget(
                Languages.of(context)!.happyText,
                "assets/svg_icons/happy_icon.svg",
                light_green,
                light_green_container,
              ),
              _emojiWidget(
                Languages.of(context)!.neutralText,
                "assets/svg_icons/calm_icon.svg",
                primary500,
                purple_container_color,
              ),
              _emojiWidget(
                Languages.of(context)!.sadText,
                "assets/svg_icons/sad_icon.svg",
                orangeColor,
                light_orange,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // "Mark Day" button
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
              borderRadius: BorderRadius.circular(9),
            ),
            onTap: () {
              if (selectedEmoji.isNotEmpty) {
                flipCardController.flipcard();
              } else {
                ToastUtils.showToast(
                  context: context,
                  message: "اختار حاجة قبل ",
                  status: "failure",
                );
              }
            },
          ),
        ],
      ),
    );
  }

  /// The back side of the flip card.
  /// Shows different layouts based on the selected mood.
  Widget backCard() {
    if (selectedEmoji == Languages.of(context)!.sadText) {
      return _buildSadCard();
    } else if (selectedEmoji == Languages.of(context)!.neutralText) {
      return _buildNeutralCard();
    } else if (selectedEmoji == Languages.of(context)!.happyText) {
      return _buildHappyCard();
    } else {
      // If no emoji is selected, show nothing or a default
      return Container();
    }
  }

  /// Card shown when user is sad.
  Widget _buildSadCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The main card background
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Text(
                  "من الطبيعي أن تمر بلحظات صعبة، تذكر أنك لست وحدك",
                  style: AppStyles.label_style_w6_16(Colors.black),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "يمكنك الاطلاع على الموارد المتوفرة من هنا",
                  style: AppStyles.label_style_w4_12(Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AppButton(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  padding: EdgeInsets.zero,
                  text: "اطلاع على الموارد",
                  color: primary500,
                  textStyle: AppStyles.label_style_w7_14(Colors.white),
                  shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResourcesScreen(),
                      ),
                    );
                    // TODO: Show resources or navigate
                  },
                ),
              ],
            ),
          ),

          // Confetti images in top-left & top-right corners
          Positioned(
            top: -10,
            left: -10,
            child: SvgPicture.asset(
              "assets/svg_icons/confetti_icon.svg",
              width: 40,
              height: 40,
            ),
          ),
          Positioned(
            top: -10,
            right: -10,
            child: SvgPicture.asset(
              "assets/svg_icons/confetti_icon.svg",
              width: 40,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }

  /// Card shown when user is neutral.
  Widget _buildNeutralCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The main card background
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Text(
                  "من الرائع أن تشعر بالهدوء!\nاستمتع بهذه اللحظة الجميلة",
                  style: AppStyles.label_style_w6_16(Colors.black),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "يمكنك الاطلاع على وظائفنا المتوفرة من هنا",
                  style: AppStyles.label_style_w4_12(Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AppButton(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  padding: EdgeInsets.zero,
                  text: "اطلاع على وظائف",
                  color: primary500,
                  textStyle: AppStyles.label_style_w7_14(Colors.white),
                  shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProgrammeScreen(),
                      ),
                    );
                    // TODO: Show jobs or navigate
                  },
                ),
              ],
            ),
          ),

          // Confetti images in top-left & top-right corners
          Positioned(
            top: -10,
            left: -10,
            child: SvgPicture.asset(
              "assets/svg_icons/confetti_icon.svg",
              width: 40,
              height: 40,
            ),
          ),
          Positioned(
            top: -10,
            right: -10,
            child: SvgPicture.asset(
              "assets/svg_icons/confetti_icon.svg",
              width: 40,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }

  /// Card shown when user is happy.
  Widget _buildHappyCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The main card background
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Text(
                  "يسعدنا أن نسمع أنك بخير",
                  style: AppStyles.label_style_w6_16(Colors.black),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "يمكنك الاطلاع على وظائفنا المتوفرة من هنا",
                  style: AppStyles.label_style_w4_12(Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AppButton(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  padding: EdgeInsets.zero,
                  text: "اطلاع على وظائف",
                  color: primary500,
                  textStyle: AppStyles.label_style_w7_14(Colors.white),
                  shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProgrammeScreen(),
                      ),
                    );
                    // TODO: Show jobs or navigate
                  },
                ),
              ],
            ),
          ),

          // Confetti images in top-left & top-right corners
          Positioned(
            top: -10,
            left: -10,
            child: SvgPicture.asset(
              "assets/svg_icons/confetti_icon.svg",
              width: 40,
              height: 40,
            ),
          ),
          Positioned(
            top: -10,
            right: -10,
            child: SvgPicture.asset(
              "assets/svg_icons/confetti_icon.svg",
              width: 40,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }

  /// The emoji selector widget in the front card.
  Widget _emojiWidget(String label, String icon, Color color, Color borderColor) {
    bool isSelected = selectedEmoji == label;
    return Container(
      height: 77,
      width: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isSelected ? borderColor : Colors.transparent,
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Emoji icon background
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
          // Emoji label
          Text(
            label,
            style: AppStyles.label_style_w5_12(
              isSelected ? primary40 : neutral900,
            ),
          ),
        ],
      ),
    ).onTap(() {
      setState(() {
        // Toggle selection: if the same label is tapped again, deselect it
        selectedEmoji = isSelected ? "" : label;
      });
    });
  }
}
