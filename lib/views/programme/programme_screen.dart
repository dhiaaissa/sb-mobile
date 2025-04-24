import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'package:sabeel/models/trainingModels/trainingContentModel.dart';
import 'package:sabeel/shared_widget/app_bar.dart';
import 'package:sabeel/shared_widget/jobCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/shared_widget/trainingCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/jobOffers/job_offer_vm.dart';
import 'package:sabeel/view_models/training/training_vm.dart';
import 'package:sabeel/views/programme/opportunity/formation/formation_details.dart';
import '../../data/local/shared_preferences.dart';
import '../../models/jobModels/jobOfferContentModel.dart';
import '../../models/trainingModels/trainingModel.dart';
import '../../models/trainingModels/trainingModelPaginated.dart';
import '../../shared_widget/formationCard.dart';
import '../profiling/profiling_steps_page.dart';
import 'opportunity/emploi/job_details.dart';

class ProgrammeScreen extends StatefulWidget {

  final int? selectedIndex;
  const ProgrammeScreen({Key? key, this.selectedIndex}) : super(key: key);

  @override
  _ProgrammeScreenState createState() => _ProgrammeScreenState();
}

class _ProgrammeScreenState extends State<ProgrammeScreen> with SingleTickerProviderStateMixin {
  int page = 0;
  int pageTrainings =  0;
  bool isLastPageTraining = false;
  bool isLastPage = false;
  bool _isLoading = false;
  bool _showShimmer = true;
  bool _neverShowShimmer = true;
  final ScrollController _scrollController = ScrollController();
  final ScrollController _scrollControllerTrainings = ScrollController();
  late TabController _tabController;
  List<JobOfferContentModel> jobs = [];
  List<TrainingContent> trainingOpps = [];
  bool matchWithCurrentLocation = true;
  Map<String,dynamic> queryParams = {};
  Map<String,dynamic> queryParamsTraining = {};
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _scrollController.addListener(_scrollListener);
    _scrollControllerTrainings.addListener(_scrollListenerTrainings);
    setQueryParamsAndGetJobs();
    setQueryParamsAndGetTrainings();
    setTabBarIndex();

  }
  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    _scrollControllerTrainings.dispose();
    _scrollController.removeListener(_scrollListener);
    _scrollControllerTrainings.removeListener(_scrollListenerTrainings);
    super.dispose();
  }

  void setTabBarIndex(){
    if (widget.selectedIndex != null){
      print("widget ? ${widget.selectedIndex}");
      _tabController.index = 1;
    }
  }
  void setQueryParamsAndGetJobs(){
    if (GlobalPreferences().getLng() == null  ||GlobalPreferences().getLat() == null){
      setState(() {
        matchWithCurrentLocation = false;
        queryParams = {
          "matchWithCurrentLocation" : matchWithCurrentLocation,
          "distanceInKm" : 5,
          "limit" :6,
          "page" : page,
        };
      });
    }
    else {
      setState(() {
        queryParams = {
          "currentLatitude" : GlobalPreferences().getLat(),
          "currentLongitude" : GlobalPreferences().getLng(),
          "matchWithCurrentLocation" : matchWithCurrentLocation,
          "distanceInKm" : 5,
          "limit" :6,
          "page" : page,
        };
      });
    }
    getAllJobs();
  }
  void setQueryParamsAndGetTrainings(){
    if (GlobalPreferences().getLng() == null  ||GlobalPreferences().getLat() == null){
      setState(() {
        matchWithCurrentLocation = false;
        queryParamsTraining = {
          "matchWithCurrentLocation" : matchWithCurrentLocation,
          "distanceInKm" : 5,
          "limit" :6,
          "page" : pageTrainings,
        };
      });
    }
    else {
      setState(() {
        queryParamsTraining = {
          "currentLatitude" : GlobalPreferences().getLat(),
          "currentLongitude" : GlobalPreferences().getLng(),
          "matchWithCurrentLocation" : matchWithCurrentLocation,
          "distanceInKm" : 5,
          "limit" :6,
          "page" : pageTrainings,
        };
      });
    }
    getAllTrainings();
  }

  @override
  Widget build(BuildContext context) {
    return SabeelScaffold(
      showTopBar: false,
      showDrawer: false,
      useBackgroundImage: true,
      headerTitle: "الفرص",
      child: SafeArea(
        child: DefaultTabController(
          length: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TabBar(
                controller: _tabController,
                indicatorColor: light_green,
                labelColor: light_green,
                unselectedLabelColor: neutral900,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: AppStyles.label_style_w4_14(light_green),
                unselectedLabelStyle: AppStyles.label_style_w4_14(neutral100),
                tabs: [
                  Tab(text: 'برامج التكوين'),
                  Tab(text: 'الوظائف'),
                ],
              ),
              Expanded(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 32.v, horizontal: 20.h),
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      SingleChildScrollView(
                        controller: _scrollControllerTrainings,
                          child: Column(
                        children: [
                          trainingTabs(),
                          _isLoading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: primary500,
                                  ),
                                )
                              : Container(),
                          SizedBox(
                            height: 60.v,
                          ),
                        ],
                      )),
                      SingleChildScrollView(
                        controller: _scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            jobsTab(),
                            _isLoading
                                ? const Center(
                                    child: CircularProgressIndicator(
                                      color: light_green,
                                    ),
                                  )
                                : Container(),
                            SizedBox(
                              height: 60.v,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      // User has scrolled to the bottom of the list
      print("max extent");
      if (!isLastPage) {
        setState(() {
          _isLoading = true;
        });
        // Call the API to fetch more sessions
        setState(() {
          page++;
        });
        print("page ? $page");
        print("is last page ? $isLastPage");
        setQueryParamsAndGetJobs();
      }
    }
  }
  void _scrollListenerTrainings() {
    if (_scrollControllerTrainings.position.pixels ==
        _scrollControllerTrainings.position.maxScrollExtent && _isLoading == false) {
      // User has scrolled to the bottom of the list
      print("max extent");
      if (!isLastPageTraining) {
        setState(() {
          _isLoading = true;
        });
        // Call the API to fetch more sessions
        setState(() {
          pageTrainings++;
        });
        print("page ? $pageTrainings");
        print(isLastPageTraining);
        setQueryParamsAndGetTrainings();
      }
    }
  }
  void getAllJobs() {
    _showShimmer = _neverShowShimmer;
    Provider.of<JobOfferVM>(context, listen: false)
        .getJobOffersWithMatch(queryParams)
        .then((response) {
      setState(() {
        if (response.content != null && response.content!.isNotEmpty) {
          jobs.addAll(response.content!);
          isLastPage = response.isLast ?? true;
          Future.delayed(Duration(milliseconds: 400),() {
            if (!mounted) return;
            setState(() {
              _showShimmer = false;

            });
          },);
        }
        else {
          isLastPage = true;
        }

        _isLoading = false;
      });
    }).catchError((error) {
      setState(() {
        _isLoading = false;
      });
      print("Error fetching jobs: $error");
    });
  }

  void getAllTrainings() {
    _showShimmer = _neverShowShimmer;
    Provider.of<TrainingVM>(context, listen: false)
        .getTrainingOffersWithMatch(queryParamsTraining)
        .then((response) {
      setState(() {
        if (response.content != null && response.content!.isNotEmpty) {
          trainingOpps.addAll(response.content!);
        }
        isLastPageTraining = response.isLast ?? true;
        _isLoading = false;
        Future.delayed(Duration(milliseconds: 400),() {
          if (!mounted) return;
          setState(() {
            _showShimmer = false;

          });
        },);

      });
      _neverShowShimmer = false;
    }).catchError((error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      print("Error fetching jobs: $error");
    });
  }

  Widget jobsTab() {
    return Consumer<JobOfferVM>(builder: (context, jobOfferVM, child) {
      final response = jobOfferVM.jobOfferResponseWithMatch;
      if (response.status == Status.loading || _showShimmer ) {
        return ShimmerWidget();
      } else if (response.status == Status.completed ) {
        if (jobs.isEmpty)  {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height/4,),
                Text("مفاميش دورة تكوينية قريبة بحذاك تحب تبدل الموقع متاعك؟",textAlign: TextAlign.center,),
                AppButton(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  padding: EdgeInsets.zero,
                  text:"بدل موقعك",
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
        return GridView.builder(
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 20.v,
              mainAxisExtent: 163,
              crossAxisSpacing: 12,
              childAspectRatio: 0.48,
            ),
            itemCount: jobs.length, // Show a loading indicator at the end
            itemBuilder: (context, index) {
              return Jobcard(
                title: jobs[index].jobOffer.title!,
                points: jobs[index].jobOffer.score!.toString(),
                description: jobs[index].jobOffer.description!,
                jobDetails: jobs[index],
              ).onTap(() {
                JobDetails(jobDetails: jobs[index]).launch(context);
              });
            });
      } else {
        return Center(child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height/4,),
            Text('مافماش دورات تكوينية قراب بحذيك '),
          ],
        ));
      }
    });
  }

  Widget trainingTabs() {
    return Consumer<TrainingVM>(builder: (context, trainingVM, child) {
      final response = trainingVM.trainingListWithMatchResponse;
      if (response.status == Status.loading || _showShimmer) {
        return ShimmerWidget();
      } else if (response.status == Status.completed  ) {
        if (trainingOpps.isEmpty){
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height/4,),
                Text("مفاميش دورة تكوينية قريبة بحذاك تحب تبدل الموقع متاعك؟",textAlign: TextAlign.center,),
                AppButton(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  padding: EdgeInsets.zero,
                  text:"بدل موقعك",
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
        return GridView.builder(
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              // Two items per row
              mainAxisSpacing: 20.v,
              // Vertical spacing between rows
              mainAxisExtent: 163,
              crossAxisSpacing: 12,
              // Horizontal spacing between items
              childAspectRatio: 0.48,
            ),
            itemCount: trainingOpps.length,
            itemBuilder: (context, index) {
              return FormationCard(
                      title: trainingOpps[index].training!.title ?? "",
                      address: trainingOpps[index].training!.location?.city! ?? "",
                      sessionTime: trainingOpps[index].training!.startDate!,
                      trainingDetails: trainingOpps[index])
                  .onTap(() {
                print(trainingOpps[index].training!.id);
                FormationDetails(
                  trainingDetails: trainingOpps[index],
                ).launch(context);
              });
            });
      } else {
        return Center(child: Text('No Data Available'));
      }
    });
  }
}
