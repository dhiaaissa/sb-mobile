import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/views/profiling/profiling_steps_page.dart';
import 'package:sabeel/views/home_page/home_view.dart';

class CircularProgressWidget extends StatefulWidget {
  final double? profilingProgress;
  const CircularProgressWidget({super.key, this.profilingProgress});

  @override
  State<CircularProgressWidget> createState() => _CircularProgressWidgetState();
}

class _CircularProgressWidgetState extends State<CircularProgressWidget> {
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _loadProfilePicture();
  }

  Future<void> _loadProfilePicture() async {
    final url = await GlobalPreferences().getProfilePicture();
    setState(() {
      _profileImageUrl = url;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double progress = (widget.profilingProgress ?? 0) / 100.0;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: light_grey_color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: light_purple_color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircularPercentIndicator(
            radius: 60.0,
            lineWidth: 10.0,
            percent: progress,
            arcBackgroundColor: const Color(0XFFFBD0C6),
            animationDuration: 1000,
            curve: Curves.easeInOut,
            arcType: ArcType.FULL,
            footer: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${(widget.profilingProgress ?? 0).ceil()}%",
                  style: AppStyles.label_style_w8_22(const Color(0XFFF05938)),
                ),
                Text(
                  "مرحباً بك  ${GlobalPreferences().getName()}",
                  style: AppStyles.label_style_w7_14(neutral900),
                ),
              ],
            ),
            center: Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(55),
                border: Border.all(color: light_purple_color),
              ),
              child: Center(
                child: ClipOval(
                  child: _buildProfileImage(),
                ),
              ),
            ),
            progressColor: const Color(0XFFF05938),
            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
          ),
          const SizedBox(height: 10),
          AppButton(
            width: MediaQuery.sizeOf(context).width,
            height: 40,
            padding: EdgeInsets.zero,
            text: "أكمل ملفك الشخصي",
            enableScaleAnimation: true,
            elevation: 0,
            color: primary500,
            textStyle: AppStyles.label_style_w7_14(primary40),
            shapeBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
            ),
            onTap: () {
              MultiFormPage().launch(context);
            },
          ),
        ],
      ),
    );
  }


  Widget _buildProfileImage() {
    if (_profileImageUrl != null &&
        _profileImageUrl != "null" &&
        _profileImageUrl!.isNotEmpty) {
      return Image.network(
        _profileImageUrl!,
        width: 70,
        height: 70,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if the network image fails
          return Image.asset(
            "assets/logo.png",
            width: 70,
            height: 70,
            fit: BoxFit.cover,
          );
        },
      );
    } else {
      // Fallback to default asset if URL is null, "null", or empty
      return Image.asset(
        "assets/logo.png",
        width: 70,
        height: 70,
        fit: BoxFit.cover,
      );
    }
  }
}
