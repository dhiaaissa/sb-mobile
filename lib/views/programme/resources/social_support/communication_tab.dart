import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/shared_widget/communicationCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';
import 'package:sabeel/utils/size_utils.dart';

import 'details_com_screen.dart';

class CommunicationTab extends StatefulWidget {
  const CommunicationTab({Key? key}) : super(key: key);

  @override
  State<CommunicationTab> createState() => _CommunicationTabState();
}

class _CommunicationTabState extends State<CommunicationTab> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<SocialSupportViewModel>(context, listen: false);
      // Pass 'type': 'SOCIAL' (or any type your backend expects)
      vm.getAllSocialSupport({
        "page": 0,
        "size": 10,
        "search": "",
        "sort": "id",
        "sortDirection": "ASC",
        "type": "SOCIAL",
      });
    });
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final vm = Provider.of<SocialSupportViewModel>(context, listen: false);
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent &&
        !_isLoading) {
      // Check if we have more pages to load
      if (vm.response.data != null && !vm.response.data!.isLast) {
        setState(() {
          _isLoading = true;
        });
        // For loading the next page, you just increment the page,
        // but still pass the same 'type' so the filtering remains consistent.
        vm.loadSocialSupportResources(
          page: vm.currentPage + 1,
          size: 10,
          type: vm.currentType, // ensure we pass the same type
        ).then((_) {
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
            return const ShimmerWidget(); // Your loading widget
          case Status.error:
            return Center(child: Text('Error: ${apiResponse.message}'));
          case Status.completed:
            final data = apiResponse.data;
            if (data == null || data.content.isEmpty) {
              return const Center(child: Text('No data available'));
            } else {
              return Column(
                children: [
                  Expanded(
                    child: GridView.builder(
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
                        return CommunicationCard(
                          id: resource.id!,
                          type: resource.organizer,
                          name: resource.partner?.name,
                          city: resource.resourceCity!,
                          description: resource.description,
                        ).onTap(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailsCom(ComId: resource.id),
                            ),
                          );
                        });
                      },
                    ),
                  ),
                  if (_isLoading)
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(color: light_green,),
                    ),
                ],
              );
            }
          case Status.idle:
          default:
            return const SizedBox();
        }
      },
    );
  }
}
