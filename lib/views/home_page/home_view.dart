import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/shared_widget/bottom_bar.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/views/daily_check_in/daily_check_in_screen.dart';
import 'package:sabeel/views/home_page/widgets/misson_widget.dart';
import 'package:sabeel/views/profiling/profiling_page.dart';
import 'package:sabeel/views/programme/opportunity/emploi/home_job_card.dart';
import 'package:sabeel/views/programme/opportunity/formation/home_training_card.dart';
import 'package:sabeel/views/programme/programme_screen.dart';
import 'package:sabeel/views/programme/resources/resources_screen.dart';
import 'package:sabeel/views/survey/circle_quiz_screen.dart';
import 'package:sabeel/views/survey/survey_page.dart';

import '../../languages/language.dart';
import '../../shared_widget/jobCard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
     HomeContent(),
     ProgrammeScreen(),
     ResourcesScreen(),
    //CircleQuizScreen()
      //SurveyPage(),
     MultiFormPage(),
  ];

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: primary500,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor:primary500,
      resizeToAvoidBottomInset: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _currentIndex != 0 ? Container():
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
                color: primary500,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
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
                        SizedBox(width: 12.h,),
                        Text(Languages.of(context)!.pointsText,style: AppStyles.label_style_w6_16(primary40),)
                      ],
                    ),
                    PopupMenuButton<String>(
                      offset: Offset(5, 40),
                      surfaceTintColor: primary40,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),

                      ),
                      onSelected: (value) {
                        print("Selected: $value");
                      },
                      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                        PopupMenuItem<String>(
                          value: 'option1',
                          child: Text('Option 1'),
                        ),
                        PopupMenuItem<String>(
                          value: 'option2',
                          child: Text('Option 2'),
                        ),
                        PopupMenuItem<String>(
                          value: 'option2',
                          child: Text('Option 3'),
                        ),
                        PopupMenuItem<String>(
                          value: 'option2',
                          child: Text('Option 4'),
                        ),
                      ],
                      child: Container(
                        width: 41,
                        height: 41,
                        padding: EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: orangeColor,
                          shape: BoxShape.circle,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CachedNetworkImage(
                            imageUrl:
                            'https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg',
                            fit: BoxFit.cover,
                            width: 35,
                            height: 35,
                          ),
                        ),
                      ),
                    )

                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                            text: ' مريم عيسى',
                            style:AppStyles.label_style_w7_26(primary40)
                        ),
                      ],
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ),

            ],
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              child: Container(
                color: primary40,
                child: _pages[_currentIndex],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (_currentIndex == index) return;
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(1.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 16.0),
            DailyCheckInCard(),
            SizedBox(height: 16.0),
            MissionWidget(),
            SizedBox(height: 16.0),
            HomeTrainingCard(label:"الدورة تكوينية" ,),
            SizedBox(height: 16.0),
            EmploiCard(label:"الوظايف"),
            SizedBox(height: 16.0),

            // Add more cards here
          ],
        ),
      ),
    );
  }
}
