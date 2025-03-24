import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../consts/colors.dart';
import '../../../consts/styles.dart';
import '../../../data/local/shared_preferences.dart';
import '../../../languages/language.dart';
import '../../profiling/profiling_page.dart';
import '../home_view.dart';
import '../../../languages/language.dart';


class CircularProgressWidget extends StatefulWidget {
  final double? profilingProgress;
  const CircularProgressWidget({super.key, this.profilingProgress});

  @override
  State<CircularProgressWidget> createState() => _CircularProgressWidgetState();
}

class _CircularProgressWidgetState extends State<CircularProgressWidget> {


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: light_grey_color,
        borderRadius: BorderRadius.circular(20),
         border: Border.all(
           color: light_purple_color
         ),
         /*boxShadow: [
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
          CircularPercentIndicator(
            radius: 60.0,
            lineWidth: 10.0,
            percent:  widget.profilingProgress! / 100,
            arcBackgroundColor: Color(0XFFFBD0C6),
            animationDuration: 1000,
            curve: Curves.easeInOut,
            arcType: ArcType.FULL,
            footer: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${widget.profilingProgress!.ceil()}%",style: AppStyles.label_style_w8_22(Color(0XFFF05938)),),
                Text("مرحباً بك  ${GlobalPreferences().getName()}",style: AppStyles.label_style_w7_14(neutral900),),

              ],
            ),
            center: Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(55),
                border: Border.all(color: light_purple_color)
              )
              ,child: Center(
                child: ClipOval(
                  child: Image.asset(
                    "assets/logo.png",
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            progressColor: Color(0XFFF05938),

            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
          ),
          const SizedBox(height: 10),
          AppButton(
            width: MediaQuery.sizeOf(context).width,
            height: 40,
            padding: EdgeInsets.zero,
            text:"أكمل ملفك الشخصي",
            enableScaleAnimation: true,
            elevation: 0,
            color: primary500,
            textStyle: AppStyles.label_style_w7_14(primary40),
            shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9)
            ),
            onTap: () {
              MultiFormPage().launch(context);
            },
          ),

        ],
      ),
    );
  }
}
