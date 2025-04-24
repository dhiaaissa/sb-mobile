import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/models/user_model.dart';
import 'package:sabeel/shared_widget/bottom_bar.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/views/daily_check_in/daily_check_in_screen.dart';
import 'package:sabeel/views/home_page/widgets/completed_profile_progress.dart';
import 'package:sabeel/views/home_page/widgets/home_survey_banner.dart';
import 'package:sabeel/views/home_page/widgets/misson_widget.dart';
import 'package:sabeel/views/home_page/widgets/circular_progress_widget.dart';
import 'package:sabeel/views/home_page/widgets/psy_home_card.dart';
import 'package:sabeel/views/profiling/profiling_steps_page.dart';
import 'package:sabeel/views/programme/opportunity/emploi/home_job_card.dart';
import 'package:sabeel/views/programme/opportunity/formation/home_training_card.dart';
import 'package:sabeel/views/programme/programme_screen.dart';
import 'package:sabeel/views/programme/resources/resources_screen.dart';
import 'package:sabeel/views/programme/resources/psychological_support/recomended_social_supp_screen.dart';
import 'package:sabeel/views/survey/circle_quiz_screen.dart';
import 'package:sabeel/views/survey/survey_page.dart';
import '../../languages/language.dart';
import '../../shared_widget/drawer.dart';
import '../../shared_widget/jobCard.dart';
import '../../view_models/user/user_view_model.dart';
import '../survey/survey_screen.dart';

class HomePage extends StatefulWidget {
  final int? index;
  final int? tabBarIndex;
  const HomePage({super.key, this.index, this.tabBarIndex});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final List<Widget> _pages;
  @override
  void initState() {
    if (widget.index != null) {
      _currentIndex = widget.index!;
    }
    _pages = [
      HomeContent(),
      ProgrammeScreen(
        selectedIndex: widget.tabBarIndex ?? null,
      ),
      ResourcesScreen(),
      //CircleQuizScreen()
      SurveyScreen(),
      //MultiFormPage(),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: primary500,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: primary500,
      resizeToAvoidBottomInset: true,
      endDrawer: DrawerNav(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _currentIndex != 0
              ? Container()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.only(top: 50, left: 20, right: 20),
                      color: primary500,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          /*Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: orangeColor,
                                    border: Border.all(
                                        color: yellowColor, width: 3)),
                                child: Center(
                                  child: SvgPicture.asset(
                                    "assets/svg_icons/dollar_icon.svg",
                                    width: 15,
                                    height: 15,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 12.h,
                              ),
                              Text(
                                Languages.of(context)!.pointsText,
                                style: AppStyles.label_style_w6_16(primary40),
                              )
                            ],
                          ),*/
                          SvgPicture.asset(
                            "assets/svg_icons/menu.svg",
                            height: 30,
                            width: 30,
                          ).onTap(() {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              _scaffoldKey.currentState?.openEndDrawer();
                            }); // Opens right-side drawer
                          })
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                                  style:
                                      AppStyles.label_style_w7_26(primary40)),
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
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(30)),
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

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  _HomeContentState createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  bool _isLoading = true;

  UserModel? user;
  @override
  void initState() {
    super.initState();
    fetchCurrentUser();
    isLoaded();
    print(GlobalPreferences().getLat());
    print(GlobalPreferences().getLng());
  }

  Future<void> fetchCurrentUser() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userVM = context.read<UserViewModel>();
      userVM.returnCurrentUserData().then((response) {
        setState(() {
          user = response;
        });
      }).catchError((error) {
        debugPrint("Error fetching user: $error");
      });
    });
  }

  void isLoaded() {
    Future.delayed(
      Duration(milliseconds: 1500),
      () {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
        });
      },
    );
  }

/*Future<String?> _refreshToken() async {
  final keycloakBaseUrl = dotenv.env['KEYCLOAK_BASE_URL']!;
  try {
    // Create a fresh Dio instance WITHOUT interceptors
    Dio refreshDio = Dio();

    final refreshToken = await GlobalPreferences().getRefreshToken();
    print("refresh token $refreshToken");
    // Make the request to refresh the token
    final response = await refreshDio.post(
      '$keycloakBaseUrl/realms/Sabeel/protocol/openid-connect/token',
      options: Options(
        headers: {'Content-Type': 'application/x-www-form-urlencoded'}, // Keycloak usually needs this
      ),
      data: {
        'grant_type': 'refresh_token',
        'refresh_token': refreshToken,
        'client_id': "sabeel-mobile-app",
        'scope':"openid"
      },
    );
    print("my response $response");
    final newToken = response.data['access_token'];
    final newRefreshToken = response.data['refresh_token'];
    // Store the new tokens in storage
    await GlobalPreferences().saveToken(newToken);
    await GlobalPreferences().saveRefreshToken(newRefreshToken);

    return newToken;
  } catch (e) {
    debugPrint('Failed to refresh token: $e');
    return null;
  }
}*/
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /* AppButton(
            onTap: (){
              _refreshToken();
            },
          ),*/
          SizedBox(height: 16.0),
          if (_isLoading) ...[
            CircularProgressIndicator()
          ] else ...[
            user?.profilingProgress == 100
                ? CompletedProfileProgress()
                : CircularProgressWidget(
                    profilingProgress: user?.profilingProgress ?? 0,
                  ),
          ],

          SizedBox(height: 16.0),
          DailyCheckInCard(),
          SizedBox(height: 16.0),
          PsyHomeCard(),
          SizedBox(height: 16.0),
          //  MissionWidget(),
          //  SizedBox(height: 16.0),
          HomeTrainingCard(
            label: "برامج التكوين",
          ),
          SizedBox(height: 16.0),
          EmploiCard(label: "الوظائف"),
          SizedBox(height: 16.0),
          RecomendedSocialSuppScreen(label: "الموارد الموصى بها لتحسين صحتك النفسية",),
          SizedBox(height: 16.0),
          SurveyHomeBanner(),
        ],
      ),
    );
  }
}
