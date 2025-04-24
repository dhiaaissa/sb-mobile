import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/shared_widget/communicationCard.dart';
import 'package:sabeel/shared_widget/facilityCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';
import 'package:sabeel/utils/size_utils.dart';

import 'details_com_screen.dart';

class FacilityTab extends StatefulWidget {
  const FacilityTab({Key? key}) : super(key: key);

  @override
  State<FacilityTab> createState() => _FacilityTabState();
}

class _FacilityTabState extends State<FacilityTab> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  Map<String, dynamic> queryParams = {};
  bool matchWithCurrentLocation = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _buildQueryParams();
      _fetchNearby();
    });
    _scrollController.addListener(_scrollListener);
  }

  void _buildQueryParams() {
    final prefs = GlobalPreferences();
    final lat = prefs.getLat();
    final lng = prefs.getLng();

    matchWithCurrentLocation = lat != null && lng != null;

    queryParams = {
      if (matchWithCurrentLocation) 'currentLatitude': lat,
      if (matchWithCurrentLocation) 'currentLongitude': lng,
      'matchWithCurrentLocation': matchWithCurrentLocation,
      'distanceInKm': 5,
      'limit': 5,
      'page': 0,
      "type": "SOCIAL",
    };
  }

  void _fetchNearby() {
    final vm = Provider.of<SocialSupportViewModel>(context, listen: false);

    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    // Reset data for new search, filter, or pagination
    vm.fetchsocialSuppNearby(queryParams).then((_) {
      setState(() {
        _isLoading = false;
      });
    }).catchError((error) {
      setState(() {
        _isLoading = false;
      });
      print("Error fetching nearby data: $error");
    });
  }


  void _scrollListener() {
    final vm = Provider.of<SocialSupportViewModel>(context, listen: false);

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent &&
        !_isLoading && !vm.response.data!.isLast) {
      setState(() {
        _isLoading = true;
      });

      final nextPage = vm.currentPage + 1;
      queryParams['page'] = nextPage;

      vm.fetchsocialSuppNearby(queryParams).then((_) {
        setState(() {
          _isLoading = false;
        });
      }).catchError((error) {
        setState(() {
          _isLoading = false;
        });
        print("Error loading more social support resources: $error");
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SocialSupportViewModel>(
      builder: (context, vm, child) {
        final apiResponse = vm.response;

        switch (apiResponse.status) {
          case Status.loading:
            return const ShimmerWidget();
          case Status.error:
            return Center(child: Text('Error: ${apiResponse.message}'));
          case Status.completed:
            final data = apiResponse.data;

            if (data == null || data.content.isEmpty) {
              return const Center(child: Text('No data available'));
            } else {
              print('Data Length: ${data.content.length}');

              return SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20.0),
                    GridView.builder(
                      controller: _scrollController,
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 20,
                        mainAxisExtent: 180,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.48,
                      ),
                      itemCount: data.content.length,
                      itemBuilder: (context, index) {
                        final resource = data.content[index];
                        return FacilitycCard(
                          id: resource.id!,
                          type: resource.organizer,
                          name: resource.partner?.name,
                          city: resource.resourceCity!,
                          description: resource.description,
                        ).onTap(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailsCom(ComId: resource.id),
                            ),
                          );
                        });
                      },
                    ),
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(color: light_green),
                      ),
                  ],
                ),
              );
            }
          default:
            return const SizedBox();
        }
      },
    );
  }
}
