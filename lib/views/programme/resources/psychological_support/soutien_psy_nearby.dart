import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/shared_widget/psychologieCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/psychological_support/psychological_support_vm.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/views/home_page/widgets/psy_home_card.dart';

import 'detail_psy_screen.dart';


class SoutienPsyNearby extends StatefulWidget {
  const SoutienPsyNearby({Key? key}) : super(key: key);

  @override
  State<SoutienPsyNearby> createState() => _SoutienPsyNearbyState();
}

class _SoutienPsyNearbyState extends State<SoutienPsyNearby> {
  final ScrollController _horizController = ScrollController();
  bool _isLoading = false;
  Map<String, dynamic> queryParams = {};
  bool matchWithCurrentLocation = true;

  @override
  void initState() {
    super.initState();
      _buildQueryParams();
      _fetchNearby();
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
    };
  }
  void _fetchNearby() {
    final vm = Provider.of<PsychologicalSupportViewModel>(context, listen: false);

    // Only fetch data if it's not already loading and data is not yet fetched
    if (vm.response.status == Status.idle || vm.response.status == Status.loading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Provider.of<PsychologicalSupportViewModel>(context, listen: false)
            .fetchPsySuppNearby(queryParams)
            .catchError((_) {});
      });
    }
  }
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PsychologicalSupportViewModel>(
      builder: (context, vm, _) {
        switch (vm.response.status) {
          case Status.loading:
            return const ShimmerWidget();

          case Status.error:
            return Center(child: Text('Error: ${vm.response.message}'));

          case Status.completed:
            final data = vm.response.data;
            if (data == null || data.content.isEmpty) {
              return const Center(
                child: Text('معناش موارد متع دعم نفسي حالياً'),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // space from top
                SizedBox(height: 25.v),

                // the right‐aligned heading
                Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 16.v, vertical: 8.v),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'موارد نفسية قريبة منك',
                      textAlign: TextAlign.right,
                      style: AppStyles.label_style_w6_16(neutral900),
                    ),
                  ),
                ),

                // horizontal card list
                SizedBox(
                  height: 180.v,
                  child: ListView.builder(
                    controller: _horizController,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 10.v),
                    itemCount: data.content.length,
                    itemBuilder: (context, i) {
                      final r = data.content[i];
                      return Container(
                        width: 160.v,
                        margin: EdgeInsets.only(right: 12.v),
                        child: Psychologiecard(
                          id: r.id,
                          name: r.name,
                          city: r.resourceCity,
                          type: r.target,
                          description: r.responsible,
                        ).onTap(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPsy(PsyId: r.id),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),

                // loading indicator at the end
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            );

          case Status.idle:
          default:
            return const SizedBox();
        }
      },
    );
  }
}
